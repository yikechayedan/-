#pragma once

#include "SysYParserBaseVisitor.h"
#include "IR.h"
#include <map>
#include <vector>

// 符号表记录项
struct SymbolEntry {
    Type* type;
    Value* value; // 存储指向变量的指针 Value* (AllocaInst)
    bool isConst;
    int constValue; // For scalar constants
};

class IRGenerator : public SysYParserBaseVisitor {
private:
    std::unique_ptr<Module> module;
    Function* currentFunction = nullptr;
    BasicBlock* currentBB = nullptr;
    
    // 作用域堆栈：每个元素是一个作用域的符号表
    std::vector<std::map<std::string, SymbolEntry>> scopeStack; 
    
    // 循环栈：记录当前所在的循环的 <condBB, nextBB>，用于 break/continue
    std::vector<std::pair<BasicBlock*, BasicBlock*>> loopStack;
    
    // 函数表：记录函数名 -> Function*
    std::map<std::string, Function*> funcMap;

    // 查找符号
    SymbolEntry* lookupSymbol(const std::string& name);

    // 辅助函数：创建和插入指令
    void addInstruction(Instruction* inst);
    int computeConstValue(SysYParser::ExpContext *ctx);
    int computeConstInitVal(SysYParser::ConstInitValContext *ctx);
    
    // 数组初始化辅助
    void flattenInitList(SysYParser::InitValContext* ctx, Type* type, std::vector<Value*>& flatList);
    void flattenInitListToConstants(SysYParser::InitValContext* ctx, Type* type, std::vector<Value*>& flatList);
    void flattenConstInitList(SysYParser::ConstInitValContext* ctx, Type* type, std::vector<Value*>& flatList);
    Value* getZero(Type* ty);

    // 类型转换辅助
    Value* ensureInt32(Value* v);
    Value* ensureInt1(Value* v);
    
    // 逻辑控制流辅助
    void compileCond(SysYParser::CondContext* ctx, BasicBlock* trueBB, BasicBlock* falseBB);
    
    // 数组初始化辅助
    void initializeArrayWithZero(Value* basePtr, int size, Type* elemTy);

public:
    IRGenerator();
    Module* getModule() const { return module.get(); }
    void dump(std::ostream& os) { module->print(os); }
    
    // --- 核心 Visitor 函数重载 (只保留 SysYParser.g4 中明确定义的规则) ---
    
    // 整个编译单元
    std::any visitCompUnit(SysYParser::CompUnitContext *ctx) override; 

    // 声明和定义
    std::any visitDecl(SysYParser::DeclContext *ctx) override;
    std::any visitConstDecl(SysYParser::ConstDeclContext *ctx) override;
    std::any visitBType(SysYParser::BTypeContext *ctx) override;
    std::any visitConstDef(SysYParser::ConstDefContext *ctx) override;
    std::any visitConstInitVal(SysYParser::ConstInitValContext *ctx) override;
    std::any visitVarDecl(SysYParser::VarDeclContext *ctx) override;
    std::any visitVarDef(SysYParser::VarDefContext *ctx) override;
    std::any visitInitVal(SysYParser::InitValContext *ctx) override;

    // 函数
    std::any visitFuncDef(SysYParser::FuncDefContext *ctx) override;
    std::any visitFuncType(SysYParser::FuncTypeContext *ctx) override;
    std::any visitFuncFParams(SysYParser::FuncFParamsContext *ctx) override;
    std::any visitFuncFParam(SysYParser::FuncFParamContext *ctx) override;
    std::any visitFuncRParams(SysYParser::FuncRParamsContext *ctx) override;

    // 语句和块
    std::any visitBlock(SysYParser::BlockContext *ctx) override;
    std::any visitBlockItem(SysYParser::BlockItemContext *ctx) override;
    std::any visitStmt(SysYParser::StmtContext *ctx) override;

    // 表达式 (重点修正：所有表达式逻辑集中到这里)
    std::any visitExp(SysYParser::ExpContext *ctx) override;
    std::any visitLVal(SysYParser::LValContext *ctx) override;
    std::any visitCond(SysYParser::CondContext *ctx) override;
    std::any visitNumber(SysYParser::NumberContext *ctx) override;
    std::any visitUnaryOp(SysYParser::UnaryOpContext *ctx) override;
};