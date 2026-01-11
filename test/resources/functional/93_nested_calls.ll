; ModuleID = 'moudle'
source_filename = "moudle"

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
  %i1_14 = alloca i32, align 4
  %0 = call i32 @getint()
  store i32 %0, i32* %i1_14, align 4
  %i2_15 = alloca i32, align 4
  %1 = call i32 @getint()
  store i32 %1, i32* %i2_15, align 4
  %i3_16 = alloca i32, align 4
  %2 = call i32 @getint()
  store i32 %2, i32* %i3_16, align 4
  %i4_17 = alloca i32, align 4
  %3 = call i32 @getint()
  store i32 %3, i32* %i4_17, align 4
  %arr_18 = alloca [10 x i32], align 4
  %i_19 = alloca i32, align 4
  store i32 0, i32* %i_19, align 4
  br label %w_c0
w_c0:
  %4 = load i32, i32* %i_19, align 4
  %5 = icmp slt i32 %4, 10
  br i1 %5, label %w_b0, label %w_n0
w_b0:
  %6 = load i32, i32* %i_19, align 4
  %7 = getelementptr [10 x i32], [10 x i32]* %arr_18, i32 0, i32 %6
  %8 = call i32 @getint()
  store i32 %8, i32* %7, align 4
  %9 = load i32, i32* %i_19, align 4
  %10 = add i32 %9, 1
  store i32 %10, i32* %i_19, align 4
  br label %w_c0
w_n0:
  %a_20 = alloca i32, align 4
  %11 = load i32, i32* %i1_14, align 4
  %12 = call i32 @func7(i32 %11)
  %13 = load i32, i32* %i2_15, align 4
  %14 = call i32 @func5(i32 %13)
  %15 = call i32 @func6(i32 %12, i32 %14)
  %16 = load i32, i32* %i3_16, align 4
  %17 = call i32 @func2(i32 %15, i32 %16)
  %18 = load i32, i32* %i4_17, align 4
  %19 = call i32 @func3(i32 %17, i32 %18)
  %20 = call i32 @func5(i32 %19)
  %21 = getelementptr [10 x i32], [10 x i32]* %arr_18, i32 0, i32 0
  %22 = load i32, i32* %21, align 4
  %23 = getelementptr [10 x i32], [10 x i32]* %arr_18, i32 0, i32 1
  %24 = load i32, i32* %23, align 4
  %25 = call i32 @func5(i32 %24)
  %26 = getelementptr [10 x i32], [10 x i32]* %arr_18, i32 0, i32 2
  %27 = load i32, i32* %26, align 4
  %28 = getelementptr [10 x i32], [10 x i32]* %arr_18, i32 0, i32 3
  %29 = load i32, i32* %28, align 4
  %30 = call i32 @func7(i32 %29)
  %31 = call i32 @func6(i32 %27, i32 %30)
  %32 = getelementptr [10 x i32], [10 x i32]* %arr_18, i32 0, i32 4
  %33 = load i32, i32* %32, align 4
  %34 = getelementptr [10 x i32], [10 x i32]* %arr_18, i32 0, i32 5
  %35 = load i32, i32* %34, align 4
  %36 = call i32 @func7(i32 %35)
  %37 = call i32 @func2(i32 %33, i32 %36)
  %38 = call i32 @func4(i32 %25, i32 %31, i32 %37)
  %39 = getelementptr [10 x i32], [10 x i32]* %arr_18, i32 0, i32 6
  %40 = load i32, i32* %39, align 4
  %41 = call i32 @func3(i32 %38, i32 %40)
  %42 = getelementptr [10 x i32], [10 x i32]* %arr_18, i32 0, i32 7
  %43 = load i32, i32* %42, align 4
  %44 = call i32 @func2(i32 %41, i32 %43)
  %45 = getelementptr [10 x i32], [10 x i32]* %arr_18, i32 0, i32 8
  %46 = load i32, i32* %45, align 4
  %47 = getelementptr [10 x i32], [10 x i32]* %arr_18, i32 0, i32 9
  %48 = load i32, i32* %47, align 4
  %49 = call i32 @func7(i32 %48)
  %50 = call i32 @func3(i32 %46, i32 %49)
  %51 = load i32, i32* %i1_14, align 4
  %52 = call i32 @func1(i32 %44, i32 %50, i32 %51)
  %53 = call i32 @func4(i32 %20, i32 %22, i32 %52)
  %54 = load i32, i32* %i2_15, align 4
  %55 = load i32, i32* %i3_16, align 4
  %56 = call i32 @func7(i32 %55)
  %57 = load i32, i32* %i4_17, align 4
  %58 = call i32 @func3(i32 %56, i32 %57)
  %59 = call i32 @func2(i32 %54, i32 %58)
  %60 = call i32 @func3(i32 %53, i32 %59)
  %61 = getelementptr [10 x i32], [10 x i32]* %arr_18, i32 0, i32 0
  %62 = load i32, i32* %61, align 4
  %63 = getelementptr [10 x i32], [10 x i32]* %arr_18, i32 0, i32 1
  %64 = load i32, i32* %63, align 4
  %65 = call i32 @func1(i32 %60, i32 %62, i32 %64)
  %66 = getelementptr [10 x i32], [10 x i32]* %arr_18, i32 0, i32 2
  %67 = load i32, i32* %66, align 4
  %68 = call i32 @func2(i32 %65, i32 %67)
  %69 = getelementptr [10 x i32], [10 x i32]* %arr_18, i32 0, i32 3
  %70 = load i32, i32* %69, align 4
  %71 = getelementptr [10 x i32], [10 x i32]* %arr_18, i32 0, i32 4
  %72 = load i32, i32* %71, align 4
  %73 = getelementptr [10 x i32], [10 x i32]* %arr_18, i32 0, i32 5
  %74 = load i32, i32* %73, align 4
  %75 = call i32 @func5(i32 %74)
  %76 = call i32 @func3(i32 %72, i32 %75)
  %77 = getelementptr [10 x i32], [10 x i32]* %arr_18, i32 0, i32 6
  %78 = load i32, i32* %77, align 4
  %79 = call i32 @func5(i32 %78)
  %80 = call i32 @func2(i32 %76, i32 %79)
  %81 = getelementptr [10 x i32], [10 x i32]* %arr_18, i32 0, i32 7
  %82 = load i32, i32* %81, align 4
  %83 = getelementptr [10 x i32], [10 x i32]* %arr_18, i32 0, i32 8
  %84 = load i32, i32* %83, align 4
  %85 = call i32 @func7(i32 %84)
  %86 = call i32 @func1(i32 %80, i32 %82, i32 %85)
  %87 = getelementptr [10 x i32], [10 x i32]* %arr_18, i32 0, i32 9
  %88 = load i32, i32* %87, align 4
  %89 = call i32 @func5(i32 %88)
  %90 = call i32 @func2(i32 %86, i32 %89)
  %91 = load i32, i32* %i1_14, align 4
  %92 = call i32 @func3(i32 %90, i32 %91)
  %93 = call i32 @func1(i32 %68, i32 %70, i32 %92)
  store i32 %93, i32* %a_20, align 4
  %94 = load i32, i32* %a_20, align 4
  ret i32 %94
}

declare i32 @getint()

