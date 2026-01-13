; ModuleID = 'module'
source_filename = "module"

@N = global i32 -1, align 4
@arr = global [6 x i32] [i32 1, i32 2, i32 33, i32 4, i32 5, i32 6], align 4

define i32 @main() {
entry:
  %var_0 = alloca i32, align 4
  store i32 0, i32* %var_0, align 4
  %var_1 = alloca i32, align 4
  store i32 0, i32* %var_1, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %var_0, align 4
  %1 = icmp slt i32 %0, 6
  br i1 %1, label %w_b0, label %w_n0
w_b0:
  %2 = load i32, i32* %var_1, align 4
  %3 = load i32, i32* %var_1, align 4
  %4 = load i32, i32* %var_0, align 4
  %5 = getelementptr [6 x i32], [6 x i32]* @arr, i32 0, i32 %4
  %6 = load i32, i32* %5, align 4
  %7 = add i32 %3, %6
  store i32 %7, i32* %var_1, align 4
  %8 = load i32, i32* %var_0, align 4
  %9 = load i32, i32* %var_0, align 4
  %10 = add i32 %9, 1
  store i32 %10, i32* %var_0, align 4
  br label %w_c0
w_n0:
  %11 = load i32, i32* %var_1, align 4
  ret i32 %11
}

