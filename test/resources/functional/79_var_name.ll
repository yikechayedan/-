; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
entry:
  %var_0 = alloca i32, align 4
  store i32 2, i32* %var_0, align 4
  %const_1 = alloca i32, align 4
  store i32 20, i32* %const_1, align 4
  %var_2 = alloca [20 x i32], align 4
  %0 = getelementptr [20 x i32], [20 x i32]* %var_2, i32 0, i32 0
  store i32 1, i32* %0, align 4
  %1 = getelementptr [20 x i32], [20 x i32]* %var_2, i32 0, i32 1
  store i32 2, i32* %1, align 4
  %2 = getelementptr [20 x i32], [20 x i32]* %var_2, i32 0, i32 2
  store i32 0, i32* %2, align 4
  %3 = getelementptr [20 x i32], [20 x i32]* %var_2, i32 0, i32 3
  store i32 0, i32* %3, align 4
  %4 = getelementptr [20 x i32], [20 x i32]* %var_2, i32 0, i32 4
  store i32 0, i32* %4, align 4
  %5 = getelementptr [20 x i32], [20 x i32]* %var_2, i32 0, i32 5
  store i32 0, i32* %5, align 4
  %6 = getelementptr [20 x i32], [20 x i32]* %var_2, i32 0, i32 6
  store i32 0, i32* %6, align 4
  %7 = getelementptr [20 x i32], [20 x i32]* %var_2, i32 0, i32 7
  store i32 0, i32* %7, align 4
  %8 = getelementptr [20 x i32], [20 x i32]* %var_2, i32 0, i32 8
  store i32 0, i32* %8, align 4
  %9 = getelementptr [20 x i32], [20 x i32]* %var_2, i32 0, i32 9
  store i32 0, i32* %9, align 4
  %10 = getelementptr [20 x i32], [20 x i32]* %var_2, i32 0, i32 10
  store i32 0, i32* %10, align 4
  %11 = getelementptr [20 x i32], [20 x i32]* %var_2, i32 0, i32 11
  store i32 0, i32* %11, align 4
  %12 = getelementptr [20 x i32], [20 x i32]* %var_2, i32 0, i32 12
  store i32 0, i32* %12, align 4
  %13 = getelementptr [20 x i32], [20 x i32]* %var_2, i32 0, i32 13
  store i32 0, i32* %13, align 4
  %14 = getelementptr [20 x i32], [20 x i32]* %var_2, i32 0, i32 14
  store i32 0, i32* %14, align 4
  %15 = getelementptr [20 x i32], [20 x i32]* %var_2, i32 0, i32 15
  store i32 0, i32* %15, align 4
  %16 = getelementptr [20 x i32], [20 x i32]* %var_2, i32 0, i32 16
  store i32 0, i32* %16, align 4
  %17 = getelementptr [20 x i32], [20 x i32]* %var_2, i32 0, i32 17
  store i32 0, i32* %17, align 4
  %18 = getelementptr [20 x i32], [20 x i32]* %var_2, i32 0, i32 18
  store i32 0, i32* %18, align 4
  %19 = getelementptr [20 x i32], [20 x i32]* %var_2, i32 0, i32 19
  store i32 0, i32* %19, align 4
  %var_3 = alloca i32, align 4
  store i32 0, i32* %var_3, align 4
  br label %w_c0
w_c0:
  %20 = load i32, i32* %var_0, align 4
  %21 = load i32, i32* %const_1, align 4
  %22 = icmp slt i32 %20, %21
  br i1 %22, label %w_b0, label %w_n0
w_b0:
  %23 = load i32, i32* %var_0, align 4
  %24 = getelementptr [20 x i32], [20 x i32]* %var_2, i32 0, i32 %23
  %25 = load i32, i32* %24, align 4
  %26 = load i32, i32* %var_0, align 4
  %27 = getelementptr [20 x i32], [20 x i32]* %var_2, i32 0, i32 %26
  %28 = load i32, i32* %27, align 4
  %29 = load i32, i32* %var_0, align 4
  %30 = sub i32 %29, 1
  %31 = getelementptr [20 x i32], [20 x i32]* %var_2, i32 0, i32 %30
  %32 = load i32, i32* %31, align 4
  %33 = add i32 %28, %32
  %34 = load i32, i32* %var_0, align 4
  %35 = sub i32 %34, 2
  %36 = getelementptr [20 x i32], [20 x i32]* %var_2, i32 0, i32 %35
  %37 = load i32, i32* %36, align 4
  %38 = add i32 %33, %37
  store i32 %38, i32* %24, align 4
  %39 = load i32, i32* %var_3, align 4
  %40 = load i32, i32* %var_3, align 4
  %41 = load i32, i32* %var_0, align 4
  %42 = getelementptr [20 x i32], [20 x i32]* %var_2, i32 0, i32 %41
  %43 = load i32, i32* %42, align 4
  %44 = add i32 %40, %43
  store i32 %44, i32* %var_3, align 4
  %45 = load i32, i32* %var_0, align 4
  %46 = getelementptr [20 x i32], [20 x i32]* %var_2, i32 0, i32 %45
  %47 = load i32, i32* %46, align 4
  call void @putint(i32 %47)
  call void @putch(i32 10)
  %48 = load i32, i32* %var_0, align 4
  %49 = load i32, i32* %var_0, align 4
  %50 = add i32 %49, 1
  store i32 %50, i32* %var_0, align 4
  br label %w_c0
w_n0:
  %51 = load i32, i32* %var_3, align 4
  ret i32 %51
}

declare void @putint(i32)

declare void @putch(i32)

