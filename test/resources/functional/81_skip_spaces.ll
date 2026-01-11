; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @main() {
entry:
  %arr_0 = alloca [100 x i32], align 4
  %i_1 = alloca i32, align 4
  store i32 0, i32* %i_1, align 4
  %sum_2 = alloca i32, align 4
  store i32 0, i32* %sum_2, align 4
  br label %w_c0
w_c0:
  %0 = call i32 @getint()
  %1 = icmp ne i32 %0, 0
  br i1 %1, label %w_b0, label %w_n0
w_b0:
  %2 = load i32, i32* %i_1, align 4
  %3 = getelementptr [100 x i32], [100 x i32]* %arr_0, i32 0, i32 %2
  %4 = call i32 @getint()
  store i32 %4, i32* %3, align 4
  %5 = load i32, i32* %i_1, align 4
  %6 = add i32 %5, 1
  store i32 %6, i32* %i_1, align 4
  br label %w_c0
w_n0:
  br label %w_c1
w_c1:
  %7 = load i32, i32* %i_1, align 4
  %8 = icmp ne i32 %7, 0
  br i1 %8, label %w_b1, label %w_n1
w_b1:
  %9 = load i32, i32* %i_1, align 4
  %10 = sub i32 %9, 1
  store i32 %10, i32* %i_1, align 4
  %11 = load i32, i32* %sum_2, align 4
  %12 = load i32, i32* %i_1, align 4
  %13 = getelementptr [100 x i32], [100 x i32]* %arr_0, i32 0, i32 %12
  %14 = load i32, i32* %13, align 4
  %15 = add i32 %11, %14
  store i32 %15, i32* %sum_2, align 4
  br label %w_c1
w_n1:
  %16 = load i32, i32* %sum_2, align 4
  %17 = srem i32 %16, 79
  ret i32 %17
}

declare i32 @getint()

