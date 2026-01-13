; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
entry:
  %var_0 = alloca [4 x [2 x i32]], align 4
  %0 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_0, i32 0, i32 0, i32 0
  store i32 0, i32* %0, align 4
  %1 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_0, i32 0, i32 0, i32 1
  store i32 0, i32* %1, align 4
  %2 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_0, i32 0, i32 1, i32 0
  store i32 0, i32* %2, align 4
  %3 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_0, i32 0, i32 1, i32 1
  store i32 0, i32* %3, align 4
  %4 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_0, i32 0, i32 2, i32 0
  store i32 0, i32* %4, align 4
  %5 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_0, i32 0, i32 2, i32 1
  store i32 0, i32* %5, align 4
  %6 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_0, i32 0, i32 3, i32 0
  store i32 0, i32* %6, align 4
  %7 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_0, i32 0, i32 3, i32 1
  store i32 0, i32* %7, align 4
  %var_1 = alloca [4 x [2 x i32]], align 4
  %8 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_1, i32 0, i32 0, i32 0
  store i32 1, i32* %8, align 4
  %9 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_1, i32 0, i32 0, i32 1
  store i32 2, i32* %9, align 4
  %10 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_1, i32 0, i32 1, i32 0
  store i32 3, i32* %10, align 4
  %11 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_1, i32 0, i32 1, i32 1
  store i32 4, i32* %11, align 4
  %12 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_1, i32 0, i32 2, i32 0
  store i32 5, i32* %12, align 4
  %13 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_1, i32 0, i32 2, i32 1
  store i32 6, i32* %13, align 4
  %14 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_1, i32 0, i32 3, i32 0
  store i32 7, i32* %14, align 4
  %15 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_1, i32 0, i32 3, i32 1
  store i32 8, i32* %15, align 4
  %var_2 = alloca [4 x [2 x i32]], align 4
  %16 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_2, i32 0, i32 0, i32 0
  store i32 1, i32* %16, align 4
  %17 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_2, i32 0, i32 0, i32 1
  store i32 2, i32* %17, align 4
  %18 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_2, i32 0, i32 1, i32 0
  store i32 3, i32* %18, align 4
  %19 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_2, i32 0, i32 1, i32 1
  store i32 4, i32* %19, align 4
  %20 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_2, i32 0, i32 2, i32 0
  store i32 5, i32* %20, align 4
  %21 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_2, i32 0, i32 2, i32 1
  store i32 6, i32* %21, align 4
  %22 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_2, i32 0, i32 3, i32 0
  store i32 7, i32* %22, align 4
  %23 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_2, i32 0, i32 3, i32 1
  store i32 8, i32* %23, align 4
  %var_3 = alloca [4 x [2 x i32]], align 4
  %24 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_3, i32 0, i32 0, i32 0
  store i32 1, i32* %24, align 4
  %25 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_3, i32 0, i32 0, i32 1
  store i32 2, i32* %25, align 4
  %26 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_3, i32 0, i32 1, i32 0
  store i32 3, i32* %26, align 4
  %27 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_3, i32 0, i32 1, i32 1
  store i32 0, i32* %27, align 4
  %28 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_3, i32 0, i32 2, i32 0
  store i32 5, i32* %28, align 4
  %29 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_3, i32 0, i32 2, i32 1
  store i32 0, i32* %29, align 4
  %30 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_3, i32 0, i32 3, i32 0
  store i32 7, i32* %30, align 4
  %31 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_3, i32 0, i32 3, i32 1
  store i32 8, i32* %31, align 4
  %var_4 = alloca [4 x [2 x i32]], align 4
  %32 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_3, i32 0, i32 2, i32 1
  %33 = load i32, i32* %32, align 4
  %34 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_2, i32 0, i32 2, i32 1
  %35 = load i32, i32* %34, align 4
  %36 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_4, i32 0, i32 0, i32 0
  store i32 %33, i32* %36, align 4
  %37 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_4, i32 0, i32 0, i32 1
  store i32 %35, i32* %37, align 4
  %38 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_4, i32 0, i32 1, i32 0
  store i32 3, i32* %38, align 4
  %39 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_4, i32 0, i32 1, i32 1
  store i32 4, i32* %39, align 4
  %40 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_4, i32 0, i32 2, i32 0
  store i32 5, i32* %40, align 4
  %41 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_4, i32 0, i32 2, i32 1
  store i32 6, i32* %41, align 4
  %42 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_4, i32 0, i32 3, i32 0
  store i32 7, i32* %42, align 4
  %43 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_4, i32 0, i32 3, i32 1
  store i32 8, i32* %43, align 4
  %44 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_4, i32 0, i32 3, i32 1
  %45 = load i32, i32* %44, align 4
  %46 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_4, i32 0, i32 0, i32 0
  %47 = load i32, i32* %46, align 4
  %48 = add i32 %45, %47
  %49 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_4, i32 0, i32 0, i32 1
  %50 = load i32, i32* %49, align 4
  %51 = add i32 %48, %50
  %52 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %var_0, i32 0, i32 2, i32 0
  %53 = load i32, i32* %52, align 4
  %54 = add i32 %51, %53
  ret i32 %54
}

