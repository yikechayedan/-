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
    return v;
}

Value* IRGenerator::ensureInt1(Value* v) {
    if (!v) return nullptr;
    if (v->getType()->typeID == Type::IntegerTyID) {
        ICmpInst* cmp = new ICmpInst(ICmpInst::NE, v, new ConstantInt(0), new_reg_name());
        addInstruction(cmp); return cmp;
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
    module = std::make_unique<Module>("moudle");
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
        module->addGlobalDeclaration(g); scopeStack.back()[name] = {ty, g, true};
    } else {
        AllocaInst* a = new AllocaInst(ty, name); addInstruction(a);
        scopeStack.back()[name] = {ty, a, true};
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
        AllocaInst* a = new AllocaInst(ty, name); addInstruction(a);
        scopeStack.back()[name] = {ty, a, false};
        if (ctx->ASSIGN()) {
            std::vector<Value*> flat; flattenInitList(ctx->initVal(), ty, flat);
            if (dims.empty()) { addInstruction(new StoreInst(ensureInt32(flat[0]), a)); }
            else {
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
        AllocaInst* a = new AllocaInst(args[i]->getType(), pNames[i]);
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

std::any IRGenerator::visitStmt(SysYParser::StmtContext *ctx) {
    if (ctx->lVal() && ctx->ASSIGN()) {
        Value* ptr = std::any_cast<Value*>(visit(ctx->lVal()));
        addInstruction(new StoreInst(ensureInt32(std::any_cast<Value*>(visit(ctx->exp()))), ptr));
    } else if (ctx->RETURN()) {
        if (ctx->exp()) addInstruction(new RetInst(ensureInt32(std::any_cast<Value*>(visit(ctx->exp())))));
        else addInstruction(new RetInst());
    } else if (ctx->block()) visit(ctx->block());
    else if (ctx->IF()) {
        std::string id = new_label_name();
        BasicBlock *t = new BasicBlock("if_t"+id), *f = ctx->ELSE()?new BasicBlock("if_f"+id):nullptr, *n = new BasicBlock("if_n"+id);
        addInstruction(new CondBranchInst(ensureInt1(std::any_cast<Value*>(visit(ctx->cond()))), t, f?f:n));
        currentFunction->addBasicBlock(t); currentBB = t; visit(ctx->stmt(0));
        if (!currentBB->isTerminated()) addInstruction(new BranchInst(n));
        if (f) { currentFunction->addBasicBlock(f); currentBB = f; visit(ctx->stmt(1)); if (!currentBB->isTerminated()) addInstruction(new BranchInst(n)); }
        currentFunction->addBasicBlock(n); currentBB = n;
    } else if (ctx->WHILE()) {
        std::string id = new_label_name();
        BasicBlock *c = new BasicBlock("w_c"+id), *b = new BasicBlock("w_b"+id), *n = new BasicBlock("w_n"+id);
        if (!currentBB->isTerminated()) addInstruction(new BranchInst(c));
        currentFunction->addBasicBlock(c); currentBB = c;
        addInstruction(new CondBranchInst(ensureInt1(std::any_cast<Value*>(visit(ctx->cond()))), b, n));
        currentFunction->addBasicBlock(b); currentBB = b;
        loopStack.push_back({c, n}); visit(ctx->stmt(0)); loopStack.pop_back();
        if (!currentBB->isTerminated()) addInstruction(new BranchInst(c));
        currentFunction->addBasicBlock(n); currentBB = n;
    } else if (ctx->BREAK() && !loopStack.empty()) addInstruction(new BranchInst(loopStack.back().second));
    else if (ctx->CONTINUE() && !loopStack.empty()) addInstruction(new BranchInst(loopStack.back().first));
    else if (ctx->exp()) visit(ctx->exp());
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
            if (n=="getint"||n=="getch"||n=="getarray") { 
                Function* d = new Function(Type::getIntegerTy(), n, {}); 
                module->addFunction(d); funcMap[n]=d; 
            }
            else if (n=="putint"||n=="putch") { 
                Function* d = new Function(Type::getVoidTy(), n, {Type::getIntegerTy()}); 
                module->addFunction(d); funcMap[n]=d; 
            }
        }
        if (funcMap.find(n) == funcMap.end()) throw std::runtime_error("Undefined function: " + n);
        Function* f = funcMap[n]; std::vector<Value*> args;
        if (ctx->funcRParams()) for (auto e : ctx->funcRParams()->exp()) args.push_back(ensureInt32(std::any_cast<Value*>(visit(e))));
        CallInst* c = new CallInst(f, args, new_reg_name()); addInstruction(c); return (Value*)c;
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
        } /* else if (p->getType()->containedType && p->getType()->containedType->isPointerTy()) {
            LoadInst* l = new LoadInst(p, p, new_reg_name());
            addInstruction(l); p = l;
        } */
        for (auto ex : ctx->exp()) idxs.push_back(std::any_cast<Value*>(visit(ex)));
        GetElementPtrInst* g = new GetElementPtrInst(p, idxs, new_reg_name());
        addInstruction(g); p = g;
    }
    return p;
}

std::any IRGenerator::visitCond(SysYParser::CondContext *ctx) {
    if (ctx->exp()) return visit(ctx->exp());
    if (ctx->children.size() == 3) {
        Value *l = std::any_cast<Value*>(visit(ctx->cond(0))), *r = std::any_cast<Value*>(visit(ctx->cond(1)));
        std::string op = ctx->children[1]->getText();
        if (op == "&&" || op == "||") {
            l = ensureInt1(l); r = ensureInt1(r);
            BinaryInst* b = new BinaryInst(op == "&&" ? "and" : "or", l, r, new_reg_name());
            addInstruction(b); return (Value*)b;
        }
        ICmpInst::OpID cop;
        if (op == "<") cop = ICmpInst::LT; else if (op == ">") cop = ICmpInst::GT; else if (op == "<=") cop = ICmpInst::LE; else if (op == ">=") cop = ICmpInst::GE; else if (op == "==") cop = ICmpInst::EQ; else cop = ICmpInst::NE;
        ICmpInst* c = new ICmpInst(cop, l, r, new_reg_name()); addInstruction(c); return (Value*)c;
    }
    return nullptr;
}

std::any IRGenerator::visitNumber(SysYParser::NumberContext *ctx) {
    int v = 0; std::string s = ctx->getText();
    if (s.size() > 2 && s[0] == '0' && (s[1] == 'x' || s[1] == 'X')) v = std::stoi(s, nullptr, 16);
    else if (s.size() > 1 && s[0] == '0') v = std::stoi(s, nullptr, 8);
    else v = std::stoi(s);
    return (Value*)new ConstantInt(v);
}

std::any IRGenerator::visitUnaryOp(SysYParser::UnaryOpContext *ctx) { return nullptr; }