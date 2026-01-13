; ModuleID = 'module'
source_filename = "module"

@a = global i32 3, align 4
@b = global i32 5, align 4

define i32 @main() {
entry:
  %var_0 = alloca i32, align 4
  store i32 5, i32* %var_0, align 4
  %0 = load i32, i32* %var_0, align 4
  %1 = load i32, i32* @b, align 4
  %2 = add i32 %0, %1
  ret i32 %2
}

