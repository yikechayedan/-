; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
entry:
  %var_0 = alloca [100 x i32], align 4
  %var_1 = alloca i32, align 4
  store i32 0, i32* %var_1, align 4
  %var_2 = alloca i32, align 4
  store i32 0, i32* %var_2, align 4
  br label %w_c0
w_c0:
  %0 = call i32 @getint()
  %1 = icmp ne i32 %0, 0
  br i1 %1, label %w_b0, label %w_n0
w_b0:
  %2 = load i32, i32* %var_1, align 4
  %3 = getelementptr [100 x i32], [100 x i32]* %var_0, i32 0, i32 %2
  %4 = load i32, i32* %3, align 4
  %5 = call i32 @getint()
  store i32 %5, i32* %3, align 4
  %6 = load i32, i32* %var_1, align 4
  %7 = load i32, i32* %var_1, align 4
  %8 = add i32 %7, 1
  store i32 %8, i32* %var_1, align 4
  br label %w_c0
w_n0:
  br label %w_c1
w_c1:
  %9 = load i32, i32* %var_1, align 4
  %10 = icmp ne i32 %9, 0
  br i1 %10, label %w_b1, label %w_n1
w_b1:
  %11 = load i32, i32* %var_1, align 4
  %12 = load i32, i32* %var_1, align 4
  %13 = sub i32 %12, 1
  store i32 %13, i32* %var_1, align 4
  %14 = load i32, i32* %var_2, align 4
  %15 = load i32, i32* %var_2, align 4
  %16 = load i32, i32* %var_1, align 4
  %17 = getelementptr [100 x i32], [100 x i32]* %var_0, i32 0, i32 %16
  %18 = load i32, i32* %17, align 4
  %19 = add i32 %15, %18
  store i32 %19, i32* %var_2, align 4
  br label %w_c1
w_n1:
  %20 = load i32, i32* %var_2, align 4
  %21 = srem i32 %20, 79
  ret i32 %21
}

declare i32 @getint()

