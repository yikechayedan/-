; ModuleID = 'module'
source_filename = "module"

define i32 @func1(i32 %arg0, i32 %arg1, i32 %arg2) {
entry:
  %x_0 = alloca i32, align 4
  store i32 %arg0, i32* %x_0, align 4
  %y_1 = alloca i32, align 4
  store i32 %arg1, i32* %y_1, align 4
  %z_2 = alloca i32, align 4
  store i32 %arg2, i32* %z_2, align 4
  %0 = load i32, i32* %z_2, align 4
  %1 = icmp eq i32 %0, 0
  br i1 %1, label %if_t0, label %if_f0
if_t0:
  %2 = load i32, i32* %x_0, align 4
  %3 = load i32, i32* %y_1, align 4
  %4 = mul i32 %2, %3
  ret i32 %4
if_f0:
  %5 = load i32, i32* %x_0, align 4
  %6 = load i32, i32* %y_1, align 4
  %7 = load i32, i32* %z_2, align 4
  %8 = sub i32 %6, %7
  %9 = call i32 @func1(i32 %5, i32 %8, i32 0)
  ret i32 %9
if_n0:
  ret i32 0
}

define i32 @func2(i32 %arg0, i32 %arg1) {
entry:
  %x_3 = alloca i32, align 4
  store i32 %arg0, i32* %x_3, align 4
  %y_4 = alloca i32, align 4
  store i32 %arg1, i32* %y_4, align 4
  %0 = load i32, i32* %y_4, align 4
  %1 = icmp ne i32 %0, 0
  br i1 %1, label %if_t0, label %if_f0
if_t0:
  %2 = load i32, i32* %x_3, align 4
  %3 = load i32, i32* %y_4, align 4
  %4 = srem i32 %2, %3
  %5 = call i32 @func2(i32 %4, i32 0)
  ret i32 %5
if_f0:
  %6 = load i32, i32* %x_3, align 4
  ret i32 %6
if_n0:
  ret i32 0
}

define i32 @func3(i32 %arg0, i32 %arg1) {
entry:
  %x_5 = alloca i32, align 4
  store i32 %arg0, i32* %x_5, align 4
  %y_6 = alloca i32, align 4
  store i32 %arg1, i32* %y_6, align 4
  %0 = load i32, i32* %y_6, align 4
  %1 = icmp eq i32 %0, 0
  br i1 %1, label %if_t0, label %if_f0
if_t0:
  %2 = load i32, i32* %x_5, align 4
  %3 = add i32 %2, 1
  ret i32 %3
if_f0:
  %4 = load i32, i32* %x_5, align 4
  %5 = load i32, i32* %y_6, align 4
  %6 = add i32 %4, %5
  %7 = call i32 @func3(i32 %6, i32 0)
  ret i32 %7
if_n0:
  ret i32 0
}

define i32 @func4(i32 %arg0, i32 %arg1, i32 %arg2) {
entry:
  %x_7 = alloca i32, align 4
  store i32 %arg0, i32* %x_7, align 4
  %y_8 = alloca i32, align 4
  store i32 %arg1, i32* %y_8, align 4
  %z_9 = alloca i32, align 4
  store i32 %arg2, i32* %z_9, align 4
  %0 = load i32, i32* %x_7, align 4
  %1 = icmp ne i32 %0, 0
  br i1 %1, label %if_t0, label %if_f0
if_t0:
  %2 = load i32, i32* %y_8, align 4
  ret i32 %2
if_f0:
  %3 = load i32, i32* %z_9, align 4
  ret i32 %3
if_n0:
  ret i32 0
}

define i32 @func5(i32 %arg0) {
entry:
  %x_10 = alloca i32, align 4
  store i32 %arg0, i32* %x_10, align 4
  %0 = load i32, i32* %x_10, align 4
  %1 = sub i32 0, %0
  ret i32 %1
}

define i32 @func6(i32 %arg0, i32 %arg1) {
entry:
  %x_11 = alloca i32, align 4
  store i32 %arg0, i32* %x_11, align 4
  %y_12 = alloca i32, align 4
  store i32 %arg1, i32* %y_12, align 4
  %0 = load i32, i32* %x_11, align 4
  %1 = icmp ne i32 %0, 0
  br i1 %1, label %and_next_1, label %if_f0
and_next_1:
  %2 = load i32, i32* %y_12, align 4
  %3 = icmp ne i32 %2, 0
  br i1 %3, label %if_t0, label %if_f0
if_t0:
  ret i32 1
if_f0:
  ret i32 0
if_n0:
  ret i32 0
}

define i32 @func7(i32 %arg0) {
entry:
  %x_13 = alloca i32, align 4
  store i32 %arg0, i32* %x_13, align 4
  %0 = load i32, i32* %x_13, align 4
  %1 = icmp eq i32 %0, 0
  %2 = zext i1 %1 to i32
  %3 = icmp ne i32 %2, 0
  br i1 %3, label %if_t0, label %if_f0
if_t0:
  ret i32 1
if_f0:
  ret i32 0
if_n0:
  ret i32 0
}

define i32 @main() {
entry:
  %var_14 = alloca i32, align 4
  %0 = call i32 @getint()
  store i32 %0, i32* %var_14, align 4
  %var_15 = alloca i32, align 4
  %1 = call i32 @getint()
  store i32 %1, i32* %var_15, align 4
  %var_16 = alloca i32, align 4
  %2 = call i32 @getint()
  store i32 %2, i32* %var_16, align 4
  %var_17 = alloca i32, align 4
  %3 = call i32 @getint()
  store i32 %3, i32* %var_17, align 4
  %var_18 = alloca [10 x i32], align 4
  %var_19 = alloca i32, align 4
  store i32 0, i32* %var_19, align 4
  br label %w_c0
w_c0:
  %4 = load i32, i32* %var_19, align 4
  %5 = icmp slt i32 %4, 10
  br i1 %5, label %w_b0, label %w_n0
w_b0:
  %6 = load i32, i32* %var_19, align 4
  %7 = getelementptr [10 x i32], [10 x i32]* %var_18, i32 0, i32 %6
  %8 = load i32, i32* %7, align 4
  %9 = call i32 @getint()
  store i32 %9, i32* %7, align 4
  %10 = load i32, i32* %var_19, align 4
  %11 = load i32, i32* %var_19, align 4
  %12 = add i32 %11, 1
  store i32 %12, i32* %var_19, align 4
  br label %w_c0
w_n0:
  %var_20 = alloca i32, align 4
  %13 = load i32, i32* %var_14, align 4
  %14 = call i32 @func7(i32 %13)
  %15 = load i32, i32* %var_15, align 4
  %16 = call i32 @func5(i32 %15)
  %17 = call i32 @func6(i32 %14, i32 %16)
  %18 = load i32, i32* %var_16, align 4
  %19 = call i32 @func2(i32 %17, i32 %18)
  %20 = load i32, i32* %var_17, align 4
  %21 = call i32 @func3(i32 %19, i32 %20)
  %22 = call i32 @func5(i32 %21)
  %23 = getelementptr [10 x i32], [10 x i32]* %var_18, i32 0, i32 0
  %24 = load i32, i32* %23, align 4
  %25 = getelementptr [10 x i32], [10 x i32]* %var_18, i32 0, i32 1
  %26 = load i32, i32* %25, align 4
  %27 = call i32 @func5(i32 %26)
  %28 = getelementptr [10 x i32], [10 x i32]* %var_18, i32 0, i32 2
  %29 = load i32, i32* %28, align 4
  %30 = getelementptr [10 x i32], [10 x i32]* %var_18, i32 0, i32 3
  %31 = load i32, i32* %30, align 4
  %32 = call i32 @func7(i32 %31)
  %33 = call i32 @func6(i32 %29, i32 %32)
  %34 = getelementptr [10 x i32], [10 x i32]* %var_18, i32 0, i32 4
  %35 = load i32, i32* %34, align 4
  %36 = getelementptr [10 x i32], [10 x i32]* %var_18, i32 0, i32 5
  %37 = load i32, i32* %36, align 4
  %38 = call i32 @func7(i32 %37)
  %39 = call i32 @func2(i32 %35, i32 %38)
  %40 = call i32 @func4(i32 %27, i32 %33, i32 %39)
  %41 = getelementptr [10 x i32], [10 x i32]* %var_18, i32 0, i32 6
  %42 = load i32, i32* %41, align 4
  %43 = call i32 @func3(i32 %40, i32 %42)
  %44 = getelementptr [10 x i32], [10 x i32]* %var_18, i32 0, i32 7
  %45 = load i32, i32* %44, align 4
  %46 = call i32 @func2(i32 %43, i32 %45)
  %47 = getelementptr [10 x i32], [10 x i32]* %var_18, i32 0, i32 8
  %48 = load i32, i32* %47, align 4
  %49 = getelementptr [10 x i32], [10 x i32]* %var_18, i32 0, i32 9
  %50 = load i32, i32* %49, align 4
  %51 = call i32 @func7(i32 %50)
  %52 = call i32 @func3(i32 %48, i32 %51)
  %53 = load i32, i32* %var_14, align 4
  %54 = call i32 @func1(i32 %46, i32 %52, i32 %53)
  %55 = call i32 @func4(i32 %22, i32 %24, i32 %54)
  %56 = load i32, i32* %var_15, align 4
  %57 = load i32, i32* %var_16, align 4
  %58 = call i32 @func7(i32 %57)
  %59 = load i32, i32* %var_17, align 4
  %60 = call i32 @func3(i32 %58, i32 %59)
  %61 = call i32 @func2(i32 %56, i32 %60)
  %62 = call i32 @func3(i32 %55, i32 %61)
  %63 = getelementptr [10 x i32], [10 x i32]* %var_18, i32 0, i32 0
  %64 = load i32, i32* %63, align 4
  %65 = getelementptr [10 x i32], [10 x i32]* %var_18, i32 0, i32 1
  %66 = load i32, i32* %65, align 4
  %67 = call i32 @func1(i32 %62, i32 %64, i32 %66)
  %68 = getelementptr [10 x i32], [10 x i32]* %var_18, i32 0, i32 2
  %69 = load i32, i32* %68, align 4
  %70 = call i32 @func2(i32 %67, i32 %69)
  %71 = getelementptr [10 x i32], [10 x i32]* %var_18, i32 0, i32 3
  %72 = load i32, i32* %71, align 4
  %73 = getelementptr [10 x i32], [10 x i32]* %var_18, i32 0, i32 4
  %74 = load i32, i32* %73, align 4
  %75 = getelementptr [10 x i32], [10 x i32]* %var_18, i32 0, i32 5
  %76 = load i32, i32* %75, align 4
  %77 = call i32 @func5(i32 %76)
  %78 = call i32 @func3(i32 %74, i32 %77)
  %79 = getelementptr [10 x i32], [10 x i32]* %var_18, i32 0, i32 6
  %80 = load i32, i32* %79, align 4
  %81 = call i32 @func5(i32 %80)
  %82 = call i32 @func2(i32 %78, i32 %81)
  %83 = getelementptr [10 x i32], [10 x i32]* %var_18, i32 0, i32 7
  %84 = load i32, i32* %83, align 4
  %85 = getelementptr [10 x i32], [10 x i32]* %var_18, i32 0, i32 8
  %86 = load i32, i32* %85, align 4
  %87 = call i32 @func7(i32 %86)
  %88 = call i32 @func1(i32 %82, i32 %84, i32 %87)
  %89 = getelementptr [10 x i32], [10 x i32]* %var_18, i32 0, i32 9
  %90 = load i32, i32* %89, align 4
  %91 = call i32 @func5(i32 %90)
  %92 = call i32 @func2(i32 %88, i32 %91)
  %93 = load i32, i32* %var_14, align 4
  %94 = call i32 @func3(i32 %92, i32 %93)
  %95 = call i32 @func1(i32 %70, i32 %72, i32 %94)
  store i32 %95, i32* %var_20, align 4
  %96 = load i32, i32* %var_20, align 4
  ret i32 %96
}

declare i32 @getint()

