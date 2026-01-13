; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
entry:
  %var_0 = alloca i32, align 4
  %0 = load i32, i32* %var_0, align 4
  store i32 15, i32* %var_0, align 4
  %1 = load i32, i32* %var_0, align 4
  ret i32 %1
}

