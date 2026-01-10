#pragma once

#include <iostream>
#include <string>
#include <vector>
#include <map>
#include <memory>
#include <sstream>

// --- I. Type System ---
class Type {
public:
    enum ID {
        VoidTyID,
        IntegerTyID,
        PointerTyID
    };

    ID typeID;
    Type* containedType; // For PointerType

    // 静态工厂方法 (Singleton Pattern)
    static Type* getIntegerTy() { 
        static Type IntegerType = {IntegerTyID, nullptr};
        return &IntegerType; 
    }
    static Type* getVoidTy() { 
        static Type VoidType = {VoidTyID, nullptr};
        return &VoidType; 
    }
    static Type* getPointerTy(Type* contained) {
        // 简单实现：每次都返回一个新的 PointerType 实例（非单例）
        // 实际项目中应使用更严格的类型缓存
        return new Type{PointerTyID, contained};
    }
    
    // 打印 IR 格式的类型
    std::string toIRString() const;
    
    // 判断是否是指针类型
    bool isPointerTy() const { return typeID == PointerTyID; }
    // 判断是否是整数类型
    bool isIntegerTy() const { return typeID == IntegerTyID; }
};

// --- II. Value System (IR 实体) ---
class Value {
protected:
    Type* type;
    std::string name;
public:
    Value(Type* t, const std::string& n) : type(t), name(n) {}
    virtual ~Value() = default;

    Type* getType() const { return type; }
    const std::string& getName() const { return name; }
    
    // 打印 IR 格式的 Value (用于指令操作数)
    virtual std::string toIRString() const {
        return type->toIRString() + " " + name;
    }
    
    // 虚函数：打印 IR 语句 (如果 Value 自身是一条指令)
    virtual void print(std::ostream& os) const = 0;
};

// --- III. Constant (字面量) ---
class ConstantInt : public Value {
private:
    int value;
public:
    ConstantInt(int val) : Value(Type::getIntegerTy(), std::to_string(val)), value(val) {}
    
    // 常量作为操作数时不需要 % 符号
    std::string toIRString() const override {
        return type->toIRString() + " " + std::to_string(value);
    }
    void print(std::ostream& os) const override { /* 常量不作为指令打印 */ }
    int getValue() const { return value; }
};

// --- IV. BasicBlock & Instruction ---
class Instruction : public Value {
protected:
    std::string opCode;
public:
    // 指令的 IR 形式： %name = opcode ...
    Instruction(Type* t, const std::string& op, const std::string& n) 
        : Value(t, "%" + n), opCode(op) {}

    virtual void print(std::ostream& os) const = 0;
};

class BasicBlock {
private:
    std::string name;
    std::vector<std::unique_ptr<Instruction>> instructions;
public:
    BasicBlock(const std::string& n) : name(n) {}

    void addInstruction(Instruction* inst) {
        instructions.emplace_back(inst);
    }
    const std::string& getName() const { return name; }
    const int getInstructions() const { return instructions.size();}

    void print(std::ostream& os) const;
    bool isTerminated() const; // 检查基本块是否以 ret/br 结束
};

// --- V. Function & Module ---
class Function : public Value {
private:
    std::vector<std::unique_ptr<BasicBlock>> basicBlocks;
    BasicBlock* entryBlock;
public:
    Function(Type* retType, const std::string& name);

    BasicBlock* getEntryBlock() const { return entryBlock; }
    void addBasicBlock(BasicBlock* bb) { basicBlocks.emplace_back(bb); }

    void print(std::ostream& os) const override;
};

class Module {
private:
    std::vector<std::unique_ptr<Function>> functions;
    std::vector<std::unique_ptr<Value>> globalDeclarations; // 用于外部函数声明
public:
    Module(const std::string& name);

    void addFunction(Function* f) { functions.emplace_back(f); }
    void addGlobalDeclaration(Value* decl) { globalDeclarations.emplace_back(decl); }

    void print(std::ostream& os) const;
};

// --- VI. Specific Instructions (部分实现) ---

class AllocaInst : public Instruction {
private:
    Type* allocatedType;
public:
    AllocaInst(Type* allocatedT, const std::string& n);
    void print(std::ostream& os) const override;
};

class StoreInst : public Instruction {
private:
    Value* val;
    Value* ptr;
public:
    StoreInst(Value* v, Value* p);
    void print(std::ostream& os) const override;
};

class LoadInst : public Instruction {
private:
    Value* ptr;
public:
    LoadInst(Value* t, Value* p, const std::string& n);
    void print(std::ostream& os) const override;
};

class RetInst : public Instruction {
private:
    Value* value;
public:
    RetInst(Value* v); // ret i32 %value
    RetInst();         // ret void
    void print(std::ostream& os) const override;
};

class BinaryInst : public Instruction {
private:
    Value* op1;
    Value* op2;
    std::string opName;
public:
    BinaryInst(const std::string& op, Value* v1, Value* v2, const std::string& n);
    void print(std::ostream& os) const override;
};