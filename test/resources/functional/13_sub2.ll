; ModuleID = 'module'
source_filename = "module"

@a = global i32 10, align 4

define i32 @main() {
entry:
  %var_0 = alloca i32, align 4
  %0 = load i32, i32* %var_0, align 4
  store i32 2, i32* %var_0, align 4
  %1 = load i32, i32* %var_0, align 4
  %2 = load i32, i32* @a, align 4
  %3 = sub i32 %1, %2
  ret i32 %3
}

