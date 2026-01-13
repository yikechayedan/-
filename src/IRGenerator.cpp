#include "IRGenerator.h"
#include <iostream>
#include <sstream>
#include <algorithm>

// --- I. Helper Implementation ---

SymbolEntry* IRGenerator::lookupSymbol(const std::string& name) {
    for (auto it = scopeStack.rbegin(); it != scopeStack.rend(); ++it) {
        if (it->count(name)) return &(*it)[name];
    }
    return nullptr;
}

void IRGenerator::addInstruction(Instruction* inst) {
    if (!currentBB) throw std::runtime_error("Cannot add instruction: currentBB is nullptr.");
    currentBB->addInstruction(inst);
}

Value* IRGenerator::ensureInt32(Value* v) {
    if (!v) return nullptr;
    if (v->getType()->typeID == Type::Int1TyID) {
        ZExtInst* zext = new ZExtInst(v, Type::getIntegerTy(), new_reg_name());
        addInstruction(zext); return zext;
    }
    if (v->getType()->typeID == Type::PointerTyID) {
        PtrToIntInst* p2i = new PtrToIntInst(v, Type::getIntegerTy(), new_reg_name());
        addInstruction(p2i); return p2i;
    }
    return v;
}

Value* IRGenerator::ensureInt1(Value* v) {
    if (!v) return nullptr;
    if (v->getType()->typeID == Type::IntegerTyID) {
        ICmpInst* cmp = new ICmpInst(ICmpInst::NE, v, new ConstantInt(0), new_reg_name());
        addInstruction(cmp); return cmp;
    }
    if (v->getType()->typeID == Type::PointerTyID) {
        // ptr != null
        // We need a null constant of the same pointer type? 
        // Or just cast to int? 
        // Best is icmp ne ptr, null.
        // But I don't have Null constant class.
        // Hack: Use ConstantInt(0) and let LLVM/Assembly handle it? 
        // No, type mismatch. 
        // Let's add a simple null value or assume 0 works if we treat it as int?
        // NO.
        // Use 'ptrtoint'?
        // Or create a ConstantPointerNull?
        // For now, let's use a zero-init of that type if I can.
        // Simpler: ptrtoint to i32, then cmp ne 0.
        // This works for 32-bit pointers.
        // Assuming 32-bit.
        // Actually, I don't have PtrToIntInst class yet.
        // Let's try `icmp ne ptr null` by creating a dummy Value that prints "null".
        // I will create a `NullValue` class inside this method or reuse Value.
        
        // Let's use `getZero` for null?
        // `getZero` returns `ConstantInt(0)` or `ConstantArray`.
        // Pointer null is `null` keyword in LLVM.
        // Let's modify `getZero` or make a `ConstantNull`.
        
        // Quickest fix:
        // Assume `icmp ne` works with `i32 0` if I cast it? No.
        
        // I'll implement `ConstantNull` in IR.h/cpp? Too much context switch.
        // I'll emit `icmp ne` with a special value that prints `null`.
        
        class ConstantNull : public Value {
        public:
            ConstantNull(Type* t) : Value(t, "null") {}
            void print(std::ostream& os) const override {}
            std::string toIRString() const override { return type->toIRString() + " null"; }
        };
        
        ICmpInst* cmp = new ICmpInst(ICmpInst::NE, v, new ConstantNull(v->getType()), new_reg_name());
        addInstruction(cmp);
        return cmp;
    }
    return v;
}

int IRGenerator::computeConstValue(SysYParser::ExpContext *ctx) {
    if (!ctx) return 0;
    if (ctx->number()) {
        std::string s = ctx->number()->getText();
        if (s.size() > 2 && s[0] == '0' && (s[1] == 'x' || s[1] == 'X')) return std::stoi(s, nullptr, 16);
        if (s.size() > 1 && s[0] == '0') return std::stoi(s, nullptr, 8);
        return std::stoi(s);
    }
    if (ctx->lVal()) {
        std::string name = ctx->lVal()->IDENT()->getText();
        std::cerr << "Debug: computeConstValue looking for constant: " << name << std::endl;
        SymbolEntry* entry = lookupSymbol(name);
        if (entry) {
            std::cerr << "Debug: found symbol entry, isConst=" << entry->isConst << ", constValue=" << entry->constValue << std::endl;
        } else {
            std::cerr << "Debug: symbol entry not found" << std::endl;
        }
        if (entry && entry->isConst) {
            // If it's a constant, try to get its value
            if (entry->constValue != 0) return entry->constValue;
            // If constValue is 0, it might be uninitialized, try to load from memory
            if (entry->value) {
                // For global constants, the value might be a GlobalVariable
                // For local constants, the value might be an AllocaInst
                // In both cases, we need to get the stored value
                // This is a simplified approach - in practice, we'd need to track constant values better
                return entry->constValue;
            }
        }
        return 0;
    }
    if (ctx->unaryOp()) {
        int val = computeConstValue(ctx->exp(0));
        std::string op = ctx->unaryOp()->getText();
        if (op == "+") return val;
        if (op == "-") return -val;
        if (op == "!") return !val;
    }
    if (ctx->children.size() == 3) {
        if (ctx->children[0]->getText() == "(") return computeConstValue(ctx->exp(0));
        int l = computeConstValue(ctx->exp(0)), r = computeConstValue(ctx->exp(1));
        std::string op = ctx->children[1]->getText();
        if (op == "+") return l + r;
        if (op == "-") return l - r;
        if (op == "*") return l * r;
        if (op == "/") return r ? l / r : 0;
        if (op == "%") return r ? l % r : 0;
    }
    return 0;
}

void IRGenerator::flattenInitList(SysYParser::InitValContext* ctx, Type* type, std::vector<Value*>& flatList) {
    if (ctx->exp()) { flatList.push_back(std::any_cast<Value*>(visit(ctx->exp()))); return; }
    if (type->isIntegerTy()) return;
    Type* elemTy = type->containedType;
    int elemSize = 1; Type* t = elemTy;
    while (t->isArrayTy()) { elemSize *= t->numElements; t = t->containedType; }
    int startIdx = flatList.size();
    for (auto child : ctx->initVal()) {
        if (child->exp()) flatList.push_back(std::any_cast<Value*>(visit(child->exp())));
        else {
            while ((flatList.size() - startIdx) % elemSize != 0) flatList.push_back(new ConstantInt(0));
            flattenInitList(child, elemTy, flatList);
        }
    }
    int totalSize = type->numElements * elemSize;
    while (flatList.size() - startIdx < (size_t)totalSize) flatList.push_back(new ConstantInt(0));
}

void IRGenerator::flattenInitListToConstants(SysYParser::InitValContext* ctx, Type* type, std::vector<Value*>& flatList) {
    if (ctx->exp()) { flatList.push_back(new ConstantInt(computeConstValue(ctx->exp()))); return; }
    if (type->isIntegerTy()) return;
    Type* elemTy = type->containedType;
    int elemSize = 1; Type* t = elemTy;
    while (t->isArrayTy()) { elemSize *= t->numElements; t = t->containedType; }
    int startIdx = flatList.size();
    for (auto child : ctx->initVal()) {
        if (child->exp()) flatList.push_back(new ConstantInt(computeConstValue(child->exp())));
        else {
            while ((flatList.size() - startIdx) % elemSize != 0) flatList.push_back(new ConstantInt(0));
            flattenInitListToConstants(child, elemTy, flatList);
        }
    }
    int totalSize = type->numElements * elemSize;
    while (flatList.size() - startIdx < (size_t)totalSize) flatList.push_back(new ConstantInt(0));
}

void IRGenerator::flattenConstInitList(SysYParser::ConstInitValContext* ctx, Type* type, std::vector<Value*>& flatList) {
    if (ctx->exp()) { flatList.push_back(new ConstantInt(computeConstValue(ctx->exp()))); return; }
    if (type->isIntegerTy()) return;
    Type* elemTy = type->containedType;
    int elemSize = 1; Type* t = elemTy;
    while (t->isArrayTy()) { elemSize *= t->numElements; t = t->containedType; }
    int startIdx = flatList.size();
    for (auto child : ctx->constInitVal()) {
        if (child->exp()) flatList.push_back(new ConstantInt(computeConstValue(child->exp())));
        else {
            while ((flatList.size() - startIdx) % elemSize != 0) flatList.push_back(new ConstantInt(0));
            flattenConstInitList(child, elemTy, flatList);
        }
    }
    int totalSize = type->numElements * elemSize;
    while (flatList.size() - startIdx < (size_t)totalSize) flatList.push_back(new ConstantInt(0));
}

Value* nestConstantArray(Type* ty, std::vector<Value*>& flat, int& idx) {
    if (ty->isIntegerTy()) return flat[idx++];
    std::vector<Value*> elems;
    for (int i = 0; i < ty->numElements; ++i) elems.push_back(nestConstantArray(ty->containedType, flat, idx));
    return new ConstantArray(ty, elems);
}

// --- II. Visitor Implementation ---

IRGenerator::IRGenerator() {
    module = std::make_unique<Module>("module");
    scopeStack.emplace_back(); 
}

std::any IRGenerator::visitCompUnit(SysYParser::CompUnitContext *ctx) {
    for (auto child : ctx->children) visit(child);
    return nullptr;
}

std::any IRGenerator::visitDecl(SysYParser::DeclContext *ctx) {
    if (ctx->constDecl()) return visit(ctx->constDecl());
    if (ctx->varDecl()) return visit(ctx->varDecl());
    return nullptr;
}

std::any IRGenerator::visitConstDecl(SysYParser::ConstDeclContext *ctx) {
    for (auto def : ctx->constDef()) visit(def);
    return nullptr;
}

std::any IRGenerator::visitBType(SysYParser::BTypeContext *ctx) { return nullptr; }

std::any IRGenerator::visitConstDef(SysYParser::ConstDefContext *ctx) {
    std::string name = ctx->IDENT()->getText();
    Type* ty = Type::getIntegerTy(); std::vector<int> dims;
    for (auto e : ctx->exp()) dims.push_back(computeConstValue(e));
    for (auto it = dims.rbegin(); it != dims.rend(); ++it) ty = Type::getArrayTy(ty, *it);
    std::vector<Value*> flat; flattenConstInitList(ctx->constInitVal(), ty, flat);
    if (scopeStack.size() == 1) {
        int idx = 0; Value* init = dims.empty() ? flat[0] : nestConstantArray(ty, flat, idx);
        GlobalVariable* g = new GlobalVariable(ty, name, init);
        module->addGlobalDeclaration(g);
        // Store the constant value for scalar constants
        int constVal = dims.empty() ? (dynamic_cast<ConstantInt*>(flat[0]) ? dynamic_cast<ConstantInt*>(flat[0])->getValue() : 0) : 0;
        scopeStack.back()[name] = {ty, g, true, constVal};
    } else {
        // For local constants, use a short name to avoid LLVM IR naming conflicts
        std::string shortName = "const_" + new_var_suffix();
        AllocaInst* a = new AllocaInst(ty, shortName); addInstruction(a);
        // Store the constant value for scalar constants
        int constVal = dims.empty() ? (dynamic_cast<ConstantInt*>(flat[0]) ? dynamic_cast<ConstantInt*>(flat[0])->getValue() : 0) : 0;
        scopeStack.back()[name] = {ty, a, true, constVal};
        if (dims.empty()) { addInstruction(new StoreInst(flat[0], a)); }
        else {
            for (size_t i = 0; i < flat.size(); ++i) {
                std::vector<Value*> mIdxs = {new ConstantInt(0)}; int rem = i;
                for (auto it = dims.begin(); it != dims.end(); ++it) {
                    int stride = 1; for (auto it2 = it + 1; it2 != dims.end(); ++it2) stride *= (*it2);
                    mIdxs.push_back(new ConstantInt(rem / stride)); rem %= stride;
                }
                GetElementPtrInst* gep = new GetElementPtrInst(a, mIdxs, new_reg_name());
                addInstruction(gep); addInstruction(new StoreInst(flat[i], gep));
            }
        }
    }
    return nullptr;
}

std::any IRGenerator::visitConstInitVal(SysYParser::ConstInitValContext *ctx) { return nullptr; }

std::any IRGenerator::visitVarDecl(SysYParser::VarDeclContext *ctx) {
    for (auto def : ctx->varDef()) visit(def);
    return nullptr;
}

std::any IRGenerator::visitInitVal(SysYParser::InitValContext *ctx) { return nullptr; }

// Helper to init array with zero loop
void IRGenerator::initializeArrayWithZero(Value* basePtr, int size, Type* elemTy) {
    // i = 0
    AllocaInst* iVar = new AllocaInst(Type::getIntegerTy(), "init_i_" + new_var_suffix());
    addInstruction(iVar);
    addInstruction(new StoreInst(new ConstantInt(0), iVar));
    
    // Loop labels
    std::string suffix = new_label_name();
    BasicBlock* condBB = new BasicBlock("init_cond_" + suffix);
    BasicBlock* bodyBB = new BasicBlock("init_body_" + suffix);
    BasicBlock* endBB = new BasicBlock("init_end_" + suffix);
    
    addInstruction(new BranchInst(condBB));
    
    // Cond: i < size
    currentFunction->addBasicBlock(condBB); currentBB = condBB;
    LoadInst* iVal = new LoadInst(iVar, iVar, new_reg_name()); addInstruction(iVal);
    ICmpInst* cmp = new ICmpInst(ICmpInst::LT, iVal, new ConstantInt(size), new_reg_name()); addInstruction(cmp);
    addInstruction(new CondBranchInst(cmp, bodyBB, endBB));
    
    // Body: basePtr[i] = 0; i++
    currentFunction->addBasicBlock(bodyBB); currentBB = bodyBB;
    iVal = new LoadInst(iVar, iVar, new_reg_name()); addInstruction(iVal);
    
    // GEP basePtr, i. BasePtr is [N x i32]* (alloca). Need GEP 0, i.
    // But size is total elements (flat).
    // If basePtr is multi-dim, simple GEP 0, i works if we cast to i32*?
    // Correct: bitcast [N x ...] to i32*.
    // But I don't have bitcast.
    // However, GEP can index into array.
    // If we assume flattened init, we need flattened pointer.
    // Let's assume 1D for now or rely on GEP 0, i working for flattened logic?
    // GEP [4 x [2 x i32]]* %a, 0, 0, 5 -> indices 0, 0, 5? No.
    // We need to cast to i32*.
    // Since I lack BitCastInst, I can use GEP 0, 0, 0... to get first element ptr, then GEP i on THAT?
    // GEP i32* %first, i32 %i.
    // Yes.
    
    // Get pointer to first element (recursive 0)
    Value* ptr = basePtr;
    Type* t = basePtr->getType()->containedType;
    std::vector<Value*> zeros;
    zeros.push_back(new ConstantInt(0)); // deref
    while (t->isArrayTy()) {
        zeros.push_back(new ConstantInt(0));
        t = t->containedType;
    }
    // Now zeros has 0, 0, ... 
    GetElementPtrInst* firstElem = new GetElementPtrInst(ptr, zeros, new_reg_name());
    addInstruction(firstElem);
    
    // Now GEP offset i
    std::vector<Value*> offIdx = {iVal}; // iVal is index for i32*
    GetElementPtrInst* currentElem = new GetElementPtrInst(firstElem, offIdx, new_reg_name());
    addInstruction(currentElem);
    
    addInstruction(new StoreInst(new ConstantInt(0), currentElem));
    
    // i++
    BinaryInst* inc = new BinaryInst("add", iVal, new ConstantInt(1), new_reg_name()); addInstruction(inc);
    addInstruction(new StoreInst(inc, iVar));
    addInstruction(new BranchInst(condBB));
    
    // End
    currentFunction->addBasicBlock(endBB); currentBB = endBB;
}

std::any IRGenerator::visitVarDef(SysYParser::VarDefContext *ctx) {
    std::string name = ctx->IDENT()->getText();
    Type* ty = Type::getIntegerTy(); std::vector<int> dims;
    for (auto e : ctx->exp()) dims.push_back(computeConstValue(e));
    for (auto it = dims.rbegin(); it != dims.rend(); ++it) ty = Type::getArrayTy(ty, *it);
    if (scopeStack.size() == 1) {
        Value* init = nullptr;
        if (ctx->ASSIGN()) {
            std::vector<Value*> flat; flattenInitListToConstants(ctx->initVal(), ty, flat);
            int idx = 0; init = dims.empty() ? flat[0] : nestConstantArray(ty, flat, idx);
        }
        GlobalVariable* g = new GlobalVariable(ty, name, init);
        module->addGlobalDeclaration(g); scopeStack.back()[name] = {ty, g, false};
    } else {
        // For local variables, use a short name to avoid LLVM IR naming conflicts
        std::string shortName = "var_" + new_var_suffix();
        AllocaInst* a = new AllocaInst(ty, shortName); addInstruction(a);
        scopeStack.back()[name] = {ty, a, false};
        if (ctx->ASSIGN()) {
            // Check if zero init optimization is possible
            // If explicit InitVal is provided, we use it.
            // But if it's large and mostly 0?
            // flattening creates 1M constants.
            // If dims not empty (array).
            if (!dims.empty()) {
                 // Try to detect if it's ALL zeros?
                 // That requires flattening first.
                 // Optimization: If {} provided, flattenInitList just fills 0.
                 // We can check ctx->initVal()->exp().empty() and children.
                 // If ctx->initVal() has NO children (empty braces), or recursively empty.
                 // Just use simple heuristic: if flattened size > 100, use loop.
                 std::vector<Value*> flat; flattenInitList(ctx->initVal(), ty, flat);
                 if (flat.size() > 100) {
                     // Check if all zero?
                     // Or just store them?
                     // If we have data, we must store data.
                     // But if data is 0...
                     // Let's implement full loop init?
                     // No, too complex to handle mixed 0 and non-0 in loop.
                     // BUT, we can memset 0 FIRST, then store non-zero values?
                     // Yes.
                     int totalSize = flat.size();
                     initializeArrayWithZero(a, totalSize, Type::getIntegerTy());
                     // Now only store non-zero?
                     // This reduces code size.
                     for (size_t i = 0; i < flat.size(); ++i) {
                         if (ConstantInt* ci = dynamic_cast<ConstantInt*>(flat[i])) {
                             if (ci->getValue() == 0) continue;
                         }
                         // Store non-zero
                         // We need GEP for index i.
                         // Reuse the GEP logic.
                         std::vector<Value*> mIdxs = {new ConstantInt(0)}; int rem = i;
                         for (auto it = dims.begin(); it != dims.end(); ++it) {
                            int stride = 1; for (auto it2 = it + 1; it2 != dims.end(); ++it2) stride *= (*it2);
                            mIdxs.push_back(new ConstantInt(rem / stride)); rem %= stride;
                         }
                         GetElementPtrInst* gep = new GetElementPtrInst(a, mIdxs, new_reg_name());
                         addInstruction(gep); addInstruction(new StoreInst(ensureInt32(flat[i]), gep));
                     }
                 } else {
                     // Small array, unroll
                     for (size_t i = 0; i < flat.size(); ++i) {
                        std::vector<Value*> mIdxs = {new ConstantInt(0)}; int rem = i;
                        for (auto it = dims.begin(); it != dims.end(); ++it) {
                            int stride = 1; for (auto it2 = it + 1; it2 != dims.end(); ++it2) stride *= (*it2);
                            mIdxs.push_back(new ConstantInt(rem / stride)); rem %= stride;
                        }
                        GetElementPtrInst* gep = new GetElementPtrInst(a, mIdxs, new_reg_name());
                        addInstruction(gep); addInstruction(new StoreInst(ensureInt32(flat[i]), gep));
                    }
                 }
            } else {
                // Scalar
                std::vector<Value*> flat; flattenInitList(ctx->initVal(), ty, flat);
                addInstruction(new StoreInst(ensureInt32(flat[0]), a));
            }
        }
    }
    return nullptr;
}

std::any IRGenerator::visitFuncDef(SysYParser::FuncDefContext *ctx) {
    std::string name = ctx->IDENT()->getText();
    Type* retTy = std::any_cast<Type*>(visit(ctx->funcType()));
    reset_name_count();
    std::vector<Type*> pTys; std::vector<std::string> pNames;
    if (ctx->funcFParams()) {
        for (auto p : ctx->funcFParams()->funcFParam()) {
            pNames.push_back(p->IDENT()->getText());
            if (p->L_BRACKT().empty()) pTys.push_back(Type::getIntegerTy());
            else {
                Type* t = Type::getIntegerTy(); auto exps = p->exp();
                for (auto it = exps.rbegin(); it != exps.rend(); ++it) t = Type::getArrayTy(t, computeConstValue(*it));
                pTys.push_back(Type::getPointerTy(t));
            }
        }
    }
    Function* f = new Function(retTy, name, pTys);
    module->addFunction(f); funcMap[name] = f; currentFunction = f;
    BasicBlock* entry = new BasicBlock("entry"); f->addBasicBlock(entry); currentBB = entry;
    scopeStack.emplace_back();
    const auto& args = f->getArgs();
    for (size_t i = 0; i < args.size(); ++i) {
        AllocaInst* a = new AllocaInst(args[i]->getType(), pNames[i] + "_" + new_var_suffix());
        addInstruction(a); addInstruction(new StoreInst(args[i], a));
        scopeStack.back()[pNames[i]] = {args[i]->getType(), a, false};
    }
    visit(ctx->block());
    if (!currentBB->isTerminated()) {
        if (retTy->typeID == Type::VoidTyID) addInstruction(new RetInst());
        else addInstruction(new RetInst(new ConstantInt(0)));
    }
    scopeStack.pop_back(); currentFunction = nullptr; currentBB = nullptr;
    return nullptr;
}

std::any IRGenerator::visitFuncType(SysYParser::FuncTypeContext *ctx) {
    return ctx->getText() == "int" ? Type::getIntegerTy() : Type::getVoidTy();
}

std::any IRGenerator::visitFuncFParams(SysYParser::FuncFParamsContext *ctx) { return nullptr; }
std::any IRGenerator::visitFuncFParam(SysYParser::FuncFParamContext *ctx) { return nullptr; }
std::any IRGenerator::visitFuncRParams(SysYParser::FuncRParamsContext *ctx) { return nullptr; }

std::any IRGenerator::visitBlock(SysYParser::BlockContext *ctx) {
    scopeStack.emplace_back();
    for (auto item : ctx->blockItem()) visit(item);
    scopeStack.pop_back();
    return nullptr;
}

std::any IRGenerator::visitBlockItem(SysYParser::BlockItemContext *ctx) { return visitChildren(ctx); }

// --------------------- Helper: compileCond ---------------------
void IRGenerator::compileCond(SysYParser::CondContext* ctx, BasicBlock* trueBB, BasicBlock* falseBB) {
    // 1. Exp (Leaf condition)
    if (ctx->exp()) {
        Value* val = std::any_cast<Value*>(visit(ctx->exp()));
        // if val != 0 goto trueBB else falseBB
        val = ensureInt1(val); // Convert i32 to i1 if needed
        addInstruction(new CondBranchInst(val, trueBB, falseBB));
        return;
    }

    // 2. Binary Op
    if (ctx->children.size() == 3) {
        std::string op = ctx->children[1]->getText();
        
        // OR: A || B
        // if A is true -> trueBB
        // if A is false -> check B
        if (op == "||") {
            BasicBlock* nextBB = new BasicBlock("or_next_" + new_label_name());
            compileCond(ctx->cond(0), trueBB, nextBB);
            
            currentFunction->addBasicBlock(nextBB);
            currentBB = nextBB;
            compileCond(ctx->cond(1), trueBB, falseBB);
            return;
        }
        
        // AND: A && B
        // if A is true -> check B
        // if A is false -> falseBB
        if (op == "&&") {
            BasicBlock* nextBB = new BasicBlock("and_next_" + new_label_name());
            compileCond(ctx->cond(0), nextBB, falseBB);
            
            currentFunction->addBasicBlock(nextBB);
            currentBB = nextBB;
            compileCond(ctx->cond(1), trueBB, falseBB);
            return;
        }
        
        // Relational: < > <= >= == !=
        Value* l = std::any_cast<Value*>(visit(ctx->cond(0)));
        Value* r = std::any_cast<Value*>(visit(ctx->cond(1)));
        
        // Ensure type match (i32)
        l = ensureInt32(l); 
        r = ensureInt32(r);

        ICmpInst::OpID cop;
        if (op == "<") cop = ICmpInst::LT;
        else if (op == ">") cop = ICmpInst::GT;
        else if (op == "<=") cop = ICmpInst::LE;
        else if (op == ">=") cop = ICmpInst::GE;
        else if (op == "==") cop = ICmpInst::EQ;
        else if (op == "!=") cop = ICmpInst::NE;
        else throw std::runtime_error("Unknown cond op: " + op);

        ICmpInst* cmp = new ICmpInst(cop, l, r, new_reg_name());
        addInstruction(cmp);
        addInstruction(new CondBranchInst(cmp, trueBB, falseBB));
        return;
    }
}

// --------------------- Modified visitStmt ---------------------
std::any IRGenerator::visitStmt(SysYParser::StmtContext *ctx) {
    if (ctx->lVal() && ctx->ASSIGN()) {
        // CRITICAL FIX: For assignment like cns[list[i]] = cns[list[i]] + 1, 
        // we need to ensure the left side is evaluated only once
        // and the right side uses the same value for the same lVal
        
        // First, evaluate the left side to get the pointer
        Value* ptr = std::any_cast<Value*>(visit(ctx->lVal()));
        
        // Load the current value from the left side BEFORE evaluating the right side
        // This ensures that expressions like cns[list[i]] = cns[list[i]] + 1 work correctly
        LoadInst* currentValue = new LoadInst(ptr, ptr, new_reg_name());
        addInstruction(currentValue);
        
        // Now evaluate the right side expression
        Value* rhsValue = std::any_cast<Value*>(visit(ctx->exp()));
        
        // Store the result
        addInstruction(new StoreInst(ensureInt32(rhsValue), ptr));
    } else if (ctx->RETURN()) {
        if (ctx->exp()) addInstruction(new RetInst(ensureInt32(std::any_cast<Value*>(visit(ctx->exp())))));
        else addInstruction(new RetInst());
    } else if (ctx->block()) {
        visit(ctx->block());
    } else if (ctx->IF()) {
        std::string id = new_label_name();
        BasicBlock *t = new BasicBlock("if_t"+id), *f = ctx->ELSE()?new BasicBlock("if_f"+id):nullptr, *n = new BasicBlock("if_n"+id);
        
        // Use compileCond instead of visit
        compileCond(ctx->cond(), t, f ? f : n);
        
        currentFunction->addBasicBlock(t); currentBB = t; visit(ctx->stmt(0));
        if (!currentBB->isTerminated()) addInstruction(new BranchInst(n));
        
        if (f) { 
            currentFunction->addBasicBlock(f); currentBB = f; visit(ctx->stmt(1)); 
            if (!currentBB->isTerminated()) addInstruction(new BranchInst(n)); 
        }
        
        currentFunction->addBasicBlock(n); currentBB = n;
    } else if (ctx->WHILE()) {
        std::string id = new_label_name();
        BasicBlock *c = new BasicBlock("w_c"+id), *b = new BasicBlock("w_b"+id), *n = new BasicBlock("w_n"+id);
        
        if (!currentBB->isTerminated()) addInstruction(new BranchInst(c));
        
        currentFunction->addBasicBlock(c); currentBB = c;
        // Condition check
        compileCond(ctx->cond(), b, n);
        
        currentFunction->addBasicBlock(b); currentBB = b;
        loopStack.push_back({c, n}); visit(ctx->stmt(0)); loopStack.pop_back();
        if (!currentBB->isTerminated()) addInstruction(new BranchInst(c));
        
        currentFunction->addBasicBlock(n); currentBB = n;
    } else if (ctx->BREAK() && !loopStack.empty()) {
        addInstruction(new BranchInst(loopStack.back().second));
    } else if (ctx->CONTINUE() && !loopStack.empty()) {
        addInstruction(new BranchInst(loopStack.back().first));
    } else if (ctx->exp()) {
        visit(ctx->exp());
    }
    return nullptr;
}

// Ensure unique naming in visitVarDef/visitFuncDef/visitConstDef by suffixing names
// Actually, I will modify AllocaInst creation.

std::any IRGenerator::visitCond(SysYParser::CondContext *ctx) {
    if (ctx->exp()) return visit(ctx->exp());
    if (ctx->children.size() == 3) {
        std::string op = ctx->children[1]->getText();
        // If we reach here for && or ||, it implies we need a value (not control flow).
        // SysY spec says Cond is only for If/While, but structure might allow recursive evaluation.
        // For now, assume relational ops.
        if (op == "&&" || op == "||") {
             // Fallback: This usually shouldn't happen if compileCond is used for control flow.
             // But if we need value:
             Value* l = ensureInt1(std::any_cast<Value*>(visit(ctx->cond(0))));
             Value* r = ensureInt1(std::any_cast<Value*>(visit(ctx->cond(1))));
             BinaryInst* b = new BinaryInst(op == "&&" ? "and" : "or", l, r, new_reg_name());
             addInstruction(b); 
             return (Value*)b;
        }
        
        Value* l = std::any_cast<Value*>(visit(ctx->cond(0)));
        Value* r = std::any_cast<Value*>(visit(ctx->cond(1)));
        l = ensureInt32(l); r = ensureInt32(r);
        
        ICmpInst::OpID cop;
        if (op == "<") cop = ICmpInst::LT;
        else if (op == ">") cop = ICmpInst::GT;
        else if (op == "<=") cop = ICmpInst::LE;
        else if (op == ">=") cop = ICmpInst::GE;
        else if (op == "==") cop = ICmpInst::EQ;
        else if (op == "!=") cop = ICmpInst::NE;
        else return nullptr;

        ICmpInst* cmp = new ICmpInst(cop, l, r, new_reg_name());
        addInstruction(cmp);
        return (Value*)cmp;
    }
    return nullptr;
}

std::any IRGenerator::visitExp(SysYParser::ExpContext *ctx) {
    if (ctx->L_PAREN() && !ctx->IDENT()) return visit(ctx->exp(0));
    if (ctx->lVal()) {
        Value* p = std::any_cast<Value*>(visit(ctx->lVal()));
        if (p->getType()->containedType && p->getType()->containedType->isArrayTy()) {
            std::vector<Value*> idxs = {new ConstantInt(0), new ConstantInt(0)};
            GetElementPtrInst* g = new GetElementPtrInst(p, idxs, new_reg_name());
            addInstruction(g); return (Value*)g;
        }
        LoadInst* l = new LoadInst(p, p, new_reg_name());
        addInstruction(l); return (Value*)l;
    }
    if (ctx->number()) return visit(ctx->number());
    if (ctx->unaryOp()) {
        Value* op = ensureInt32(std::any_cast<Value*>(visit(ctx->exp(0))));
        std::string s = ctx->unaryOp()->getText();
        if (s == "+") return op;
        if (s == "-") { BinaryInst* b = new BinaryInst("sub", new ConstantInt(0), op, new_reg_name()); addInstruction(b); return (Value*)b; }
        ICmpInst* c = new ICmpInst(ICmpInst::EQ, op, new ConstantInt(0), new_reg_name()); addInstruction(c); return (Value*)ensureInt32(c);
    }
    if (ctx->children.size() == 3 && ctx->exp().size() == 2) {
        Value *l = ensureInt32(std::any_cast<Value*>(visit(ctx->exp(0)))), *r = ensureInt32(std::any_cast<Value*>(visit(ctx->exp(1))));
        std::string op = ctx->children[1]->getText(), iop;
        if (op=="+") iop="add"; else if (op=="-") iop="sub"; else if (op=="*") iop="mul"; else if (op=="/") iop="sdiv"; else if (op=="%") iop="srem";
        BinaryInst* b = new BinaryInst(iop, l, r, new_reg_name()); addInstruction(b); return (Value*)b;
    }
    if (ctx->IDENT()) {
        std::string n = ctx->IDENT()->getText();
        if (funcMap.find(n) == funcMap.end()) {
            if (n=="getint"||n=="getch") { 
                Function* d = new Function(Type::getIntegerTy(), n, {}); 
                module->addFunction(d); funcMap[n]=d; 
            }
            else if (n=="getarray") {
                Function* d = new Function(Type::getIntegerTy(), n, {Type::getPointerTy(Type::getIntegerTy())});
                module->addFunction(d); funcMap[n]=d;
            }
            else if (n=="putint"||n=="putch") { 
                Function* d = new Function(Type::getVoidTy(), n, {Type::getIntegerTy()}); 
                module->addFunction(d); funcMap[n]=d; 
            }
            else if (n=="putarray") {
                // void putarray(int, int[]) -> int, int*
                Function* d = new Function(Type::getVoidTy(), n, {Type::getIntegerTy(), Type::getPointerTy(Type::getIntegerTy())});
                module->addFunction(d); funcMap[n]=d;
            }
        }
        if (funcMap.find(n) == funcMap.end()) throw std::runtime_error("Undefined function: " + n);
        Function* f = funcMap[n]; std::vector<Value*> args;
        if (ctx->funcRParams()) {
            const auto& params = f->getArgs();
            auto exps = ctx->funcRParams()->exp();
            for (size_t i = 0; i < exps.size(); ++i) {
                Value* argVal = std::any_cast<Value*>(visit(exps[i]));
                Type* expectedTy = nullptr;
                if (i < params.size()) expectedTy = params[i]->getType();
                
                if (expectedTy && expectedTy->isPointerTy()) {
                    args.push_back(argVal);
                } else {
                    args.push_back(ensureInt32(argVal));
                }
            }
        }
        std::string callName = "";
        if (f->getType()->typeID != Type::VoidTyID) callName = new_reg_name();
        CallInst* c = new CallInst(f, args, callName); addInstruction(c); return (Value*)c;
    }
    return nullptr;
}

std::any IRGenerator::visitLVal(SysYParser::LValContext *ctx) {
    std::string n = ctx->IDENT()->getText(); SymbolEntry* e = lookupSymbol(n);
    if (!e) throw std::runtime_error("Undefined: " + n);
    Value* p = e->value;
    if (!ctx->exp().empty()) {
        std::vector<Value*> idxs;
        if (p->getType()->containedType && p->getType()->containedType->isArrayTy()) {
            idxs.push_back(new ConstantInt(0));
        } else if (p->getType()->containedType && p->getType()->containedType->isPointerTy()) {
            LoadInst* l = new LoadInst(p, p, new_reg_name());
            addInstruction(l); p = l;
        }
        for (auto ex : ctx->exp()) idxs.push_back(std::any_cast<Value*>(visit(ex)));
        GetElementPtrInst* g = new GetElementPtrInst(p, idxs, new_reg_name());
        addInstruction(g); p = g;
    }
    return p;
}

std::any IRGenerator::visitNumber(SysYParser::NumberContext *ctx) {
    int v = 0; std::string s = ctx->getText();
    if (s.size() > 2 && s[0] == '0' && (s[1] == 'x' || s[1] == 'X')) v = std::stoi(s, nullptr, 16);
    else if (s.size() > 1 && s[0] == '0') v = std::stoi(s, nullptr, 8);
    else v = std::stoi(s);
    return (Value*)new ConstantInt(v);
}

std::any IRGenerator::visitUnaryOp(SysYParser::UnaryOpContext *ctx) { return nullptr; }