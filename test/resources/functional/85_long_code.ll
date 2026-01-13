; ModuleID = 'module'
source_filename = "module"

@n = global i32 zeroinitializer, align 4

define i32 @bubblesort(i32* %arg0) {
entry:
  %arr_0 = alloca i32*, align 4
  store i32* %arg0, i32** %arr_0, align 4
  %var_1 = alloca i32, align 4
  %var_2 = alloca i32, align 4
  %0 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  br label %w_c0
w_c0:
  %1 = load i32, i32* %var_1, align 4
  %2 = load i32, i32* @n, align 4
  %3 = sub i32 %2, 1
  %4 = icmp slt i32 %1, %3
  br i1 %4, label %w_b0, label %w_n0
w_b0:
  %5 = load i32, i32* %var_2, align 4
  store i32 0, i32* %var_2, align 4
  br label %w_c1
w_c1:
  %6 = load i32, i32* %var_2, align 4
  %7 = load i32, i32* @n, align 4
  %8 = load i32, i32* %var_1, align 4
  %9 = sub i32 %7, %8
  %10 = sub i32 %9, 1
  %11 = icmp slt i32 %6, %10
  br i1 %11, label %w_b1, label %w_n1
w_b1:
  %12 = load i32*, i32** %arr_0, align 4
  %13 = load i32, i32* %var_2, align 4
  %14 = getelementptr i32, i32* %12, i32 %13
  %15 = load i32, i32* %14, align 4
  %16 = load i32*, i32** %arr_0, align 4
  %17 = load i32, i32* %var_2, align 4
  %18 = add i32 %17, 1
  %19 = getelementptr i32, i32* %16, i32 %18
  %20 = load i32, i32* %19, align 4
  %21 = icmp sgt i32 %15, %20
  br i1 %21, label %if_t2, label %if_n2
if_t2:
  %var_3 = alloca i32, align 4
  %22 = load i32, i32* %var_3, align 4
  %23 = load i32*, i32** %arr_0, align 4
  %24 = load i32, i32* %var_2, align 4
  %25 = add i32 %24, 1
  %26 = getelementptr i32, i32* %23, i32 %25
  %27 = load i32, i32* %26, align 4
  store i32 %27, i32* %var_3, align 4
  %28 = load i32*, i32** %arr_0, align 4
  %29 = load i32, i32* %var_2, align 4
  %30 = add i32 %29, 1
  %31 = getelementptr i32, i32* %28, i32 %30
  %32 = load i32, i32* %31, align 4
  %33 = load i32*, i32** %arr_0, align 4
  %34 = load i32, i32* %var_2, align 4
  %35 = getelementptr i32, i32* %33, i32 %34
  %36 = load i32, i32* %35, align 4
  store i32 %36, i32* %31, align 4
  %37 = load i32*, i32** %arr_0, align 4
  %38 = load i32, i32* %var_2, align 4
  %39 = getelementptr i32, i32* %37, i32 %38
  %40 = load i32, i32* %39, align 4
  %41 = load i32, i32* %var_3, align 4
  store i32 %41, i32* %39, align 4
  br label %if_n2
if_n2:
  %42 = load i32, i32* %var_2, align 4
  %43 = load i32, i32* %var_2, align 4
  %44 = add i32 %43, 1
  store i32 %44, i32* %var_2, align 4
  br label %w_c1
w_n1:
  %45 = load i32, i32* %var_1, align 4
  %46 = load i32, i32* %var_1, align 4
  %47 = add i32 %46, 1
  store i32 %47, i32* %var_1, align 4
  br label %w_c0
w_n0:
  ret i32 0
}

define i32 @insertsort(i32* %arg0) {
entry:
  %a_4 = alloca i32*, align 4
  store i32* %arg0, i32** %a_4, align 4
  %var_5 = alloca i32, align 4
  %0 = load i32, i32* %var_5, align 4
  store i32 1, i32* %var_5, align 4
  br label %w_c0
w_c0:
  %1 = load i32, i32* %var_5, align 4
  %2 = load i32, i32* @n, align 4
  %3 = icmp slt i32 %1, %2
  br i1 %3, label %w_b0, label %w_n0
w_b0:
  %var_6 = alloca i32, align 4
  %4 = load i32, i32* %var_6, align 4
  %5 = load i32*, i32** %a_4, align 4
  %6 = load i32, i32* %var_5, align 4
  %7 = getelementptr i32, i32* %5, i32 %6
  %8 = load i32, i32* %7, align 4
  store i32 %8, i32* %var_6, align 4
  %var_7 = alloca i32, align 4
  %9 = load i32, i32* %var_7, align 4
  %10 = load i32, i32* %var_5, align 4
  %11 = sub i32 %10, 1
  store i32 %11, i32* %var_7, align 4
  br label %w_c1
w_c1:
  %12 = load i32, i32* %var_7, align 4
  %13 = sub i32 0, 1
  %14 = icmp sgt i32 %12, %13
  br i1 %14, label %and_next_2, label %w_n1
and_next_2:
  %15 = load i32, i32* %var_6, align 4
  %16 = load i32*, i32** %a_4, align 4
  %17 = load i32, i32* %var_7, align 4
  %18 = getelementptr i32, i32* %16, i32 %17
  %19 = load i32, i32* %18, align 4
  %20 = icmp slt i32 %15, %19
  br i1 %20, label %w_b1, label %w_n1
w_b1:
  %21 = load i32*, i32** %a_4, align 4
  %22 = load i32, i32* %var_7, align 4
  %23 = add i32 %22, 1
  %24 = getelementptr i32, i32* %21, i32 %23
  %25 = load i32, i32* %24, align 4
  %26 = load i32*, i32** %a_4, align 4
  %27 = load i32, i32* %var_7, align 4
  %28 = getelementptr i32, i32* %26, i32 %27
  %29 = load i32, i32* %28, align 4
  store i32 %29, i32* %24, align 4
  %30 = load i32, i32* %var_7, align 4
  %31 = load i32, i32* %var_7, align 4
  %32 = sub i32 %31, 1
  store i32 %32, i32* %var_7, align 4
  br label %w_c1
w_n1:
  %33 = load i32*, i32** %a_4, align 4
  %34 = load i32, i32* %var_7, align 4
  %35 = add i32 %34, 1
  %36 = getelementptr i32, i32* %33, i32 %35
  %37 = load i32, i32* %36, align 4
  %38 = load i32, i32* %var_6, align 4
  store i32 %38, i32* %36, align 4
  %39 = load i32, i32* %var_5, align 4
  %40 = load i32, i32* %var_5, align 4
  %41 = add i32 %40, 1
  store i32 %41, i32* %var_5, align 4
  br label %w_c0
w_n0:
  ret i32 0
}

define i32 @QuickSort(i32* %arg0, i32 %arg1, i32 %arg2) {
entry:
  %arr_8 = alloca i32*, align 4
  store i32* %arg0, i32** %arr_8, align 4
  %low_9 = alloca i32, align 4
  store i32 %arg1, i32* %low_9, align 4
  %high_10 = alloca i32, align 4
  store i32 %arg2, i32* %high_10, align 4
  %0 = load i32, i32* %low_9, align 4
  %1 = load i32, i32* %high_10, align 4
  %2 = icmp slt i32 %0, %1
  br i1 %2, label %if_t0, label %if_n0
if_t0:
  %var_11 = alloca i32, align 4
  %3 = load i32, i32* %var_11, align 4
  %4 = load i32, i32* %low_9, align 4
  store i32 %4, i32* %var_11, align 4
  %var_12 = alloca i32, align 4
  %5 = load i32, i32* %var_12, align 4
  %6 = load i32, i32* %high_10, align 4
  store i32 %6, i32* %var_12, align 4
  %var_13 = alloca i32, align 4
  %7 = load i32, i32* %var_13, align 4
  %8 = load i32*, i32** %arr_8, align 4
  %9 = load i32, i32* %low_9, align 4
  %10 = getelementptr i32, i32* %8, i32 %9
  %11 = load i32, i32* %10, align 4
  store i32 %11, i32* %var_13, align 4
  br label %w_c1
w_c1:
  %12 = load i32, i32* %var_11, align 4
  %13 = load i32, i32* %var_12, align 4
  %14 = icmp slt i32 %12, %13
  br i1 %14, label %w_b1, label %w_n1
w_b1:
  br label %w_c2
w_c2:
  %15 = load i32, i32* %var_11, align 4
  %16 = load i32, i32* %var_12, align 4
  %17 = icmp slt i32 %15, %16
  br i1 %17, label %and_next_3, label %w_n2
and_next_3:
  %18 = load i32*, i32** %arr_8, align 4
  %19 = load i32, i32* %var_12, align 4
  %20 = getelementptr i32, i32* %18, i32 %19
  %21 = load i32, i32* %20, align 4
  %22 = load i32, i32* %var_13, align 4
  %23 = sub i32 %22, 1
  %24 = icmp sgt i32 %21, %23
  br i1 %24, label %w_b2, label %w_n2
w_b2:
  %25 = load i32, i32* %var_12, align 4
  %26 = load i32, i32* %var_12, align 4
  %27 = sub i32 %26, 1
  store i32 %27, i32* %var_12, align 4
  br label %w_c2
w_n2:
  %28 = load i32, i32* %var_11, align 4
  %29 = load i32, i32* %var_12, align 4
  %30 = icmp slt i32 %28, %29
  br i1 %30, label %if_t4, label %if_n4
if_t4:
  %31 = load i32*, i32** %arr_8, align 4
  %32 = load i32, i32* %var_11, align 4
  %33 = getelementptr i32, i32* %31, i32 %32
  %34 = load i32, i32* %33, align 4
  %35 = load i32*, i32** %arr_8, align 4
  %36 = load i32, i32* %var_12, align 4
  %37 = getelementptr i32, i32* %35, i32 %36
  %38 = load i32, i32* %37, align 4
  store i32 %38, i32* %33, align 4
  %39 = load i32, i32* %var_11, align 4
  %40 = load i32, i32* %var_11, align 4
  %41 = add i32 %40, 1
  store i32 %41, i32* %var_11, align 4
  br label %if_n4
if_n4:
  br label %w_c5
w_c5:
  %42 = load i32, i32* %var_11, align 4
  %43 = load i32, i32* %var_12, align 4
  %44 = icmp slt i32 %42, %43
  br i1 %44, label %and_next_6, label %w_n5
and_next_6:
  %45 = load i32*, i32** %arr_8, align 4
  %46 = load i32, i32* %var_11, align 4
  %47 = getelementptr i32, i32* %45, i32 %46
  %48 = load i32, i32* %47, align 4
  %49 = load i32, i32* %var_13, align 4
  %50 = icmp slt i32 %48, %49
  br i1 %50, label %w_b5, label %w_n5
w_b5:
  %51 = load i32, i32* %var_11, align 4
  %52 = load i32, i32* %var_11, align 4
  %53 = add i32 %52, 1
  store i32 %53, i32* %var_11, align 4
  br label %w_c5
w_n5:
  %54 = load i32, i32* %var_11, align 4
  %55 = load i32, i32* %var_12, align 4
  %56 = icmp slt i32 %54, %55
  br i1 %56, label %if_t7, label %if_n7
if_t7:
  %57 = load i32*, i32** %arr_8, align 4
  %58 = load i32, i32* %var_12, align 4
  %59 = getelementptr i32, i32* %57, i32 %58
  %60 = load i32, i32* %59, align 4
  %61 = load i32*, i32** %arr_8, align 4
  %62 = load i32, i32* %var_11, align 4
  %63 = getelementptr i32, i32* %61, i32 %62
  %64 = load i32, i32* %63, align 4
  store i32 %64, i32* %59, align 4
  %65 = load i32, i32* %var_12, align 4
  %66 = load i32, i32* %var_12, align 4
  %67 = sub i32 %66, 1
  store i32 %67, i32* %var_12, align 4
  br label %if_n7
if_n7:
  br label %w_c1
w_n1:
  %68 = load i32*, i32** %arr_8, align 4
  %69 = load i32, i32* %var_11, align 4
  %70 = getelementptr i32, i32* %68, i32 %69
  %71 = load i32, i32* %70, align 4
  %72 = load i32, i32* %var_13, align 4
  store i32 %72, i32* %70, align 4
  %var_14 = alloca i32, align 4
  %73 = load i32, i32* %var_14, align 4
  %74 = load i32, i32* %var_11, align 4
  %75 = sub i32 %74, 1
  store i32 %75, i32* %var_14, align 4
  %76 = load i32, i32* %var_14, align 4
  %77 = load i32*, i32** %arr_8, align 4
  %78 = load i32, i32* %low_9, align 4
  %79 = load i32, i32* %var_14, align 4
  %80 = call i32 @QuickSort(i32* %77, i32 %78, i32 %79)
  store i32 %80, i32* %var_14, align 4
  %81 = load i32, i32* %var_14, align 4
  %82 = load i32, i32* %var_11, align 4
  %83 = add i32 %82, 1
  store i32 %83, i32* %var_14, align 4
  %84 = load i32, i32* %var_14, align 4
  %85 = load i32*, i32** %arr_8, align 4
  %86 = load i32, i32* %var_14, align 4
  %87 = load i32, i32* %high_10, align 4
  %88 = call i32 @QuickSort(i32* %85, i32 %86, i32 %87)
  store i32 %88, i32* %var_14, align 4
  br label %if_n0
if_n0:
  ret i32 0
}

define i32 @getMid(i32* %arg0) {
entry:
  %arr_15 = alloca i32*, align 4
  store i32* %arg0, i32** %arr_15, align 4
  %var_16 = alloca i32, align 4
  %0 = load i32, i32* @n, align 4
  %1 = srem i32 %0, 2
  %2 = icmp eq i32 %1, 0
  br i1 %2, label %if_t0, label %if_f0
if_t0:
  %3 = load i32, i32* %var_16, align 4
  %4 = load i32, i32* @n, align 4
  %5 = sdiv i32 %4, 2
  store i32 %5, i32* %var_16, align 4
  %6 = load i32*, i32** %arr_15, align 4
  %7 = load i32, i32* %var_16, align 4
  %8 = getelementptr i32, i32* %6, i32 %7
  %9 = load i32, i32* %8, align 4
  %10 = load i32*, i32** %arr_15, align 4
  %11 = load i32, i32* %var_16, align 4
  %12 = sub i32 %11, 1
  %13 = getelementptr i32, i32* %10, i32 %12
  %14 = load i32, i32* %13, align 4
  %15 = add i32 %9, %14
  %16 = sdiv i32 %15, 2
  ret i32 %16
if_f0:
  %17 = load i32, i32* %var_16, align 4
  %18 = load i32, i32* @n, align 4
  %19 = sdiv i32 %18, 2
  store i32 %19, i32* %var_16, align 4
  %20 = load i32*, i32** %arr_15, align 4
  %21 = load i32, i32* %var_16, align 4
  %22 = getelementptr i32, i32* %20, i32 %21
  %23 = load i32, i32* %22, align 4
  ret i32 %23
if_n0:
  ret i32 0
}

define i32 @getMost(i32* %arg0) {
entry:
  %arr_17 = alloca i32*, align 4
  store i32* %arg0, i32** %arr_17, align 4
  %var_18 = alloca [1000 x i32], align 4
  %var_19 = alloca i32, align 4
  %0 = load i32, i32* %var_19, align 4
  store i32 0, i32* %var_19, align 4
  br label %w_c0
w_c0:
  %1 = load i32, i32* %var_19, align 4
  %2 = icmp slt i32 %1, 1000
  br i1 %2, label %w_b0, label %w_n0
w_b0:
  %3 = load i32, i32* %var_19, align 4
  %4 = getelementptr [1000 x i32], [1000 x i32]* %var_18, i32 0, i32 %3
  %5 = load i32, i32* %4, align 4
  store i32 0, i32* %4, align 4
  %6 = load i32, i32* %var_19, align 4
  %7 = load i32, i32* %var_19, align 4
  %8 = add i32 %7, 1
  store i32 %8, i32* %var_19, align 4
  br label %w_c0
w_n0:
  %9 = load i32, i32* %var_19, align 4
  store i32 0, i32* %var_19, align 4
  %var_20 = alloca i32, align 4
  %var_21 = alloca i32, align 4
  %10 = load i32, i32* %var_20, align 4
  store i32 0, i32* %var_20, align 4
  br label %w_c1
w_c1:
  %11 = load i32, i32* %var_19, align 4
  %12 = load i32, i32* @n, align 4
  %13 = icmp slt i32 %11, %12
  br i1 %13, label %w_b1, label %w_n1
w_b1:
  %var_22 = alloca i32, align 4
  %14 = load i32, i32* %var_22, align 4
  %15 = load i32*, i32** %arr_17, align 4
  %16 = load i32, i32* %var_19, align 4
  %17 = getelementptr i32, i32* %15, i32 %16
  %18 = load i32, i32* %17, align 4
  store i32 %18, i32* %var_22, align 4
  %19 = load i32, i32* %var_22, align 4
  %20 = getelementptr [1000 x i32], [1000 x i32]* %var_18, i32 0, i32 %19
  %21 = load i32, i32* %20, align 4
  %22 = load i32, i32* %var_22, align 4
  %23 = getelementptr [1000 x i32], [1000 x i32]* %var_18, i32 0, i32 %22
  %24 = load i32, i32* %23, align 4
  %25 = add i32 %24, 1
  store i32 %25, i32* %20, align 4
  %26 = load i32, i32* %var_22, align 4
  %27 = getelementptr [1000 x i32], [1000 x i32]* %var_18, i32 0, i32 %26
  %28 = load i32, i32* %27, align 4
  %29 = load i32, i32* %var_20, align 4
  %30 = icmp sgt i32 %28, %29
  br i1 %30, label %if_t2, label %if_n2
if_t2:
  %31 = load i32, i32* %var_20, align 4
  %32 = load i32, i32* %var_22, align 4
  %33 = getelementptr [1000 x i32], [1000 x i32]* %var_18, i32 0, i32 %32
  %34 = load i32, i32* %33, align 4
  store i32 %34, i32* %var_20, align 4
  %35 = load i32, i32* %var_21, align 4
  %36 = load i32, i32* %var_22, align 4
  store i32 %36, i32* %var_21, align 4
  br label %if_n2
if_n2:
  %37 = load i32, i32* %var_19, align 4
  %38 = load i32, i32* %var_19, align 4
  %39 = add i32 %38, 1
  store i32 %39, i32* %var_19, align 4
  br label %w_c1
w_n1:
  %40 = load i32, i32* %var_21, align 4
  ret i32 %40
}

define i32 @revert(i32* %arg0) {
entry:
  %arr_23 = alloca i32*, align 4
  store i32* %arg0, i32** %arr_23, align 4
  %var_24 = alloca i32, align 4
  %var_25 = alloca i32, align 4
  %var_26 = alloca i32, align 4
  %0 = load i32, i32* %var_25, align 4
  store i32 0, i32* %var_25, align 4
  %1 = load i32, i32* %var_26, align 4
  store i32 0, i32* %var_26, align 4
  br label %w_c0
w_c0:
  %2 = load i32, i32* %var_25, align 4
  %3 = load i32, i32* %var_26, align 4
  %4 = icmp slt i32 %2, %3
  br i1 %4, label %w_b0, label %w_n0
w_b0:
  %5 = load i32, i32* %var_24, align 4
  %6 = load i32*, i32** %arr_23, align 4
  %7 = load i32, i32* %var_25, align 4
  %8 = getelementptr i32, i32* %6, i32 %7
  %9 = load i32, i32* %8, align 4
  store i32 %9, i32* %var_24, align 4
  %10 = load i32*, i32** %arr_23, align 4
  %11 = load i32, i32* %var_25, align 4
  %12 = getelementptr i32, i32* %10, i32 %11
  %13 = load i32, i32* %12, align 4
  %14 = load i32*, i32** %arr_23, align 4
  %15 = load i32, i32* %var_26, align 4
  %16 = getelementptr i32, i32* %14, i32 %15
  %17 = load i32, i32* %16, align 4
  store i32 %17, i32* %12, align 4
  %18 = load i32*, i32** %arr_23, align 4
  %19 = load i32, i32* %var_26, align 4
  %20 = getelementptr i32, i32* %18, i32 %19
  %21 = load i32, i32* %20, align 4
  %22 = load i32, i32* %var_24, align 4
  store i32 %22, i32* %20, align 4
  %23 = load i32, i32* %var_25, align 4
  %24 = load i32, i32* %var_25, align 4
  %25 = add i32 %24, 1
  store i32 %25, i32* %var_25, align 4
  %26 = load i32, i32* %var_26, align 4
  %27 = load i32, i32* %var_26, align 4
  %28 = sub i32 %27, 1
  store i32 %28, i32* %var_26, align 4
  br label %w_c0
w_n0:
  ret i32 0
}

define i32 @arrCopy(i32* %arg0, i32* %arg1) {
entry:
  %src_27 = alloca i32*, align 4
  store i32* %arg0, i32** %src_27, align 4
  %target_28 = alloca i32*, align 4
  store i32* %arg1, i32** %target_28, align 4
  %var_29 = alloca i32, align 4
  %0 = load i32, i32* %var_29, align 4
  store i32 0, i32* %var_29, align 4
  br label %w_c0
w_c0:
  %1 = load i32, i32* %var_29, align 4
  %2 = load i32, i32* @n, align 4
  %3 = icmp slt i32 %1, %2
  br i1 %3, label %w_b0, label %w_n0
w_b0:
  %4 = load i32*, i32** %target_28, align 4
  %5 = load i32, i32* %var_29, align 4
  %6 = getelementptr i32, i32* %4, i32 %5
  %7 = load i32, i32* %6, align 4
  %8 = load i32*, i32** %src_27, align 4
  %9 = load i32, i32* %var_29, align 4
  %10 = getelementptr i32, i32* %8, i32 %9
  %11 = load i32, i32* %10, align 4
  store i32 %11, i32* %6, align 4
  %12 = load i32, i32* %var_29, align 4
  %13 = load i32, i32* %var_29, align 4
  %14 = add i32 %13, 1
  store i32 %14, i32* %var_29, align 4
  br label %w_c0
w_n0:
  ret i32 0
}

define i32 @calSum(i32* %arg0, i32 %arg1) {
entry:
  %arr_30 = alloca i32*, align 4
  store i32* %arg0, i32** %arr_30, align 4
  %stride_31 = alloca i32, align 4
  store i32 %arg1, i32* %stride_31, align 4
  %var_32 = alloca i32, align 4
  %0 = load i32, i32* %var_32, align 4
  store i32 0, i32* %var_32, align 4
  %var_33 = alloca i32, align 4
  %1 = load i32, i32* %var_33, align 4
  store i32 0, i32* %var_33, align 4
  br label %w_c0
w_c0:
  %2 = load i32, i32* %var_33, align 4
  %3 = load i32, i32* @n, align 4
  %4 = icmp slt i32 %2, %3
  br i1 %4, label %w_b0, label %w_n0
w_b0:
  %5 = load i32, i32* %var_32, align 4
  %6 = load i32, i32* %var_32, align 4
  %7 = load i32*, i32** %arr_30, align 4
  %8 = load i32, i32* %var_33, align 4
  %9 = getelementptr i32, i32* %7, i32 %8
  %10 = load i32, i32* %9, align 4
  %11 = add i32 %6, %10
  store i32 %11, i32* %var_32, align 4
  %12 = load i32, i32* %var_33, align 4
  %13 = load i32, i32* %stride_31, align 4
  %14 = srem i32 %12, %13
  %15 = load i32, i32* %stride_31, align 4
  %16 = sub i32 %15, 1
  %17 = icmp ne i32 %14, %16
  br i1 %17, label %if_t1, label %if_f1
if_t1:
  %18 = load i32*, i32** %arr_30, align 4
  %19 = load i32, i32* %var_33, align 4
  %20 = getelementptr i32, i32* %18, i32 %19
  %21 = load i32, i32* %20, align 4
  store i32 0, i32* %20, align 4
  br label %if_n1
if_f1:
  %22 = load i32*, i32** %arr_30, align 4
  %23 = load i32, i32* %var_33, align 4
  %24 = getelementptr i32, i32* %22, i32 %23
  %25 = load i32, i32* %24, align 4
  %26 = load i32, i32* %var_32, align 4
  store i32 %26, i32* %24, align 4
  %27 = load i32, i32* %var_32, align 4
  store i32 0, i32* %var_32, align 4
  br label %if_n1
if_n1:
  %28 = load i32, i32* %var_33, align 4
  %29 = load i32, i32* %var_33, align 4
  %30 = add i32 %29, 1
  store i32 %30, i32* %var_33, align 4
  br label %w_c0
w_n0:
  ret i32 0
}

define i32 @avgPooling(i32* %arg0, i32 %arg1) {
entry:
  %arr_34 = alloca i32*, align 4
  store i32* %arg0, i32** %arr_34, align 4
  %stride_35 = alloca i32, align 4
  store i32 %arg1, i32* %stride_35, align 4
  %var_36 = alloca i32, align 4
  %var_37 = alloca i32, align 4
  %0 = load i32, i32* %var_37, align 4
  store i32 0, i32* %var_37, align 4
  %1 = load i32, i32* %var_36, align 4
  store i32 0, i32* %var_36, align 4
  %var_38 = alloca i32, align 4
  br label %w_c0
w_c0:
  %2 = load i32, i32* %var_37, align 4
  %3 = load i32, i32* @n, align 4
  %4 = icmp slt i32 %2, %3
  br i1 %4, label %w_b0, label %w_n0
w_b0:
  %5 = load i32, i32* %var_37, align 4
  %6 = load i32, i32* %stride_35, align 4
  %7 = sub i32 %6, 1
  %8 = icmp slt i32 %5, %7
  br i1 %8, label %if_t1, label %if_f1
if_t1:
  %9 = load i32, i32* %var_36, align 4
  %10 = load i32, i32* %var_36, align 4
  %11 = load i32*, i32** %arr_34, align 4
  %12 = load i32, i32* %var_37, align 4
  %13 = getelementptr i32, i32* %11, i32 %12
  %14 = load i32, i32* %13, align 4
  %15 = add i32 %10, %14
  store i32 %15, i32* %var_36, align 4
  br label %if_n1
if_f1:
  %16 = load i32, i32* %var_37, align 4
  %17 = load i32, i32* %stride_35, align 4
  %18 = sub i32 %17, 1
  %19 = icmp eq i32 %16, %18
  br i1 %19, label %if_t2, label %if_f2
if_t2:
  %20 = load i32, i32* %var_38, align 4
  %21 = load i32*, i32** %arr_34, align 4
  %22 = getelementptr i32, i32* %21, i32 0
  %23 = load i32, i32* %22, align 4
  store i32 %23, i32* %var_38, align 4
  %24 = load i32*, i32** %arr_34, align 4
  %25 = getelementptr i32, i32* %24, i32 0
  %26 = load i32, i32* %25, align 4
  %27 = load i32, i32* %var_36, align 4
  %28 = load i32, i32* %stride_35, align 4
  %29 = sdiv i32 %27, %28
  store i32 %29, i32* %25, align 4
  br label %if_n2
if_f2:
  %30 = load i32, i32* %var_36, align 4
  %31 = load i32, i32* %var_36, align 4
  %32 = load i32*, i32** %arr_34, align 4
  %33 = load i32, i32* %var_37, align 4
  %34 = getelementptr i32, i32* %32, i32 %33
  %35 = load i32, i32* %34, align 4
  %36 = add i32 %31, %35
  %37 = load i32, i32* %var_38, align 4
  %38 = sub i32 %36, %37
  store i32 %38, i32* %var_36, align 4
  %39 = load i32, i32* %var_38, align 4
  %40 = load i32*, i32** %arr_34, align 4
  %41 = load i32, i32* %var_37, align 4
  %42 = load i32, i32* %stride_35, align 4
  %43 = sub i32 %41, %42
  %44 = add i32 %43, 1
  %45 = getelementptr i32, i32* %40, i32 %44
  %46 = load i32, i32* %45, align 4
  store i32 %46, i32* %var_38, align 4
  %47 = load i32*, i32** %arr_34, align 4
  %48 = load i32, i32* %var_37, align 4
  %49 = load i32, i32* %stride_35, align 4
  %50 = sub i32 %48, %49
  %51 = add i32 %50, 1
  %52 = getelementptr i32, i32* %47, i32 %51
  %53 = load i32, i32* %52, align 4
  %54 = load i32, i32* %var_36, align 4
  %55 = load i32, i32* %stride_35, align 4
  %56 = sdiv i32 %54, %55
  store i32 %56, i32* %52, align 4
  br label %if_n2
if_n2:
  br label %if_n1
if_n1:
  %57 = load i32, i32* %var_37, align 4
  %58 = load i32, i32* %var_37, align 4
  %59 = add i32 %58, 1
  store i32 %59, i32* %var_37, align 4
  br label %w_c0
w_n0:
  %60 = load i32, i32* %var_37, align 4
  %61 = load i32, i32* @n, align 4
  %62 = load i32, i32* %stride_35, align 4
  %63 = sub i32 %61, %62
  %64 = add i32 %63, 1
  store i32 %64, i32* %var_37, align 4
  br label %w_c3
w_c3:
  %65 = load i32, i32* %var_37, align 4
  %66 = load i32, i32* @n, align 4
  %67 = icmp slt i32 %65, %66
  br i1 %67, label %w_b3, label %w_n3
w_b3:
  %68 = load i32*, i32** %arr_34, align 4
  %69 = load i32, i32* %var_37, align 4
  %70 = getelementptr i32, i32* %68, i32 %69
  %71 = load i32, i32* %70, align 4
  store i32 0, i32* %70, align 4
  %72 = load i32, i32* %var_37, align 4
  %73 = load i32, i32* %var_37, align 4
  %74 = add i32 %73, 1
  store i32 %74, i32* %var_37, align 4
  br label %w_c3
w_n3:
  ret i32 0
}

define i32 @main() {
entry:
  %0 = load i32, i32* @n, align 4
  store i32 32, i32* @n, align 4
  %var_39 = alloca [32 x i32], align 4
  %var_40 = alloca [32 x i32], align 4
  %1 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 0
  %2 = load i32, i32* %1, align 4
  store i32 7, i32* %1, align 4
  %3 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 1
  %4 = load i32, i32* %3, align 4
  store i32 23, i32* %3, align 4
  %5 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 2
  %6 = load i32, i32* %5, align 4
  store i32 89, i32* %5, align 4
  %7 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 3
  %8 = load i32, i32* %7, align 4
  store i32 26, i32* %7, align 4
  %9 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 4
  %10 = load i32, i32* %9, align 4
  store i32 282, i32* %9, align 4
  %11 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 5
  %12 = load i32, i32* %11, align 4
  store i32 254, i32* %11, align 4
  %13 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 6
  %14 = load i32, i32* %13, align 4
  store i32 27, i32* %13, align 4
  %15 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 7
  %16 = load i32, i32* %15, align 4
  store i32 5, i32* %15, align 4
  %17 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 8
  %18 = load i32, i32* %17, align 4
  store i32 83, i32* %17, align 4
  %19 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 9
  %20 = load i32, i32* %19, align 4
  store i32 273, i32* %19, align 4
  %21 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 10
  %22 = load i32, i32* %21, align 4
  store i32 574, i32* %21, align 4
  %23 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 11
  %24 = load i32, i32* %23, align 4
  store i32 905, i32* %23, align 4
  %25 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 12
  %26 = load i32, i32* %25, align 4
  store i32 354, i32* %25, align 4
  %27 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 13
  %28 = load i32, i32* %27, align 4
  store i32 657, i32* %27, align 4
  %29 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 14
  %30 = load i32, i32* %29, align 4
  store i32 935, i32* %29, align 4
  %31 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 15
  %32 = load i32, i32* %31, align 4
  store i32 264, i32* %31, align 4
  %33 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 16
  %34 = load i32, i32* %33, align 4
  store i32 639, i32* %33, align 4
  %35 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 17
  %36 = load i32, i32* %35, align 4
  store i32 459, i32* %35, align 4
  %37 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 18
  %38 = load i32, i32* %37, align 4
  store i32 29, i32* %37, align 4
  %39 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 19
  %40 = load i32, i32* %39, align 4
  store i32 68, i32* %39, align 4
  %41 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 20
  %42 = load i32, i32* %41, align 4
  store i32 929, i32* %41, align 4
  %43 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 21
  %44 = load i32, i32* %43, align 4
  store i32 756, i32* %43, align 4
  %45 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 22
  %46 = load i32, i32* %45, align 4
  store i32 452, i32* %45, align 4
  %47 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 23
  %48 = load i32, i32* %47, align 4
  store i32 279, i32* %47, align 4
  %49 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 24
  %50 = load i32, i32* %49, align 4
  store i32 58, i32* %49, align 4
  %51 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 25
  %52 = load i32, i32* %51, align 4
  store i32 87, i32* %51, align 4
  %53 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 26
  %54 = load i32, i32* %53, align 4
  store i32 96, i32* %53, align 4
  %55 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 27
  %56 = load i32, i32* %55, align 4
  store i32 36, i32* %55, align 4
  %57 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 28
  %58 = load i32, i32* %57, align 4
  store i32 39, i32* %57, align 4
  %59 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 29
  %60 = load i32, i32* %59, align 4
  store i32 28, i32* %59, align 4
  %61 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 30
  %62 = load i32, i32* %61, align 4
  store i32 1, i32* %61, align 4
  %63 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 31
  %64 = load i32, i32* %63, align 4
  store i32 290, i32* %63, align 4
  %var_41 = alloca i32, align 4
  %65 = load i32, i32* %var_41, align 4
  %66 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 0
  %67 = getelementptr [32 x i32], [32 x i32]* %var_40, i32 0, i32 0
  %68 = call i32 @arrCopy(i32* %66, i32* %67)
  store i32 %68, i32* %var_41, align 4
  %69 = load i32, i32* %var_41, align 4
  %70 = getelementptr [32 x i32], [32 x i32]* %var_40, i32 0, i32 0
  %71 = call i32 @revert(i32* %70)
  store i32 %71, i32* %var_41, align 4
  %var_42 = alloca i32, align 4
  %72 = load i32, i32* %var_42, align 4
  store i32 0, i32* %var_42, align 4
  br label %w_c0
w_c0:
  %73 = load i32, i32* %var_42, align 4
  %74 = icmp slt i32 %73, 32
  br i1 %74, label %w_b0, label %w_n0
w_b0:
  %75 = load i32, i32* %var_41, align 4
  %76 = load i32, i32* %var_42, align 4
  %77 = getelementptr [32 x i32], [32 x i32]* %var_40, i32 0, i32 %76
  %78 = load i32, i32* %77, align 4
  store i32 %78, i32* %var_41, align 4
  %79 = load i32, i32* %var_41, align 4
  call void @putint(i32 %79)
  %80 = load i32, i32* %var_42, align 4
  %81 = load i32, i32* %var_42, align 4
  %82 = add i32 %81, 1
  store i32 %82, i32* %var_42, align 4
  br label %w_c0
w_n0:
  %83 = load i32, i32* %var_41, align 4
  %84 = getelementptr [32 x i32], [32 x i32]* %var_40, i32 0, i32 0
  %85 = call i32 @bubblesort(i32* %84)
  store i32 %85, i32* %var_41, align 4
  %86 = load i32, i32* %var_42, align 4
  store i32 0, i32* %var_42, align 4
  br label %w_c1
w_c1:
  %87 = load i32, i32* %var_42, align 4
  %88 = icmp slt i32 %87, 32
  br i1 %88, label %w_b1, label %w_n1
w_b1:
  %89 = load i32, i32* %var_41, align 4
  %90 = load i32, i32* %var_42, align 4
  %91 = getelementptr [32 x i32], [32 x i32]* %var_40, i32 0, i32 %90
  %92 = load i32, i32* %91, align 4
  store i32 %92, i32* %var_41, align 4
  %93 = load i32, i32* %var_41, align 4
  call void @putint(i32 %93)
  %94 = load i32, i32* %var_42, align 4
  %95 = load i32, i32* %var_42, align 4
  %96 = add i32 %95, 1
  store i32 %96, i32* %var_42, align 4
  br label %w_c1
w_n1:
  %97 = load i32, i32* %var_41, align 4
  %98 = getelementptr [32 x i32], [32 x i32]* %var_40, i32 0, i32 0
  %99 = call i32 @getMid(i32* %98)
  store i32 %99, i32* %var_41, align 4
  %100 = load i32, i32* %var_41, align 4
  call void @putint(i32 %100)
  %101 = load i32, i32* %var_41, align 4
  %102 = getelementptr [32 x i32], [32 x i32]* %var_40, i32 0, i32 0
  %103 = call i32 @getMost(i32* %102)
  store i32 %103, i32* %var_41, align 4
  %104 = load i32, i32* %var_41, align 4
  call void @putint(i32 %104)
  %105 = load i32, i32* %var_41, align 4
  %106 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 0
  %107 = getelementptr [32 x i32], [32 x i32]* %var_40, i32 0, i32 0
  %108 = call i32 @arrCopy(i32* %106, i32* %107)
  store i32 %108, i32* %var_41, align 4
  %109 = load i32, i32* %var_41, align 4
  %110 = getelementptr [32 x i32], [32 x i32]* %var_40, i32 0, i32 0
  %111 = call i32 @bubblesort(i32* %110)
  store i32 %111, i32* %var_41, align 4
  %112 = load i32, i32* %var_42, align 4
  store i32 0, i32* %var_42, align 4
  br label %w_c2
w_c2:
  %113 = load i32, i32* %var_42, align 4
  %114 = icmp slt i32 %113, 32
  br i1 %114, label %w_b2, label %w_n2
w_b2:
  %115 = load i32, i32* %var_41, align 4
  %116 = load i32, i32* %var_42, align 4
  %117 = getelementptr [32 x i32], [32 x i32]* %var_40, i32 0, i32 %116
  %118 = load i32, i32* %117, align 4
  store i32 %118, i32* %var_41, align 4
  %119 = load i32, i32* %var_41, align 4
  call void @putint(i32 %119)
  %120 = load i32, i32* %var_42, align 4
  %121 = load i32, i32* %var_42, align 4
  %122 = add i32 %121, 1
  store i32 %122, i32* %var_42, align 4
  br label %w_c2
w_n2:
  %123 = load i32, i32* %var_41, align 4
  %124 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 0
  %125 = getelementptr [32 x i32], [32 x i32]* %var_40, i32 0, i32 0
  %126 = call i32 @arrCopy(i32* %124, i32* %125)
  store i32 %126, i32* %var_41, align 4
  %127 = load i32, i32* %var_41, align 4
  %128 = getelementptr [32 x i32], [32 x i32]* %var_40, i32 0, i32 0
  %129 = call i32 @insertsort(i32* %128)
  store i32 %129, i32* %var_41, align 4
  %130 = load i32, i32* %var_42, align 4
  store i32 0, i32* %var_42, align 4
  br label %w_c3
w_c3:
  %131 = load i32, i32* %var_42, align 4
  %132 = icmp slt i32 %131, 32
  br i1 %132, label %w_b3, label %w_n3
w_b3:
  %133 = load i32, i32* %var_41, align 4
  %134 = load i32, i32* %var_42, align 4
  %135 = getelementptr [32 x i32], [32 x i32]* %var_40, i32 0, i32 %134
  %136 = load i32, i32* %135, align 4
  store i32 %136, i32* %var_41, align 4
  %137 = load i32, i32* %var_41, align 4
  call void @putint(i32 %137)
  %138 = load i32, i32* %var_42, align 4
  %139 = load i32, i32* %var_42, align 4
  %140 = add i32 %139, 1
  store i32 %140, i32* %var_42, align 4
  br label %w_c3
w_n3:
  %141 = load i32, i32* %var_41, align 4
  %142 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 0
  %143 = getelementptr [32 x i32], [32 x i32]* %var_40, i32 0, i32 0
  %144 = call i32 @arrCopy(i32* %142, i32* %143)
  store i32 %144, i32* %var_41, align 4
  %145 = load i32, i32* %var_42, align 4
  store i32 0, i32* %var_42, align 4
  %146 = load i32, i32* %var_41, align 4
  store i32 31, i32* %var_41, align 4
  %147 = load i32, i32* %var_41, align 4
  %148 = getelementptr [32 x i32], [32 x i32]* %var_40, i32 0, i32 0
  %149 = load i32, i32* %var_42, align 4
  %150 = load i32, i32* %var_41, align 4
  %151 = call i32 @QuickSort(i32* %148, i32 %149, i32 %150)
  store i32 %151, i32* %var_41, align 4
  br label %w_c4
w_c4:
  %152 = load i32, i32* %var_42, align 4
  %153 = icmp slt i32 %152, 32
  br i1 %153, label %w_b4, label %w_n4
w_b4:
  %154 = load i32, i32* %var_41, align 4
  %155 = load i32, i32* %var_42, align 4
  %156 = getelementptr [32 x i32], [32 x i32]* %var_40, i32 0, i32 %155
  %157 = load i32, i32* %156, align 4
  store i32 %157, i32* %var_41, align 4
  %158 = load i32, i32* %var_41, align 4
  call void @putint(i32 %158)
  %159 = load i32, i32* %var_42, align 4
  %160 = load i32, i32* %var_42, align 4
  %161 = add i32 %160, 1
  store i32 %161, i32* %var_42, align 4
  br label %w_c4
w_n4:
  %162 = load i32, i32* %var_41, align 4
  %163 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 0
  %164 = getelementptr [32 x i32], [32 x i32]* %var_40, i32 0, i32 0
  %165 = call i32 @arrCopy(i32* %163, i32* %164)
  store i32 %165, i32* %var_41, align 4
  %166 = load i32, i32* %var_41, align 4
  %167 = getelementptr [32 x i32], [32 x i32]* %var_40, i32 0, i32 0
  %168 = call i32 @calSum(i32* %167, i32 4)
  store i32 %168, i32* %var_41, align 4
  %169 = load i32, i32* %var_42, align 4
  store i32 0, i32* %var_42, align 4
  br label %w_c5
w_c5:
  %170 = load i32, i32* %var_42, align 4
  %171 = icmp slt i32 %170, 32
  br i1 %171, label %w_b5, label %w_n5
w_b5:
  %172 = load i32, i32* %var_41, align 4
  %173 = load i32, i32* %var_42, align 4
  %174 = getelementptr [32 x i32], [32 x i32]* %var_40, i32 0, i32 %173
  %175 = load i32, i32* %174, align 4
  store i32 %175, i32* %var_41, align 4
  %176 = load i32, i32* %var_41, align 4
  call void @putint(i32 %176)
  %177 = load i32, i32* %var_42, align 4
  %178 = load i32, i32* %var_42, align 4
  %179 = add i32 %178, 1
  store i32 %179, i32* %var_42, align 4
  br label %w_c5
w_n5:
  %180 = load i32, i32* %var_41, align 4
  %181 = getelementptr [32 x i32], [32 x i32]* %var_39, i32 0, i32 0
  %182 = getelementptr [32 x i32], [32 x i32]* %var_40, i32 0, i32 0
  %183 = call i32 @arrCopy(i32* %181, i32* %182)
  store i32 %183, i32* %var_41, align 4
  %184 = load i32, i32* %var_41, align 4
  %185 = getelementptr [32 x i32], [32 x i32]* %var_40, i32 0, i32 0
  %186 = call i32 @avgPooling(i32* %185, i32 3)
  store i32 %186, i32* %var_41, align 4
  %187 = load i32, i32* %var_42, align 4
  store i32 0, i32* %var_42, align 4
  br label %w_c6
w_c6:
  %188 = load i32, i32* %var_42, align 4
  %189 = icmp slt i32 %188, 32
  br i1 %189, label %w_b6, label %w_n6
w_b6:
  %190 = load i32, i32* %var_41, align 4
  %191 = load i32, i32* %var_42, align 4
  %192 = getelementptr [32 x i32], [32 x i32]* %var_40, i32 0, i32 %191
  %193 = load i32, i32* %192, align 4
  store i32 %193, i32* %var_41, align 4
  %194 = load i32, i32* %var_41, align 4
  call void @putint(i32 %194)
  %195 = load i32, i32* %var_42, align 4
  %196 = load i32, i32* %var_42, align 4
  %197 = add i32 %196, 1
  store i32 %197, i32* %var_42, align 4
  br label %w_c6
w_n6:
  ret i32 0
}

declare void @putint(i32)

