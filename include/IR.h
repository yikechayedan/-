#pragma once

#include <iostream>
#include <string>
#include <vector>
#include <map>
#include <memory>
#include <sstream>

std::string new_reg_name();
void reset_name_count();
std::string new_label_name();

// --- I. Type System ---
class Type {
public:
    enum ID {
        VoidTyID,
        IntegerTyID,
        Int1TyID,
        PointerTyID,
        ArrayTyID
    };

    ID typeID;
    Type* containedType; // For PointerType, ArrayType
    int numElements;     // For ArrayType

    // 静态工厂方法 (Singleton Pattern)
    static Type* getIntegerTy() { 
        static Type IntegerType = {IntegerTyID, nullptr, 0};
        return &IntegerType; 
    }
    static Type* getInt1Ty() { 
        static Type Int1Type = {Int1TyID, nullptr, 0};
        return &Int1Type; 
    }
    static Type* getVoidTy() { 
        static Type VoidType = {VoidTyID, nullptr, 0};
        return &VoidType; 
    }
    static Type* getPointerTy(Type* contained) {
        return new Type{PointerTyID, contained, 0};
    }
    static Type* getArrayTy(Type* contained, int num) {
        return new Type{ArrayTyID, contained, num};
    }
    
    // 打印 IR 格式的类型
    std::string toIRString() const;
    
    // 判断是否是指针类型
    bool isPointerTy() const { return typeID == PointerTyID; }
    // 判断是否是整数类型
    bool isIntegerTy() const { return typeID == IntegerTyID; }
    // 判断是否是数组类型
    bool isArrayTy() const { return typeID == ArrayTyID; }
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

class ConstantArray : public Value {
private:
    std::vector<Value*> elements;
public:
    ConstantArray(Type* t, const std::vector<Value*>& elems) 
        : Value(t, ""), elements(elems) {} // name is empty for now

    const std::vector<Value*>& getElements() const { return elements; }

    std::string toIRString() const override;
    void print(std::ostream& os) const override {} 
};

// --- IV. BasicBlock & Instruction ---
class Instruction : public Value {
protected:
    std::string opCode;
public:
    // 指令的 IR 形式： %name = opcode ...
    Instruction(Type* t, const std::string& op, const std::string& n) 
        : Value(t, "%" + n), opCode(op) {}

    std::string getOpCode() const { return opCode; }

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
class Function;

// --- Global Variable ---
class GlobalVariable : public Value {
private:
    Value* initVal;
public:
    GlobalVariable(Type* t, const std::string& n, Value* init)
        : Value(Type::getPointerTy(t), "@" + n), initVal(init) {}
    
    void print(std::ostream& os) const override {
        // @g = global i32 10, align 4
        os << name << " = global " << type->containedType->toIRString() << " ";
        if (initVal) {
             if (ConstantInt* ci = dynamic_cast<ConstantInt*>(initVal)) {
                 os << ci->getValue();
             } else if (ConstantArray* ca = dynamic_cast<ConstantArray*>(initVal)) {
                 os << ca->toIRString();
             } else {
                 // For now fallback to zeroinitializer if not int/array
                 // (e.g. if initVal is nullptr, handled below)
                 os << "zeroinitializer"; 
             }
        } else {
            os << "zeroinitializer";
        }
        os << ", align 4";
    }
};

class Argument : public Value {
public:
    Argument(Type* t, const std::string& n) : Value(t, n) {}
    void print(std::ostream& os) const override {
        // Argument doesn't need to print itself as an instruction
    }
};

class CallInst : public Instruction {
private:
    Function* func;
    std::vector<Value*> args;
public:
    CallInst(Function* f, const std::vector<Value*>& args, const std::string& n);
    void print(std::ostream& os) const override;
};

class Function : public Value {
private:
    std::vector<std::unique_ptr<BasicBlock>> basicBlocks;
    BasicBlock* entryBlock;
    std::vector<Value*> arguments; // Arguments as Values
public:
    Function(Type* retType, const std::string& name, const std::vector<Type*>& paramTypes);

    BasicBlock* getEntryBlock() const { return entryBlock; }
    void addBasicBlock(BasicBlock* bb) { basicBlocks.emplace_back(bb); }
    
    const std::vector<Value*>& getArgs() const { return arguments; }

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

// --- Control Flow Instructions ---

class BranchInst : public Instruction {
private:
    BasicBlock* dest;
public:
    BranchInst(BasicBlock* bb);
    void print(std::ostream& os) const override;
};

class CondBranchInst : public Instruction {
private:
    Value* cond;
    BasicBlock* trueBB;
    BasicBlock* falseBB;
public:
    CondBranchInst(Value* cond, BasicBlock* t, BasicBlock* f);
    void print(std::ostream& os) const override;
};

class ICmpInst : public Instruction {
public:
    enum OpID {
        EQ, NE, GT, GE, LT, LE
    };
private:
    OpID op;
    Value* op1;
    Value* op2;
public:
    ICmpInst(OpID op, Value* v1, Value* v2, const std::string& n);
    void print(std::ostream& os) const override;
    static std::string getOpName(OpID op);
};

class ZExtInst : public Instruction {
private:
    Value* src;
public:
    ZExtInst(Value* v, Type* targetTy, const std::string& n);
    void print(std::ostream& os) const override;
};

class GetElementPtrInst : public Instruction {
private:
    Value* ptr;
    std::vector<Value*> idxs;
public:
    GetElementPtrInst(Value* ptr, std::vector<Value*> idxs, const std::string& n);
    void print(std::ostream& os) const override;
    
    // 获取元素类型 (用于后续 Load/Store)
    Type* getElementType() const; 
};