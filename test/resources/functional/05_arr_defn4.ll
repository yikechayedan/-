; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
entry:
  %const_0 = alloca [4 x [2 x i32]], align 4
  %0 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %const_0, i32 0, i32 0, i32 0
  store i32 1, i32* %0, align 4
  %1 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %const_0, i32 0, i32 0, i32 1
  store i32 2, i32* %1, align 4
  %2 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %const_0, i32 0, i32 1, i32 0
  store i32 3, i32* %2, align 4
  %3 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %const_0, i32 0, i32 1, i32 1
  store i32 4, i32* %3, align 4
  %4 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %const_0, i32 0, i32 2, i32 0
  store i32 0, i32* %4, align 4
  %5 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %const_0, i32 0, i32 2, i32 1
  store i32 0, i32* %5, align 4
  %6 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %const_0, i32 0, i32 3, i32 0
  store i32 7, i32* %6, align 4
  %7 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %const_0, i32 0, i32 3, i32 1
  store i32 0, i32* %7, align 4
  %const_1 = alloca i32, align 4
  store i32 3, i32* %const_1, align 4
  %var_2 = alloca [4 x [2 x i32]], align 4
  %8 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_2, i32 0, i32 0, i32 0
  store i32 0, i32* %8, align 4
  %9 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_2, i32 0, i32 0, i32 1
  store i32 0, i32* %9, align 4
  %10 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_2, i32 0, i32 1, i32 0
  store i32 0, i32* %10, align 4
  %11 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_2, i32 0, i32 1, i32 1
  store i32 0, i32* %11, align 4
  %12 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_2, i32 0, i32 2, i32 0
  store i32 0, i32* %12, align 4
  %13 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_2, i32 0, i32 2, i32 1
  store i32 0, i32* %13, align 4
  %14 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_2, i32 0, i32 3, i32 0
  store i32 0, i32* %14, align 4
  %15 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_2, i32 0, i32 3, i32 1
  store i32 0, i32* %15, align 4
  %var_3 = alloca [4 x [2 x i32]], align 4
  %16 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_3, i32 0, i32 0, i32 0
  store i32 1, i32* %16, align 4
  %17 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_3, i32 0, i32 0, i32 1
  store i32 2, i32* %17, align 4
  %18 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_3, i32 0, i32 1, i32 0
  store i32 3, i32* %18, align 4
  %19 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_3, i32 0, i32 1, i32 1
  store i32 4, i32* %19, align 4
  %20 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_3, i32 0, i32 2, i32 0
  store i32 5, i32* %20, align 4
  %21 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_3, i32 0, i32 2, i32 1
  store i32 6, i32* %21, align 4
  %22 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_3, i32 0, i32 3, i32 0
  store i32 7, i32* %22, align 4
  %23 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_3, i32 0, i32 3, i32 1
  store i32 8, i32* %23, align 4
  %var_4 = alloca [4 x [2 x i32]], align 4
  %24 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %const_0, i32 0, i32 3, i32 0
  %25 = load i32, i32* %24, align 4
  %26 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_4, i32 0, i32 0, i32 0
  store i32 1, i32* %26, align 4
  %27 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_4, i32 0, i32 0, i32 1
  store i32 2, i32* %27, align 4
  %28 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_4, i32 0, i32 1, i32 0
  store i32 3, i32* %28, align 4
  %29 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_4, i32 0, i32 1, i32 1
  store i32 0, i32* %29, align 4
  %30 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_4, i32 0, i32 2, i32 0
  store i32 5, i32* %30, align 4
  %31 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_4, i32 0, i32 2, i32 1
  store i32 0, i32* %31, align 4
  %32 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_4, i32 0, i32 3, i32 0
  store i32 %25, i32* %32, align 4
  %33 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_4, i32 0, i32 3, i32 1
  store i32 8, i32* %33, align 4
  %var_5 = alloca [4 x [2 x [1 x i32]]], align 4
  %34 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_4, i32 0, i32 2, i32 1
  %35 = load i32, i32* %34, align 4
  %36 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_3, i32 0, i32 2, i32 1
  %37 = load i32, i32* %36, align 4
  %38 = getelementptr [4 x [2 x [1 x i32]]], [4 x [2 x [1 x i32]]]* %var_5, i32 0, i32 0, i32 0, i32 0
  store i32 %35, i32* %38, align 4
  %39 = getelementptr [4 x [2 x [1 x i32]]], [4 x [2 x [1 x i32]]]* %var_5, i32 0, i32 0, i32 1, i32 0
  store i32 %37, i32* %39, align 4
  %40 = getelementptr [4 x [2 x [1 x i32]]], [4 x [2 x [1 x i32]]]* %var_5, i32 0, i32 1, i32 0, i32 0
  store i32 3, i32* %40, align 4
  %41 = getelementptr [4 x [2 x [1 x i32]]], [4 x [2 x [1 x i32]]]* %var_5, i32 0, i32 1, i32 1, i32 0
  store i32 4, i32* %41, align 4
  %42 = getelementptr [4 x [2 x [1 x i32]]], [4 x [2 x [1 x i32]]]* %var_5, i32 0, i32 2, i32 0, i32 0
  store i32 5, i32* %42, align 4
  %43 = getelementptr [4 x [2 x [1 x i32]]], [4 x [2 x [1 x i32]]]* %var_5, i32 0, i32 2, i32 1, i32 0
  store i32 6, i32* %43, align 4
  %44 = getelementptr [4 x [2 x [1 x i32]]], [4 x [2 x [1 x i32]]]* %var_5, i32 0, i32 3, i32 0, i32 0
  store i32 7, i32* %44, align 4
  %45 = getelementptr [4 x [2 x [1 x i32]]], [4 x [2 x [1 x i32]]]* %var_5, i32 0, i32 3, i32 1, i32 0
  store i32 8, i32* %45, align 4
  %46 = getelementptr [4 x [2 x [1 x i32]]], [4 x [2 x [1 x i32]]]* %var_5, i32 0, i32 3, i32 1, i32 0
  %47 = load i32, i32* %46, align 4
  %48 = getelementptr [4 x [2 x [1 x i32]]], [4 x [2 x [1 x i32]]]* %var_5, i32 0, i32 0, i32 0, i32 0
  %49 = load i32, i32* %48, align 4
  %50 = add i32 %47, %49
  %51 = getelementptr [4 x [2 x [1 x i32]]], [4 x [2 x [1 x i32]]]* %var_5, i32 0, i32 0, i32 1, i32 0
  %52 = load i32, i32* %51, align 4
  %53 = add i32 %50, %52
  %54 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_4, i32 0, i32 3, i32 0
  %55 = load i32, i32* %54, align 4
  %56 = add i32 %53, %55
  ret i32 %56
}

