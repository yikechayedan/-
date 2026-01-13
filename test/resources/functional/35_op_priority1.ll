; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
entry:
  %var_0 = alloca i32, align 4
  %var_1 = alloca i32, align 4
  %var_2 = alloca i32, align 4
  %var_3 = alloca i32, align 4
  %0 = load i32, i32* %var_0, align 4
  store i32 10, i32* %var_0, align 4
  %1 = load i32, i32* %var_1, align 4
  store i32 4, i32* %var_1, align 4
  %2 = load i32, i32* %var_2, align 4
  store i32 2, i32* %var_2, align 4
  %3 = load i32, i32* %var_3, align 4
  store i32 2, i32* %var_3, align 4
  %4 = load i32, i32* %var_2, align 4
  %5 = load i32, i32* %var_0, align 4
  %6 = load i32, i32* %var_1, align 4
  %7 = mul i32 %5, %6
  %8 = add i32 %4, %7
  %9 = load i32, i32* %var_3, align 4
  %10 = sub i32 %8, %9
  ret i32 %10
}

