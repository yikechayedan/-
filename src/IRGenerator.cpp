#include "IRGenerator.h"
#include <iostream>
#include <sstream>

// --- I. 辅助函数实现 ---

// 查找符号：从当前作用域向上查找
SymbolEntry* IRGenerator::lookupSymbol(const std::string& name) {
    // 从最内层作用域开始向前迭代
    for (auto it = scopeStack.rbegin(); it != scopeStack.rend(); ++it) {
        if (it->count(name)) {
            return &(*it)[name];
        }
    }
    return nullptr;
}

// 插入指令到当前基本块
void IRGenerator::addInstruction(Instruction* inst) {
    if (!currentBB) {
        throw std::runtime_error("Cannot add instruction: currentBB is nullptr.");
    }
    currentBB->addInstruction(inst);
}

int IRGenerator::computeConstValue(SysYParser::ExpContext *ctx) {
    // 场景 1: 叶子节点 - number
    if (ctx->number()) {
        return std::stoi(ctx->number()->getText());
    }

    // 场景 2: 表达式递归

    if (ctx->children.size() > 1) {
        // 查找操作符的位置
        int opIndex = -1;
        std::string op;

        for (size_t i = 1; i < ctx->children.size() - 1; ++i) {
            std::string tokenText = ctx->children[i]->getText();
            if (tokenText == "+" || tokenText == "-" || 
                tokenText == "*" || tokenText == "/" || tokenText == "%") {
                op = tokenText;
                opIndex = i;
                break; // 找到第一个操作符就停止
            }
        }
        
        if (opIndex != -1) {
            // 确保左右子节点是 ExpContext 类型（这依赖于 ANTLR 的 Any 包装和上下文结构）
            SysYParser::ExpContext* leftCtx = 
                dynamic_cast<SysYParser::ExpContext*>(ctx->children[opIndex - 1]);
            SysYParser::ExpContext* rightCtx = 
                dynamic_cast<SysYParser::ExpContext*>(ctx->children[opIndex + 1]);
                
            if (leftCtx && rightCtx) {
                int left = computeConstValue(leftCtx);
                int right = computeConstValue(rightCtx);

                if (op == "+") return left + right;
                if (op == "-") return left - right;
                if (op == "*") return left * right;
                if (op == "/") {
                    if (right == 0) throw std::runtime_error("Division by zero in constant folding.");
                    return left / right;
                }
                if (op == "%") {
                    if (right == 0) throw std::runtime_error("Modulo by zero in constant folding.");
                    return left % right;
                }
            }
        }
    }
    
    // 场景 3: 单个子表达式或被括号包裹的表达式 (Exp -> (Exp) 或 Exp -> UnaryExp)
    // 递归访问第一个/唯一的子节点。
    if (ctx->children.size() == 1 || 
        (ctx->children.size() == 3 && ctx->children[0]->getText() == "(")) {
        
        // 访问 Exp (如果是 (Exp) 则访问第二个子节点)
        int childIndex = (ctx->children[0]->getText() == "(") ? 1 : 0;
        
        SysYParser::ExpContext* childCtx = 
             dynamic_cast<SysYParser::ExpContext*>(ctx->children[childIndex]);
        
        if (childCtx) {
            return computeConstValue(childCtx);
        }
    }
    
    // 如果是 LVal 或其他复杂表达式，这里会失败，但对于常量表达式是可用的。
    throw std::runtime_error("Unsupported constant expression structure.");
}

// --- II. 构造函数 ---

IRGenerator::IRGenerator() {
    // 初始化 Module，名称为 "SysYModule"
    module = std::make_unique<Module>("moudle");
    
    // 初始化全局作用域
    scopeStack.emplace_back(); 
}

// ****************************
// 1. 整个编译单元
// ****************************
std::any IRGenerator::visitCompUnit(SysYParser::CompUnitContext *ctx) {
    // 遍历 CompUnit 中的所有 Decl 或 FuncDef
    for (auto child : ctx->children) {
        visit(child);
    }
    return nullptr;
}

// ****************************
// 2. 声明和定义
// ****************************
//Decl: ConstDecl | VarDecl | FuncDef
std::any IRGenerator::visitDecl(SysYParser::DeclContext *ctx) {
    if (ctx->constDecl()) {
        return visit(ctx->constDecl());
    } else if (ctx->varDecl()) {
        return visit(ctx->varDecl());
    }
    // FuncDef 不通过 Decl 访问，而是 CompUnit 直接访问
    return nullptr; 
}

std::any IRGenerator::visitConstDecl(SysYParser::ConstDeclContext *ctx) {
    for (auto def : ctx->constDef()) {
        visit(def);
    }
    return nullptr;
}

std::any IRGenerator::visitBType(SysYParser::BTypeContext *ctx) { return nullptr; }

std::any IRGenerator::visitConstDef(SysYParser::ConstDefContext *ctx) {
    std::string name = ctx->IDENT()->getText();
    
    Type* type = Type::getIntegerTy();
    bool isArray = !ctx->exp().empty(); // Note: constDef uses exp directly for dims
    std::vector<int> dims;
    
    if (isArray) {
        for (auto exp : ctx->exp()) {
            int dim = computeConstValue(exp);
            dims.push_back(dim);
        }
        for (auto it = dims.rbegin(); it != dims.rend(); ++it) {
            type = Type::getArrayTy(type, *it);
        }
    }
    
    // Check Global
    if (scopeStack.size() == 1) { // Global Scope
         Value* initVal = nullptr;
         // ConstDef must have initVal
         // For now, only support scalar or zero-init arrays
         if (!isArray) {
             int val = computeConstValue(ctx->constInitVal()->exp());
             initVal = new ConstantInt(val);
         } else {
             // TODO: Array Const Init
             initVal = nullptr; // Zero init
         }
         
         GlobalVariable* gVar = new GlobalVariable(type, name, initVal);
         module->addGlobalDeclaration(gVar); 
         
         SymbolEntry entry = {type, gVar, true}; // true for isConstant
         scopeStack.back()[name] = entry;
         
    } else {
        // Local Variable
        AllocaInst* alloca = new AllocaInst(type, name);
        addInstruction(alloca);
        
        SymbolEntry entry = {type, alloca, true}; 
        scopeStack.back()[name] = entry;
        
        if (!isArray) {
             Value* val = std::any_cast<Value*>(visit(ctx->constInitVal()));
             addInstruction(new StoreInst(val, alloca));
        } else {
            // TODO: Local Array Const Init
        }
    }
    
    return nullptr;
}

std::any IRGenerator::visitConstInitVal(SysYParser::ConstInitValContext *ctx) {
    if (ctx->exp()) {
        return visit(ctx->exp());
    }
    return nullptr;
}
std::any IRGenerator::visitVarDecl(SysYParser::VarDeclContext *ctx) {
    for (auto def : ctx->varDef()) {
        visit(def);
    }
    return nullptr;
}

std::any IRGenerator::visitInitVal(SysYParser::InitValContext *ctx) {
    if (ctx->exp()) {
        return visit(ctx->exp());
    } else if (ctx->L_BRACE()) {
        // 数组初始化 { ... }
        std::vector<Value*> elements;
        // 注意：SysY 初始化可以是嵌套的，也可能是扁平的。
        // 这里简化处理：假设是一维数组或者扁平化处理。
        // 实际上需要根据 Type 来构建 ConstantArray (可能嵌套)。
        // 暂时只处理一维 int 数组。
        for (auto init : ctx->initVal()) {
            Value* val = std::any_cast<Value*>(visit(init));
            elements.push_back(val);
        }
        // 推导类型： [N x i32]
        // N = elements.size()
        // 注意：这里只是初始化列表的类型。实际变量类型可能更大（padding）。
        // 暂时假设完全匹配。
        // 如果 elements 空，可能是 {} -> zeroinit?
        
        Type* elemType = Type::getIntegerTy(); // 假设元素是 int
        if (!elements.empty()) elemType = elements[0]->getType();
        
        Type* arrayType = Type::getArrayTy(elemType, elements.size());
        return (Value*)new ConstantArray(arrayType, elements);
    }
    return nullptr;
}

// ...

std::any IRGenerator::visitVarDef(SysYParser::VarDefContext *ctx) {
    std::string name = ctx->IDENT()->getText();
    
    Type* type = Type::getIntegerTy();
    bool isArray = !ctx->exp().empty();
    std::vector<int> dims;
    
    if (isArray) {
        for (auto exp : ctx->exp()) {
            int dim = computeConstValue(exp);
            dims.push_back(dim);
        }
        // 构造数组类型: [d1 x [d2 x i32]]
        for (auto it = dims.rbegin(); it != dims.rend(); ++it) {
            type = Type::getArrayTy(type, *it);
        }
    }
    
    // Check Global
    if (scopeStack.size() == 1) { // Global Scope
         Value* initVal = nullptr;
         if (ctx->ASSIGN()) {
             Value* visitedInit = std::any_cast<Value*>(visit(ctx->initVal()));
             if (isArray) {
                 // initVal 应该是 ConstantArray
                 // 需要检查 ConstantArray 大小是否匹配，如果不匹配(padding)需要补0。
                 // 暂时假设匹配。
                 initVal = visitedInit;
             } else {
                 // global scalar must be constant
                 // But visit(initVal) -> visitExp -> might return Instruction if not optimized?
                 // global init 必须是 ConstantInt.
                 // computeConstValue?
                 int val = computeConstValue(ctx->initVal()->exp());
                 initVal = new ConstantInt(val);
             }
         } else {
             // 0 init (nullptr -> zeroinitializer)
         }
         
         GlobalVariable* gVar = new GlobalVariable(type, name, initVal);
         module->addGlobalDeclaration(gVar); 
         
         SymbolEntry entry = {type, gVar, false};
         scopeStack.back()[name] = entry;
         
    } else {
        // Local Variable
        AllocaInst* alloca = new AllocaInst(type, name);
        addInstruction(alloca);
        
        SymbolEntry entry = {type, alloca, false}; 
        scopeStack.back()[name] = entry;
        
        if (ctx->ASSIGN()) {
            if (isArray) {
                // 局部数组初始化
                Value* initData = std::any_cast<Value*>(visit(ctx->initVal()));
                if (ConstantArray* ca = dynamic_cast<ConstantArray*>(initData)) {
                    // 生成 store 指令
                    const auto& elems = ca->getElements();
                    for (size_t i = 0; i < elems.size(); ++i) {
                        // gep %alloca, 0, i
                        // 注意：多维数组需要展平或递归 gep. 暂时只支持 1D.
                        // TODO: Multi-dim support
                        
                        std::vector<Value*> idxs;
                        idxs.push_back(new ConstantInt(0)); // deref array ptr
                        idxs.push_back(new ConstantInt(i));
                        
                        GetElementPtrInst* gep = new GetElementPtrInst(alloca, idxs, new_reg_name());
                        addInstruction(gep);
                        
                        addInstruction(new StoreInst(elems[i], gep));
                    }
                }
            } else {
                Value* initVal = std::any_cast<Value*>(visit(ctx->initVal()));
                addInstruction(new StoreInst(initVal, alloca));
            }
        }
    }
    
    return nullptr;
}

// ****************************
// 3. 函数
// ****************************
// FuncDef: FuncType IDENT '(' [ FuncFParams ] ')' block
std::any IRGenerator::visitFuncDef(SysYParser::FuncDefContext *ctx) {
    std::string name = ctx->IDENT()->getText();
    Type* retType = std::any_cast<Type*>(visit(ctx->funcType()));
    
    // Reset reg name counter for new function
    reset_name_count();

    // 0. 预处理参数类型
    std::vector<Type*> paramTypes;
    std::vector<std::string> paramNames;
    if (ctx->funcFParams()) {
        auto paramsCtx = ctx->funcFParams();
        for (auto param : paramsCtx->funcFParam()) {
             // 目前只支持 int (FuncFParam -> BType IDENT ...)
             // TODO: Array support
             paramTypes.push_back(Type::getIntegerTy());
             paramNames.push_back(param->IDENT()->getText());
        }
    }

    // 1. 创建 Function
    Function* func = new Function(retType, name, paramTypes);
    module->addFunction(func);
    funcMap[name] = func; // 注册到函数表
    
    // 2. 设置当前上下文
    currentFunction = func;
    // 手动创建 entry block
    BasicBlock* entry = new BasicBlock("entry");
    func->addBasicBlock(entry);
    currentBB = entry;
    
    // 3. 进入新的作用域 (函数作用域)
    scopeStack.emplace_back();

    // 4. 参数处理：将 Parameter (Value) store 到 Alloca 中
    const auto& args = func->getArgs();
    for (size_t i = 0; i < args.size(); ++i) {
        // alloca
        AllocaInst* alloca = new AllocaInst(args[i]->getType(), paramNames[i]);
        addInstruction(alloca);
        // store arg -> alloca
        addInstruction(new StoreInst(args[i], alloca));
        // register symbol
        SymbolEntry entry = {args[i]->getType(), alloca, false};
        scopeStack.back()[paramNames[i]] = entry;
    }

    // 5. 访问函数体 block
    visit(ctx->block());

    // 6. 检查和添加终结指令
    if (!currentBB->isTerminated()) {
        if (retType->typeID == Type::VoidTyID) {
            addInstruction(new RetInst()); 
        } else {
             addInstruction(new RetInst(new ConstantInt(0)));
        }
    }
    
    // 7. 退出作用域
    scopeStack.pop_back();

    // 8. 清理上下文
    currentFunction = nullptr;
    currentBB = nullptr;

    return nullptr;
}

// FuncType: 'void' | 'int'
std::any IRGenerator::visitFuncType(SysYParser::FuncTypeContext *ctx) {
    if (ctx->getText() == "int") {
        return Type::getIntegerTy();
    }
    return Type::getVoidTy();
}

// FuncFParams / FuncFParam / FuncRParams: (简化为不实现)
std::any IRGenerator::visitFuncFParams(SysYParser::FuncFParamsContext *ctx) { return nullptr; }
std::any IRGenerator::visitFuncFParam(SysYParser::FuncFParamContext *ctx) { return nullptr; }
std::any IRGenerator::visitFuncRParams(SysYParser::FuncRParamsContext *ctx) { return nullptr; }


// ****************************
// 4. 语句和块
// ****************************
// block: '{' { blockItem } '}'
std::any IRGenerator::visitBlock(SysYParser::BlockContext *ctx) {
    // 1. 进入新的作用域 (block 作用域)
    scopeStack.emplace_back();

    // 2. 访问 blockItem
    for (auto blockItem : ctx->blockItem()) {
        visit(blockItem);
    }

    // 3. 退出作用域
    scopeStack.pop_back();

    return nullptr;
}

// blockItem: Decl | Stmt
std::any IRGenerator::visitBlockItem(SysYParser::BlockItemContext *ctx) {
    return visitChildren(ctx);
}

// Stmt: (赋值、表达式、控制流、return)

std::any IRGenerator::visitStmt(SysYParser::StmtContext *ctx) {

    // 1. Stmt -> lVal '=' exp ';' (赋值语句)

    if (ctx->lVal() && ctx->ASSIGN() && ctx->exp()) {

        Value* ptrValue = std::any_cast<Value*>(visit(ctx->lVal())); 

        Value* valueToStore = std::any_cast<Value*>(visit(ctx->exp()));

        addInstruction(new StoreInst(valueToStore, ptrValue));



    // 2. Stmt -> exp ';'

    } else if (ctx->exp() && !ctx->RETURN()) {

        visit(ctx->exp());



    // 3. Stmt -> 'return' [exp] ';'

    } else if (ctx->RETURN()) {

        if (ctx->exp()) {

            Value* retVal = std::any_cast<Value*>(visit(ctx->exp()));

            addInstruction(new RetInst(retVal));

        } else {

            addInstruction(new RetInst());

        }

        

    // 4. Stmt -> block

    } else if (ctx->block()) {

        visit(ctx->block());

        

        // 5. Stmt -> IF '(' cond ')' stmt [ ELSE stmt ]

        

        } else if (ctx->IF()) {

        

            BasicBlock* trueBB = new BasicBlock("if_true_" + new_label_name());

        

            BasicBlock* falseBB = ctx->ELSE() ? new BasicBlock("if_false_" + new_label_name()) : nullptr;

        

            BasicBlock* nextBB = new BasicBlock("if_next_" + new_label_name());

        

    

        

            // 1. Condition

        

            Value* cond = std::any_cast<Value*>(visit(ctx->cond()));

        

            // 如果 cond 是 i32, 转为 i1

        

            if (cond->getType()->isIntegerTy()) {

        

                 ICmpInst* cmp = new ICmpInst(ICmpInst::NE, cond, new ConstantInt(0), new_reg_name());

        

                 addInstruction(cmp);

        

                 cond = cmp;

        

            }

        

    

        

            // 2. Branch

        

            if (ctx->ELSE()) {

        

                addInstruction(new CondBranchInst(cond, trueBB, falseBB));

        

            } else {

        

                addInstruction(new CondBranchInst(cond, trueBB, nextBB));

        

            }

        

    

        

            // 3. True Block

        

            currentFunction->addBasicBlock(trueBB);

        

            currentBB = trueBB;

        

            visit(ctx->stmt(0));

        

            if (!currentBB->isTerminated()) addInstruction(new BranchInst(nextBB));

        

    

        

            // 4. False Block (Optional)

        

            if (ctx->ELSE()) {

        

                currentFunction->addBasicBlock(falseBB);

        

                currentBB = falseBB;

        

                visit(ctx->stmt(1));

        

                if (!currentBB->isTerminated()) addInstruction(new BranchInst(nextBB));

        

            }

        

    

        

            // 5. Next Block

        

            currentFunction->addBasicBlock(nextBB);

        

            currentBB = nextBB;

        

    

        

        // 6. Stmt -> WHILE '(' cond ')' stmt

        

        } else if (ctx->WHILE()) {

        

            BasicBlock* condBB = new BasicBlock("while_cond_" + new_label_name());

        

            BasicBlock* bodyBB = new BasicBlock("while_body_" + new_label_name());

        

            BasicBlock* nextBB = new BasicBlock("while_next_" + new_label_name());

        

    

        

            // Jump to cond

        

            if (!currentBB->isTerminated()) addInstruction(new BranchInst(condBB));

        

    

        

            // 1. Cond Block

        

            currentFunction->addBasicBlock(condBB);

        

            currentBB = condBB;

        

            Value* cond = std::any_cast<Value*>(visit(ctx->cond()));

        

             if (cond->getType()->isIntegerTy()) {

        

                 ICmpInst* cmp = new ICmpInst(ICmpInst::NE, cond, new ConstantInt(0), new_reg_name());

        

                 addInstruction(cmp);

        

                 cond = cmp;

        

            }

        

            addInstruction(new CondBranchInst(cond, bodyBB, nextBB));

        

    

        

            // 2. Body Block

        

            currentFunction->addBasicBlock(bodyBB);

        

            currentBB = bodyBB;

        

            loopStack.push_back({condBB, nextBB}); // Push Loop Stack

        

            visit(ctx->stmt(0));

        

            loopStack.pop_back(); // Pop Loop Stack

        

            if (!currentBB->isTerminated()) addInstruction(new BranchInst(condBB));

        

    

        

            // 3. Next Block

        

            currentFunction->addBasicBlock(nextBB);

        

            currentBB = nextBB;



    // 7. Break / Continue

    } else if (ctx->BREAK()) {

        if (!loopStack.empty()) {

            addInstruction(new BranchInst(loopStack.back().second)); // Jump to nextBB

        }

    } else if (ctx->CONTINUE()) {

         if (!loopStack.empty()) {

            addInstruction(new BranchInst(loopStack.back().first)); // Jump to condBB

        }

    }

    

    return nullptr;

}



std::any IRGenerator::visitExp(SysYParser::ExpContext *ctx) {

    // 1. 尝试常量折叠 (可选优化)

    // try {

    //     int val = computeConstValue(ctx);

    //     return (Value*)new ConstantInt(val);

    // } catch (...) { /* 忽略，继续生成指令 */ }



    // 2. 处理不同类型的表达式



    // (Exp)

    if (ctx->L_PAREN() && ctx->children.size() == 3) { // ( exp )

        return visit(ctx->exp(0));

    }



    // LVal -> Load

    if (ctx->lVal()) {

        Value* ptr = std::any_cast<Value*>(visit(ctx->lVal()));

        // 生成 load 指令

        // 名字可以是临时变量名

        LoadInst* load = new LoadInst(ptr, ptr, new_reg_name());

        addInstruction(load);

        return (Value*)load;

    }



    // Number

    if (ctx->number()) {

        return visit(ctx->number());

    }



    // UnaryOp Exp

    if (ctx->unaryOp()) {

        std::string op = ctx->unaryOp()->getText();

        Value* operand = std::any_cast<Value*>(visit(ctx->exp(0)));

        

        if (op == "+") {

            return operand;

        } else if (op == "-") {

            // 0 - operand

            BinaryInst* sub = new BinaryInst("sub", new ConstantInt(0), operand, new_reg_name());

            addInstruction(sub);

            return (Value*)sub;

        } else if (op == "!") {

            // !x -> icmp eq x, 0 -> zext to i32

            // 暂时只支持逻辑非，返回 i32 (0 或 1)

            ICmpInst* cmp = new ICmpInst(ICmpInst::EQ, operand, new ConstantInt(0), new_reg_name());

            addInstruction(cmp);

            // SysY 中 !exp 的结果是 int 0 或 1。

            // 这里我们可能需要 ZExt 指令 (Zero Extend)。

            // 既然没有 ZExt，我们可以用 select 或者 (conditional) ? 1 : 0

            // 简单 hack: 假设我们还没严格区分 i1 和 i32 在 arithmetic 中。

            // 但 LLVM 强类型。

            // 既然我们没有 ZExtInst，暂时返回 i1 的 cmp 结果。

            // 注意：如果在算术运算中使用，可能会出错。

            return (Value*)cmp; 

        }

    }



    // Exp op Exp

    if (ctx->children.size() == 3) {

        Value* left = std::any_cast<Value*>(visit(ctx->exp(0)));

        Value* right = std::any_cast<Value*>(visit(ctx->exp(1)));

        std::string op = ctx->children[1]->getText();

        std::string instOp;



        if (op == "+") instOp = "add";

        else if (op == "-") instOp = "sub";

        else if (op == "*") instOp = "mul";

        else if (op == "/") instOp = "sdiv";

        else if (op == "%") instOp = "srem";

        else return nullptr; // TODO: 逻辑运算符



        BinaryInst* binInst = new BinaryInst(instOp, left, right, new_reg_name());

        addInstruction(binInst);

        return (Value*)binInst;

    }

    

            // 函数调用 IDENT '(' ... ')'

    

            if (ctx->IDENT()) {

    

                 std::string funcName = ctx->IDENT()->getText();

    

                 if (funcMap.find(funcName) == funcMap.end()) {

    

                     // 临时：如果找不到，声明它

    

                     if (funcName == "getint" || funcName == "getch" || funcName == "getarray") {

    

                          std::vector<Type*> params; 

    

                          Function* decl = new Function(Type::getIntegerTy(), funcName, params);

    

                          module->addFunction(decl);

    

                          funcMap[funcName] = decl;

    

                     } else if (funcName == "putint" || funcName == "putch") {

    

                          std::vector<Type*> params;

    

                          params.push_back(Type::getIntegerTy());

    

                          Function* decl = new Function(Type::getVoidTy(), funcName, params);

    

                          module->addFunction(decl);

    

                          funcMap[funcName] = decl;

    

                     } else {

    

                          // throw std::runtime_error("Undefined function: " + funcName);

    

                     }

    

                 }

    

                 

    

                 Function* func = funcMap[funcName];

    

                 std::vector<Value*> args;

    

                 if (ctx->funcRParams()) {

    

                     for (auto exp : ctx->funcRParams()->exp()) {

    

                         args.push_back(std::any_cast<Value*>(visit(exp)));

    

                     }

    

                 }

    

                 

    

                 CallInst* call = new CallInst(func, args, new_reg_name());

    

                 addInstruction(call);

    

                 return (Value*)call;

    

            }

    

        

    

            return nullptr;

    

        }

    

        

    

        std::any IRGenerator::visitLVal(SysYParser::LValContext *ctx) {
    std::string name = ctx->IDENT()->getText();
    SymbolEntry* entry = lookupSymbol(name);
    
    if (!entry) {
        throw std::runtime_error("Undefined variable: " + name);
    }
    
    Value* ptr = entry->value;
    
    // 如果有索引 [exp]
    if (!ctx->exp().empty()) {
        std::vector<Value*> idxs;
        // 如果是数组指针 (Alloca [10 x i32]*)，第一个索引通常是 0 (解引用 array ptr 到 array)
        // 除非它是函数参数传进来的 i32*
        if (ptr->getType()->containedType->isArrayTy()) {
            idxs.push_back(new ConstantInt(0));
        } else if (ptr->getType()->containedType->isPointerTy()) {
             // 如果是指针的指针 (i32**)，load 出来是 i32*
             // 这里 SysY 函数参数 int a[] 其实是 i32*
             // 但是我们 alloca 它是 i32** (local var storing param)
             // 所以 load 得到 i32*。
             // 此时第一个索引是 offset.
             
             // 实际上 visitLVal 返回的是地址。
             // 如果参数是 i32* %arg0.
             // 我们 alloca %p = alloca i32*. store %arg0 -> %p.
             // lookupSymbol 返回 %p (i32**).
             // 这里的 ptr 是 %p.
             // 我们需要先 load %p 得到 %arg0 (i32*).
             // 然后 GEP %arg0, idx.
             
             // 简单起见，SymbolEntry 里的 value 是 alloca 的结果。
             // 如果是数组参数，Type 是 PointerType(Integer).
             // Alloca 是 PointerType(PointerType(Integer)).
             
             // TODO: Check if it's a pointer parameter.
             // Currently I only support [N x i32].
             // If it's function param `int a[]`, it's `i32*`.
             // My `visitFuncDef` handles params as `i32` (IntegerTy).
             // I haven't implemented array params yet! 
             // "TODO: Array support" in visitFuncDef.
             // So for now, we assume it's `[N x i32]*` (Global/Local Array).
        }
        
        for (auto exp : ctx->exp()) {
            Value* idx = std::any_cast<Value*>(visit(exp));
            idxs.push_back(idx);
        }
        
        GetElementPtrInst* gep = new GetElementPtrInst(ptr, idxs, new_reg_name());
        addInstruction(gep);
        ptr = gep;
    }
    
    // 返回变量的地址 (Value*)
    return ptr;
}

std::any IRGenerator::visitCond(SysYParser::CondContext *ctx) {
    // cond : exp
    if (ctx->exp()) {
        return visit(ctx->exp());
    }
    
    // cond : cond op cond
    if (ctx->children.size() == 3) {
         Value* left = std::any_cast<Value*>(visit(ctx->cond(0)));
         Value* right = std::any_cast<Value*>(visit(ctx->cond(1)));
         std::string op = ctx->children[1]->getText();
         
         // 关系运算 (LT GT LE GE EQ NEQ)
         if (op == "<" || op == ">" || op == "<=" || op == ">=" || op == "==" || op == "!=") {
             ICmpInst::OpID cmpOp;
             if (op == "<") cmpOp = ICmpInst::LT;
             else if (op == ">") cmpOp = ICmpInst::GT;
             else if (op == "<=") cmpOp = ICmpInst::LE;
             else if (op == ">=") cmpOp = ICmpInst::GE;
             else if (op == "==") cmpOp = ICmpInst::EQ;
             else if (op == "!=") cmpOp = ICmpInst::NE;
             
             ICmpInst* cmp = new ICmpInst(cmpOp, left, right, new_reg_name());
             addInstruction(cmp);
             return (Value*)cmp;
         }
         
         // 逻辑运算 (AND OR) - 暂无短路
         if (op == "&&" || op == "||") {
             // 确保 operand 是 i1
             if (left->getType()->isIntegerTy()) {
                 ICmpInst* c = new ICmpInst(ICmpInst::NE, left, new ConstantInt(0), new_reg_name());
                 addInstruction(c);
                 left = c;
             }
             if (right->getType()->isIntegerTy()) {
                 ICmpInst* c = new ICmpInst(ICmpInst::NE, right, new ConstantInt(0), new_reg_name());
                 addInstruction(c);
                 right = c;
             }
             
             std::string binOp = (op == "&&") ? "and" : "or";
             BinaryInst* bin = new BinaryInst(binOp, left, right, new_reg_name());
             addInstruction(bin);
             return (Value*)bin;
         }
    }
    
    return nullptr;
}

std::any IRGenerator::visitNumber(SysYParser::NumberContext *ctx) {
    int val = std::stoi(ctx->getText());
    return (Value*)new ConstantInt(val);
}

std::any IRGenerator::visitUnaryOp(SysYParser::UnaryOpContext *ctx) {
    return nullptr;
}