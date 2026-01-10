#include "IR.h"
#include <sstream>

// --------------------- Global ---------------------
static int name_count = 0;
std::string new_reg_name() {
    return std::to_string(name_count++);
}

// --------------------- Type ---------------------
std::string Type::toIRString() const {
    if (typeID == IntegerTyID) return "i32";
    if (typeID == VoidTyID) return "void";
    if (typeID == PointerTyID) return containedType->toIRString() + "*";
    return "unknown";
}

// --------------------- Module ---------------------
Module::Module(const std::string& name) {
    // LLVM IR Module Header
    std::cout << "; ModuleID = '" << name << "'" << std::endl;
    std::cout << "source_filename = \"" << name << "\"" << std::endl;
}

void Module::print(std::ostream& os) const {
    os << "; ModuleID = 'moudle'" << std::endl;
    os << "source_filename = \"moudle\"" << std::endl;
    os << std::endl;

    // 打印外部声明 (如库函数)
    for (const auto& decl : globalDeclarations) {
        os << "declare " << decl->toIRString() << std::endl;
    }
    if (!globalDeclarations.empty()) os << std::endl;

    // 打印函数
    for (const auto& func : functions) {
        func->print(os);
        os << std::endl;
    }
}

// --------------------- Function ---------------------
Function::Function(Type* retType, const std::string& name) 
    : Value(retType, "@" + name) {
    // 创建入口基本块
    entryBlock = new BasicBlock("entry");
    basicBlocks.emplace_back(entryBlock);
}

void Function::print(std::ostream& os) const {
    os << "define " << type->toIRString() << " " << name << "() {" << std::endl;
    for (const auto& bb : basicBlocks) {
        bb->print(os);
    }
    os << "}" << std::endl;
}

// --------------------- BasicBlock ---------------------
void BasicBlock::print(std::ostream& os) const {
    os << name << ":" << std::endl;
    for (const auto& inst : instructions) {
        os << "  "; // 缩进
        inst->print(os);
        os << std::endl;
    }
}

bool BasicBlock::isTerminated() const {
    if (instructions.empty()) return false;
    // 检查最后一条指令是否是 RetInst 或 BrInst
    return instructions.back()->getName().rfind("ret", 0) == 0 ||
           instructions.back()->getName().rfind("br", 0) == 0;
}

// --------------------- Instructions ---------------------
// Alloca
AllocaInst::AllocaInst(Type* allocatedT, const std::string& n)
    : Instruction(Type::getPointerTy(allocatedT), "alloca", n), allocatedType(allocatedT) {}
void AllocaInst::print(std::ostream& os) const {
    // 示例中 align 4
    os << name << " = alloca " << allocatedType->toIRString() << ", align 4";
}

// Store
StoreInst::StoreInst(Value* v, Value* p)
    : Instruction(Type::getVoidTy(), "store", "store") , val(v), ptr(p) {}
void StoreInst::print(std::ostream& os) const {
    // store i32 1, i32* %a, align 4
    os << "store " << val->toIRString() << ", " << ptr->toIRString() << ", align 4";
}

// Load
LoadInst::LoadInst(Value* t, Value* p, const std::string& n)
    : Instruction(t->getType()->containedType, "load", n), ptr(p) {}
void LoadInst::print(std::ostream& os) const {
    // %a1 = load i32, i32* %a, align 4
    Type* loadedType = type; // Instruction 的 type 已经是加载后的类型 (i32)
    os << name << " = load " << loadedType->toIRString() << ", " << ptr->toIRString() << ", align 4";
}

// Return (ret i32 %a1 或 ret void)
RetInst::RetInst(Value* v)
    : Instruction(Type::getVoidTy(), "ret", "ret"), value(v) {}
RetInst::RetInst()
    : Instruction(Type::getVoidTy(), "ret", "ret"), value(nullptr) {}
void RetInst::print(std::ostream& os) const {
    if (value) {
        os << "ret " << value->toIRString();
    } else {
        os << "ret void";
    }
}

// Binary Operation (add, sub, mul, sdiv, srem)
BinaryInst::BinaryInst(const std::string& op, Value* v1, Value* v2, const std::string& n)
    : Instruction(v1->getType(), "binary", n), op1(v1), op2(v2), opName(op) {}
void BinaryInst::print(std::ostream& os) const {
    // %add = add i32 %0, 1
    os << name << " = " << opName << " " << op1->getType()->toIRString() 
       << " " << op1->getName() << ", " << op2->getName();
}