; ModuleID = 'moudle'
source_filename = "moudle"

@N = global i32 -1, align 4
@arr = global [7 x i32] [i32 1, i32 2, i32 33, i32 4, i32 5, i32 6, i32 0], align 4

define i32 @main() {
entry:
  %i_0 = alloca i32, align 4
  store i32 0, i32* %i_0, align 4
  %sum_1 = alloca i32, align 4
  store i32 0, i32* %sum_1, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %i_0, align 4
  %1 = icmp slt i32 %0, 6
  br i1 %1, label %w_b0, label %w_n0
w_b0:
  %2 = load i32, i32* %sum_1, align 4
  %3 = load i32, i32* %i_0, align 4
  %4 = getelementptr [7 x i32], [7 x i32]* @arr, i32 0, i32 %3
  %5 = load i32, i32* %4, align 4
  %6 = add i32 %2, %5
  store i32 %6, i32* %sum_1, align 4
  %7 = load i32, i32* %i_0, align 4
  %8 = add i32 %7, 1
  store i32 %8, i32* %i_0, align 4
  br label %w_c0
w_n0:
  %9 = load i32, i32* %sum_1, align 4
  ret i32 %9
}

