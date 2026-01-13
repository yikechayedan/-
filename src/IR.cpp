#include "IR.h"
#include <sstream>

// --------------------- Global ---------------------
int name_count = 0;
int label_count = 0;
int var_count = 0;
int global_unique_id = 0; // Never reset

std::string new_reg_name() {
    return std::to_string(name_count++);
}
void reset_name_count() {
    name_count = 0;
    label_count = 0;
    var_count = 0;
}
std::string new_label_name() {
    return std::to_string(label_count++);
}
std::string new_var_suffix() {
    return std::to_string(global_unique_id++);
}

// --------------------- Type ---------------------
std::string Type::toIRString() const {
    if (typeID == IntegerTyID) return "i32";
    if (typeID == Int1TyID) return "i1";
    if (typeID == VoidTyID) return "void";
    if (typeID == PointerTyID) return containedType->toIRString() + "*";
    if (typeID == ArrayTyID) return "[" + std::to_string(numElements) + " x " + containedType->toIRString() + "]";
    return "unknown";
}

// --------------------- ConstantArray ---------------------
std::string ConstantArray::toIRString() const {
    // [2 x i32] [i32 1, i32 2]
    std::string s = type->toIRString() + " ";
    s += "[";
    for (size_t i = 0; i < elements.size(); ++i) {
        if (i > 0) s += ", ";
        s += elements[i]->toIRString();
    }
    s += "]";
    return s;
}

// --------------------- GetElementPtrInst ---------------------
GetElementPtrInst::GetElementPtrInst(Value* ptr, std::vector<Value*> idxs, const std::string& n)
    : Instruction(Type::getPointerTy(Type::getIntegerTy()), "getelementptr", n), ptr(ptr), idxs(idxs) {
    // 简化类型推导
    Type* baseType = ptr->getType()->containedType;
    if (baseType->isArrayTy()) {
        Type* ret = baseType;
        for (size_t k = 0; k < idxs.size(); ++k) {
             if (k == 0) continue; 
             if (ret->isArrayTy()) ret = ret->containedType;
        }
        type = Type::getPointerTy(ret);
    } else {
        type = ptr->getType();
    }
}

void GetElementPtrInst::print(std::ostream& os) const {
    os << name << " = getelementptr " << ptr->getType()->containedType->toIRString() 
       << ", " << ptr->getType()->toIRString() << " " << ptr->getName();
    
    for (auto idx : idxs) {
        os << ", " << idx->getType()->toIRString() << " " << idx->getName();
    }
}

// --------------------- Module ---------------------
Module::Module(const std::string& name) {
    // LLVM IR Module Header
    // We don't print immediately in constructor usually, but here it seems we don't store the stream.
    // The print method does the printing.
}

void Module::print(std::ostream& os) const {
    os << "; ModuleID = 'module'" << std::endl;
    os << "source_filename = \"module\"" << std::endl;
    os << std::endl;

    // 打印外部声明 (如库函数) & 全局变量
    for (const auto& decl : globalDeclarations) {
        decl->print(os);
        os << std::endl;
    }
    if (!globalDeclarations.empty()) os << std::endl;

    // 打印函数
    for (const auto& func : functions) {
        func->print(os);
        os << std::endl;
    }
}

// --------------------- Function ---------------------
Function::Function(Type* retType, const std::string& name, const std::vector<Type*>& paramTypes) 
    : Value(retType, "@" + name), entryBlock(nullptr) {
    
    // Create Arguments
    for (size_t i = 0; i < paramTypes.size(); ++i) {
        arguments.push_back(new Argument(paramTypes[i], "%arg" + std::to_string(i)));
    }
}

void Function::print(std::ostream& os) const {
    if (basicBlocks.empty()) {
        // Declaration
        os << "declare " << type->toIRString() << " " << name << "(";
        for (size_t i = 0; i < arguments.size(); ++i) {
            if (i > 0) os << ", ";
            os << arguments[i]->getType()->toIRString();
            // Declarations usually don't need arg names, but it's allowed.
        }
        os << ")";
    } else {
        // Definition
        os << "define " << type->toIRString() << " " << name << "(";
        for (size_t i = 0; i < arguments.size(); ++i) {
            if (i > 0) os << ", ";
            os << arguments[i]->getType()->toIRString() << " " << arguments[i]->getName();
        }
        os << ") {" << std::endl;
        for (const auto& bb : basicBlocks) {
            bb->print(os);
        }
        os << "}";
    }
    os << std::endl;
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
    std::string op = instructions.back()->getOpCode();
    return op == "ret" || op == "br";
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

// Branch
BranchInst::BranchInst(BasicBlock* bb)
    : Instruction(Type::getVoidTy(), "br", "br"), dest(bb) {}
void BranchInst::print(std::ostream& os) const {
    // br label %dest
    os << "br label %" << dest->getName();
}

// CondBranch
CondBranchInst::CondBranchInst(Value* cond, BasicBlock* t, BasicBlock* f)
    : Instruction(Type::getVoidTy(), "br", "br"), cond(cond), trueBB(t), falseBB(f) {}
void CondBranchInst::print(std::ostream& os) const {
    // br i1 %cond, label %true, label %false
    os << "br i1 " << cond->getName() << ", label %" << trueBB->getName() 
       << ", label %" << falseBB->getName();
}

// ICmp
ICmpInst::ICmpInst(OpID op, Value* v1, Value* v2, const std::string& n)
    : Instruction(Type::getInt1Ty(), "icmp", n), op(op), op1(v1), op2(v2) {}
    
std::string ICmpInst::getOpName(OpID op) {
    switch (op) {
        case EQ: return "eq";
        case NE: return "ne";
        case GT: return "sgt"; // signed greater than
        case GE: return "sge";
        case LT: return "slt";
        case LE: return "sle";
        default: return "unknown";
    }
}

void ICmpInst::print(std::ostream& os) const {
    // %cmp = icmp eq i32 %0, %1
    os << name << " = icmp " << getOpName(op) << " " << op1->getType()->toIRString() 
       << " " << op1->getName() << ", " << op2->getName();
}

// ZExt
ZExtInst::ZExtInst(Value* v, Type* targetTy, const std::string& n)
    : Instruction(targetTy, "zext", n), src(v) {}

void ZExtInst::print(std::ostream& os) const {
    // %1 = zext i1 %0 to i32
    os << name << " = zext " << src->getType()->toIRString() << " " << src->getName() 
       << " to " << type->toIRString();
}

// PtrToInt
PtrToIntInst::PtrToIntInst(Value* v, Type* targetTy, const std::string& n)
    : Instruction(targetTy, "ptrtoint", n), src(v) {}

void PtrToIntInst::print(std::ostream& os) const {
    // %1 = ptrtoint i32* %0 to i32
    os << name << " = ptrtoint " << src->getType()->toIRString() << " " << src->getName() 
       << " to " << type->toIRString();
}

// Call
CallInst::CallInst(Function* f, const std::vector<Value*>& args, const std::string& n)
    : Instruction(f->getType(), "call", n), func(f), args(args) {}

void CallInst::print(std::ostream& os) const {
    if (type->typeID != Type::VoidTyID) {
        os << name << " = ";
    }
    os << "call " << func->getType()->toIRString() << " " << func->getName() << "(";
    for (size_t i = 0; i < args.size(); ++i) {
        if (i > 0) os << ", ";
        os << args[i]->getType()->toIRString() << " " << args[i]->getName();
    }
    os << ")";
}