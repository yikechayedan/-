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

std::any IRGenerator::visitConstDecl(SysYParser::ConstDeclContext *ctx) { return nullptr; }
std::any IRGenerator::visitBType(SysYParser::BTypeContext *ctx) { return nullptr; }
std::any IRGenerator::visitConstDef(SysYParser::ConstDefContext *ctx) { return nullptr; }
std::any IRGenerator::visitConstInitVal(SysYParser::ConstInitValContext *ctx) { return nullptr; }
std::any IRGenerator::visitVarDecl(SysYParser::VarDeclContext *ctx) { return nullptr; }
std::any IRGenerator::visitVarDef(SysYParser::VarDefContext *ctx) { return nullptr; }
std::any IRGenerator::visitInitVal(SysYParser::InitValContext *ctx) { return nullptr; }

// ****************************
// 3. 函数
// ****************************
// FuncDef: FuncType IDENT '(' [ FuncFParams ] ')' block
std::any IRGenerator::visitFuncDef(SysYParser::FuncDefContext *ctx) {
    std::string name = ctx->IDENT()->getText();
    Type* retType = std::any_cast<Type*>(visit(ctx->funcType()));
    
    // 1. 创建 Function
    // 约定：所有函数名在 IR 中都以 @ 开头 (Function 构造函数已处理)
    Function* func = new Function(retType, name);
    module->addFunction(func);
    
    // 2. 设置当前上下文
    currentFunction = func;
    currentBB = func->getEntryBlock();
    std::cout<<currentBB->getName()<<std::endl;
    
    // 3. 进入新的作用域 (函数作用域)
    scopeStack.emplace_back();

    // 4. (参数处理 - 简化：目前只处理无参数)
    // if (ctx->FuncFParams()) { visit(ctx->FuncFParams()); }

    // 5. 访问函数体 block
    visit(ctx->block());

    // 6. 检查和添加终结指令 (如果 block 忘记添加 ret)
    if (!currentBB->isTerminated()) {
        if (retType->typeID == Type::VoidTyID) {
            addInstruction(new RetInst()); // ret void
        }
        // TODO: 否则警告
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
        // lVal 应该返回一个 Value* (指向变量的指针)
        Value* ptrValue = std::any_cast<Value*>(visit(ctx->lVal())); 
        
        // exp 应该返回一个 Value* (计算结果，i32)
        Value* valueToStore = std::any_cast<Value*>(visit(ctx->exp()));

        // store i32 valueToStore, i32* ptrValue, align 4
        addInstruction(new StoreInst(valueToStore, ptrValue));


    // 3. Stmt -> 'return' [exp] ';'
    } else if (ctx->RETURN()) {
        if (ctx->exp()) {
            // return exp
            Value* retVal = std::any_cast<Value*>(visit(ctx->exp()));
            addInstruction(new RetInst(retVal));
        } else {
            // return
            addInstruction(new RetInst());
        }
        
    // 4. Stmt -> block
    } else if (ctx->block()) {
        visit(ctx->block());
        
    // 5. Stmt -> Contrl flow (If/While)
    } else if (ctx->IF()) {
        // TODO: 控制流
    }
    
    return nullptr;
}

std::any IRGenerator::visitExp(SysYParser::ExpContext *ctx) {
    // 1. 如果表达式是纯粹的常量表达式，执行常量折叠
    // 假设所有出现在 return 语句中的简单字面量表达式都是常量
    try {
        int val = computeConstValue(ctx);
        // 返回常量折叠后的结果 Value*
        return (Value*)new ConstantInt(val);
    } catch (const std::exception& e) {
        // 如果不是纯常量表达式，则继续生成 IR 指令
        
        // 2. 如果是运行时表达式，生成指令 (TODO: 留待后续实现)
        
        // 由于我们没有实现运行时表达式的指令生成，这里简化处理。
        // 如果不是纯常量，暂时返回 nullptr (这会导致运行时错误)。
        
        // 为了避免崩溃，我们必须实现运行时求值逻辑，但目前先确保常量折叠工作。
    }

    // 访问子节点（备用，如果上面的常量折叠失败）
    if (ctx->children.size() == 1) {
        return visit(ctx->children[0]);
    }
    
    // 对于复杂的 ExpContext，如果没有常量折叠，这里需要实现运行时 IR 生成
    
    return nullptr;

}
std::any IRGenerator::visitLVal(SysYParser::LValContext *ctx)  { return nullptr; }
std::any IRGenerator::visitCond(SysYParser::CondContext *ctx)  { return nullptr; }
std::any IRGenerator::visitNumber(SysYParser::NumberContext *ctx) {
    int val = std::stoi(ctx->getText());
    // 返回一个 ConstantInt*
    return (Value*)new ConstantInt(val);
}
std::any IRGenerator::visitUnaryOp(SysYParser::UnaryOpContext *ctx)  { return nullptr; }