; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
entry:
  %var_0 = alloca i32, align 4
  store i32 10, i32* %var_0, align 4
  %0 = load i32, i32* %var_0, align 4
  %1 = mul i32 %0, 2
  %2 = add i32 %1, 1
  ret i32 %2
}

