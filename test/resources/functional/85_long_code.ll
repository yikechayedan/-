; ModuleID = 'moudle'
source_filename = "moudle"

@n = global i32 zeroinitializer, align 4

define i32 @bubblesort(i32* %arg0) {
entry:
  %arr_0 = alloca i32*, align 4
  store i32* %arg0, i32** %arr_0, align 4
  %i_1 = alloca i32, align 4
  %j_2 = alloca i32, align 4
  store i32 0, i32* %i_1, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %i_1, align 4
  %1 = load i32, i32* @n, align 4
  %2 = sub i32 %1, 1
  %3 = icmp slt i32 %0, %2
  br i1 %3, label %w_b0, label %w_n0
w_b0:
  store i32 0, i32* %j_2, align 4
  br label %w_c1
w_c1:
  %4 = load i32, i32* %j_2, align 4
  %5 = load i32, i32* @n, align 4
  %6 = load i32, i32* %i_1, align 4
  %7 = sub i32 %5, %6
  %8 = sub i32 %7, 1
  %9 = icmp slt i32 %4, %8
  br i1 %9, label %w_b1, label %w_n1
w_b1:
  %10 = load i32*, i32** %arr_0, align 4
  %11 = load i32, i32* %j_2, align 4
  %12 = getelementptr i32, i32* %10, i32 %11
  %13 = load i32, i32* %12, align 4
  %14 = load i32*, i32** %arr_0, align 4
  %15 = load i32, i32* %j_2, align 4
  %16 = add i32 %15, 1
  %17 = getelementptr i32, i32* %14, i32 %16
  %18 = load i32, i32* %17, align 4
  %19 = icmp sgt i32 %13, %18
  br i1 %19, label %if_t2, label %if_n2
if_t2:
  %tmp_3 = alloca i32, align 4
  %20 = load i32*, i32** %arr_0, align 4
  %21 = load i32, i32* %j_2, align 4
  %22 = add i32 %21, 1
  %23 = getelementptr i32, i32* %20, i32 %22
  %24 = load i32, i32* %23, align 4
  store i32 %24, i32* %tmp_3, align 4
  %25 = load i32*, i32** %arr_0, align 4
  %26 = load i32, i32* %j_2, align 4
  %27 = add i32 %26, 1
  %28 = getelementptr i32, i32* %25, i32 %27
  %29 = load i32*, i32** %arr_0, align 4
  %30 = load i32, i32* %j_2, align 4
  %31 = getelementptr i32, i32* %29, i32 %30
  %32 = load i32, i32* %31, align 4
  store i32 %32, i32* %28, align 4
  %33 = load i32*, i32** %arr_0, align 4
  %34 = load i32, i32* %j_2, align 4
  %35 = getelementptr i32, i32* %33, i32 %34
  %36 = load i32, i32* %tmp_3, align 4
  store i32 %36, i32* %35, align 4
  br label %if_n2
if_n2:
  %37 = load i32, i32* %j_2, align 4
  %38 = add i32 %37, 1
  store i32 %38, i32* %j_2, align 4
  br label %w_c1
w_n1:
  %39 = load i32, i32* %i_1, align 4
  %40 = add i32 %39, 1
  store i32 %40, i32* %i_1, align 4
  br label %w_c0
w_n0:
  ret i32 0
}

define i32 @insertsort(i32* %arg0) {
entry:
  %a_4 = alloca i32*, align 4
  store i32* %arg0, i32** %a_4, align 4
  %i_5 = alloca i32, align 4
  store i32 1, i32* %i_5, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %i_5, align 4
  %1 = load i32, i32* @n, align 4
  %2 = icmp slt i32 %0, %1
  br i1 %2, label %w_b0, label %w_n0
w_b0:
  %temp_6 = alloca i32, align 4
  %3 = load i32*, i32** %a_4, align 4
  %4 = load i32, i32* %i_5, align 4
  %5 = getelementptr i32, i32* %3, i32 %4
  %6 = load i32, i32* %5, align 4
  store i32 %6, i32* %temp_6, align 4
  %j_7 = alloca i32, align 4
  %7 = load i32, i32* %i_5, align 4
  %8 = sub i32 %7, 1
  store i32 %8, i32* %j_7, align 4
  br label %w_c1
w_c1:
  %9 = load i32, i32* %j_7, align 4
  %10 = sub i32 0, 1
  %11 = icmp sgt i32 %9, %10
  br i1 %11, label %and_next_2, label %w_n1
and_next_2:
  %12 = load i32, i32* %temp_6, align 4
  %13 = load i32*, i32** %a_4, align 4
  %14 = load i32, i32* %j_7, align 4
  %15 = getelementptr i32, i32* %13, i32 %14
  %16 = load i32, i32* %15, align 4
  %17 = icmp slt i32 %12, %16
  br i1 %17, label %w_b1, label %w_n1
w_b1:
  %18 = load i32*, i32** %a_4, align 4
  %19 = load i32, i32* %j_7, align 4
  %20 = add i32 %19, 1
  %21 = getelementptr i32, i32* %18, i32 %20
  %22 = load i32*, i32** %a_4, align 4
  %23 = load i32, i32* %j_7, align 4
  %24 = getelementptr i32, i32* %22, i32 %23
  %25 = load i32, i32* %24, align 4
  store i32 %25, i32* %21, align 4
  %26 = load i32, i32* %j_7, align 4
  %27 = sub i32 %26, 1
  store i32 %27, i32* %j_7, align 4
  br label %w_c1
w_n1:
  %28 = load i32*, i32** %a_4, align 4
  %29 = load i32, i32* %j_7, align 4
  %30 = add i32 %29, 1
  %31 = getelementptr i32, i32* %28, i32 %30
  %32 = load i32, i32* %temp_6, align 4
  store i32 %32, i32* %31, align 4
  %33 = load i32, i32* %i_5, align 4
  %34 = add i32 %33, 1
  store i32 %34, i32* %i_5, align 4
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
  %i_11 = alloca i32, align 4
  %3 = load i32, i32* %low_9, align 4
  store i32 %3, i32* %i_11, align 4
  %j_12 = alloca i32, align 4
  %4 = load i32, i32* %high_10, align 4
  store i32 %4, i32* %j_12, align 4
  %k_13 = alloca i32, align 4
  %5 = load i32*, i32** %arr_8, align 4
  %6 = load i32, i32* %low_9, align 4
  %7 = getelementptr i32, i32* %5, i32 %6
  %8 = load i32, i32* %7, align 4
  store i32 %8, i32* %k_13, align 4
  br label %w_c1
w_c1:
  %9 = load i32, i32* %i_11, align 4
  %10 = load i32, i32* %j_12, align 4
  %11 = icmp slt i32 %9, %10
  br i1 %11, label %w_b1, label %w_n1
w_b1:
  br label %w_c2
w_c2:
  %12 = load i32, i32* %i_11, align 4
  %13 = load i32, i32* %j_12, align 4
  %14 = icmp slt i32 %12, %13
  br i1 %14, label %and_next_3, label %w_n2
and_next_3:
  %15 = load i32*, i32** %arr_8, align 4
  %16 = load i32, i32* %j_12, align 4
  %17 = getelementptr i32, i32* %15, i32 %16
  %18 = load i32, i32* %17, align 4
  %19 = load i32, i32* %k_13, align 4
  %20 = sub i32 %19, 1
  %21 = icmp sgt i32 %18, %20
  br i1 %21, label %w_b2, label %w_n2
w_b2:
  %22 = load i32, i32* %j_12, align 4
  %23 = sub i32 %22, 1
  store i32 %23, i32* %j_12, align 4
  br label %w_c2
w_n2:
  %24 = load i32, i32* %i_11, align 4
  %25 = load i32, i32* %j_12, align 4
  %26 = icmp slt i32 %24, %25
  br i1 %26, label %if_t4, label %if_n4
if_t4:
  %27 = load i32*, i32** %arr_8, align 4
  %28 = load i32, i32* %i_11, align 4
  %29 = getelementptr i32, i32* %27, i32 %28
  %30 = load i32*, i32** %arr_8, align 4
  %31 = load i32, i32* %j_12, align 4
  %32 = getelementptr i32, i32* %30, i32 %31
  %33 = load i32, i32* %32, align 4
  store i32 %33, i32* %29, align 4
  %34 = load i32, i32* %i_11, align 4
  %35 = add i32 %34, 1
  store i32 %35, i32* %i_11, align 4
  br label %if_n4
if_n4:
  br label %w_c5
w_c5:
  %36 = load i32, i32* %i_11, align 4
  %37 = load i32, i32* %j_12, align 4
  %38 = icmp slt i32 %36, %37
  br i1 %38, label %and_next_6, label %w_n5
and_next_6:
  %39 = load i32*, i32** %arr_8, align 4
  %40 = load i32, i32* %i_11, align 4
  %41 = getelementptr i32, i32* %39, i32 %40
  %42 = load i32, i32* %41, align 4
  %43 = load i32, i32* %k_13, align 4
  %44 = icmp slt i32 %42, %43
  br i1 %44, label %w_b5, label %w_n5
w_b5:
  %45 = load i32, i32* %i_11, align 4
  %46 = add i32 %45, 1
  store i32 %46, i32* %i_11, align 4
  br label %w_c5
w_n5:
  %47 = load i32, i32* %i_11, align 4
  %48 = load i32, i32* %j_12, align 4
  %49 = icmp slt i32 %47, %48
  br i1 %49, label %if_t7, label %if_n7
if_t7:
  %50 = load i32*, i32** %arr_8, align 4
  %51 = load i32, i32* %j_12, align 4
  %52 = getelementptr i32, i32* %50, i32 %51
  %53 = load i32*, i32** %arr_8, align 4
  %54 = load i32, i32* %i_11, align 4
  %55 = getelementptr i32, i32* %53, i32 %54
  %56 = load i32, i32* %55, align 4
  store i32 %56, i32* %52, align 4
  %57 = load i32, i32* %j_12, align 4
  %58 = sub i32 %57, 1
  store i32 %58, i32* %j_12, align 4
  br label %if_n7
if_n7:
  br label %w_c1
w_n1:
  %59 = load i32*, i32** %arr_8, align 4
  %60 = load i32, i32* %i_11, align 4
  %61 = getelementptr i32, i32* %59, i32 %60
  %62 = load i32, i32* %k_13, align 4
  store i32 %62, i32* %61, align 4
  %tmp_14 = alloca i32, align 4
  %63 = load i32, i32* %i_11, align 4
  %64 = sub i32 %63, 1
  store i32 %64, i32* %tmp_14, align 4
  %65 = load i32*, i32** %arr_8, align 4
  %66 = load i32, i32* %low_9, align 4
  %67 = load i32, i32* %tmp_14, align 4
  %68 = call i32 @QuickSort(i32* %65, i32 %66, i32 %67)
  store i32 %68, i32* %tmp_14, align 4
  %69 = load i32, i32* %i_11, align 4
  %70 = add i32 %69, 1
  store i32 %70, i32* %tmp_14, align 4
  %71 = load i32*, i32** %arr_8, align 4
  %72 = load i32, i32* %tmp_14, align 4
  %73 = load i32, i32* %high_10, align 4
  %74 = call i32 @QuickSort(i32* %71, i32 %72, i32 %73)
  store i32 %74, i32* %tmp_14, align 4
  br label %if_n0
if_n0:
  ret i32 0
}

define i32 @getMid(i32* %arg0) {
entry:
  %arr_15 = alloca i32*, align 4
  store i32* %arg0, i32** %arr_15, align 4
  %mid_16 = alloca i32, align 4
  %0 = load i32, i32* @n, align 4
  %1 = srem i32 %0, 2
  %2 = icmp eq i32 %1, 0
  br i1 %2, label %if_t0, label %if_f0
if_t0:
  %3 = load i32, i32* @n, align 4
  %4 = sdiv i32 %3, 2
  store i32 %4, i32* %mid_16, align 4
  %5 = load i32*, i32** %arr_15, align 4
  %6 = load i32, i32* %mid_16, align 4
  %7 = getelementptr i32, i32* %5, i32 %6
  %8 = load i32, i32* %7, align 4
  %9 = load i32*, i32** %arr_15, align 4
  %10 = load i32, i32* %mid_16, align 4
  %11 = sub i32 %10, 1
  %12 = getelementptr i32, i32* %9, i32 %11
  %13 = load i32, i32* %12, align 4
  %14 = add i32 %8, %13
  %15 = sdiv i32 %14, 2
  ret i32 %15
if_f0:
  %16 = load i32, i32* @n, align 4
  %17 = sdiv i32 %16, 2
  store i32 %17, i32* %mid_16, align 4
  %18 = load i32*, i32** %arr_15, align 4
  %19 = load i32, i32* %mid_16, align 4
  %20 = getelementptr i32, i32* %18, i32 %19
  %21 = load i32, i32* %20, align 4
  ret i32 %21
if_n0:
  ret i32 0
}

define i32 @getMost(i32* %arg0) {
entry:
  %arr_17 = alloca i32*, align 4
  store i32* %arg0, i32** %arr_17, align 4
  %count_18 = alloca [1000 x i32], align 4
  %i_19 = alloca i32, align 4
  store i32 0, i32* %i_19, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %i_19, align 4
  %1 = icmp slt i32 %0, 1000
  br i1 %1, label %w_b0, label %w_n0
w_b0:
  %2 = load i32, i32* %i_19, align 4
  %3 = getelementptr [1000 x i32], [1000 x i32]* %count_18, i32 0, i32 %2
  store i32 0, i32* %3, align 4
  %4 = load i32, i32* %i_19, align 4
  %5 = add i32 %4, 1
  store i32 %5, i32* %i_19, align 4
  br label %w_c0
w_n0:
  store i32 0, i32* %i_19, align 4
  %max_20 = alloca i32, align 4
  %number_21 = alloca i32, align 4
  store i32 0, i32* %max_20, align 4
  br label %w_c1
w_c1:
  %6 = load i32, i32* %i_19, align 4
  %7 = load i32, i32* @n, align 4
  %8 = icmp slt i32 %6, %7
  br i1 %8, label %w_b1, label %w_n1
w_b1:
  %num_22 = alloca i32, align 4
  %9 = load i32*, i32** %arr_17, align 4
  %10 = load i32, i32* %i_19, align 4
  %11 = getelementptr i32, i32* %9, i32 %10
  %12 = load i32, i32* %11, align 4
  store i32 %12, i32* %num_22, align 4
  %13 = load i32, i32* %num_22, align 4
  %14 = getelementptr [1000 x i32], [1000 x i32]* %count_18, i32 0, i32 %13
  %15 = load i32, i32* %num_22, align 4
  %16 = getelementptr [1000 x i32], [1000 x i32]* %count_18, i32 0, i32 %15
  %17 = load i32, i32* %16, align 4
  %18 = add i32 %17, 1
  store i32 %18, i32* %14, align 4
  %19 = load i32, i32* %num_22, align 4
  %20 = getelementptr [1000 x i32], [1000 x i32]* %count_18, i32 0, i32 %19
  %21 = load i32, i32* %20, align 4
  %22 = load i32, i32* %max_20, align 4
  %23 = icmp sgt i32 %21, %22
  br i1 %23, label %if_t2, label %if_n2
if_t2:
  %24 = load i32, i32* %num_22, align 4
  %25 = getelementptr [1000 x i32], [1000 x i32]* %count_18, i32 0, i32 %24
  %26 = load i32, i32* %25, align 4
  store i32 %26, i32* %max_20, align 4
  %27 = load i32, i32* %num_22, align 4
  store i32 %27, i32* %number_21, align 4
  br label %if_n2
if_n2:
  %28 = load i32, i32* %i_19, align 4
  %29 = add i32 %28, 1
  store i32 %29, i32* %i_19, align 4
  br label %w_c1
w_n1:
  %30 = load i32, i32* %number_21, align 4
  ret i32 %30
}

define i32 @revert(i32* %arg0) {
entry:
  %arr_23 = alloca i32*, align 4
  store i32* %arg0, i32** %arr_23, align 4
  %temp_24 = alloca i32, align 4
  %i_25 = alloca i32, align 4
  %j_26 = alloca i32, align 4
  store i32 0, i32* %i_25, align 4
  store i32 0, i32* %j_26, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %i_25, align 4
  %1 = load i32, i32* %j_26, align 4
  %2 = icmp slt i32 %0, %1
  br i1 %2, label %w_b0, label %w_n0
w_b0:
  %3 = load i32*, i32** %arr_23, align 4
  %4 = load i32, i32* %i_25, align 4
  %5 = getelementptr i32, i32* %3, i32 %4
  %6 = load i32, i32* %5, align 4
  store i32 %6, i32* %temp_24, align 4
  %7 = load i32*, i32** %arr_23, align 4
  %8 = load i32, i32* %i_25, align 4
  %9 = getelementptr i32, i32* %7, i32 %8
  %10 = load i32*, i32** %arr_23, align 4
  %11 = load i32, i32* %j_26, align 4
  %12 = getelementptr i32, i32* %10, i32 %11
  %13 = load i32, i32* %12, align 4
  store i32 %13, i32* %9, align 4
  %14 = load i32*, i32** %arr_23, align 4
  %15 = load i32, i32* %j_26, align 4
  %16 = getelementptr i32, i32* %14, i32 %15
  %17 = load i32, i32* %temp_24, align 4
  store i32 %17, i32* %16, align 4
  %18 = load i32, i32* %i_25, align 4
  %19 = add i32 %18, 1
  store i32 %19, i32* %i_25, align 4
  %20 = load i32, i32* %j_26, align 4
  %21 = sub i32 %20, 1
  store i32 %21, i32* %j_26, align 4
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
  %i_29 = alloca i32, align 4
  store i32 0, i32* %i_29, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %i_29, align 4
  %1 = load i32, i32* @n, align 4
  %2 = icmp slt i32 %0, %1
  br i1 %2, label %w_b0, label %w_n0
w_b0:
  %3 = load i32*, i32** %target_28, align 4
  %4 = load i32, i32* %i_29, align 4
  %5 = getelementptr i32, i32* %3, i32 %4
  %6 = load i32*, i32** %src_27, align 4
  %7 = load i32, i32* %i_29, align 4
  %8 = getelementptr i32, i32* %6, i32 %7
  %9 = load i32, i32* %8, align 4
  store i32 %9, i32* %5, align 4
  %10 = load i32, i32* %i_29, align 4
  %11 = add i32 %10, 1
  store i32 %11, i32* %i_29, align 4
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
  %sum_32 = alloca i32, align 4
  store i32 0, i32* %sum_32, align 4
  %i_33 = alloca i32, align 4
  store i32 0, i32* %i_33, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %i_33, align 4
  %1 = load i32, i32* @n, align 4
  %2 = icmp slt i32 %0, %1
  br i1 %2, label %w_b0, label %w_n0
w_b0:
  %3 = load i32, i32* %sum_32, align 4
  %4 = load i32*, i32** %arr_30, align 4
  %5 = load i32, i32* %i_33, align 4
  %6 = getelementptr i32, i32* %4, i32 %5
  %7 = load i32, i32* %6, align 4
  %8 = add i32 %3, %7
  store i32 %8, i32* %sum_32, align 4
  %9 = load i32, i32* %i_33, align 4
  %10 = load i32, i32* %stride_31, align 4
  %11 = srem i32 %9, %10
  %12 = load i32, i32* %stride_31, align 4
  %13 = sub i32 %12, 1
  %14 = icmp ne i32 %11, %13
  br i1 %14, label %if_t1, label %if_f1
if_t1:
  %15 = load i32*, i32** %arr_30, align 4
  %16 = load i32, i32* %i_33, align 4
  %17 = getelementptr i32, i32* %15, i32 %16
  store i32 0, i32* %17, align 4
  br label %if_n1
if_f1:
  %18 = load i32*, i32** %arr_30, align 4
  %19 = load i32, i32* %i_33, align 4
  %20 = getelementptr i32, i32* %18, i32 %19
  %21 = load i32, i32* %sum_32, align 4
  store i32 %21, i32* %20, align 4
  store i32 0, i32* %sum_32, align 4
  br label %if_n1
if_n1:
  %22 = load i32, i32* %i_33, align 4
  %23 = add i32 %22, 1
  store i32 %23, i32* %i_33, align 4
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
  %sum_36 = alloca i32, align 4
  %i_37 = alloca i32, align 4
  store i32 0, i32* %i_37, align 4
  store i32 0, i32* %sum_36, align 4
  %lastnum_38 = alloca i32, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %i_37, align 4
  %1 = load i32, i32* @n, align 4
  %2 = icmp slt i32 %0, %1
  br i1 %2, label %w_b0, label %w_n0
w_b0:
  %3 = load i32, i32* %i_37, align 4
  %4 = load i32, i32* %stride_35, align 4
  %5 = sub i32 %4, 1
  %6 = icmp slt i32 %3, %5
  br i1 %6, label %if_t1, label %if_f1
if_t1:
  %7 = load i32, i32* %sum_36, align 4
  %8 = load i32*, i32** %arr_34, align 4
  %9 = load i32, i32* %i_37, align 4
  %10 = getelementptr i32, i32* %8, i32 %9
  %11 = load i32, i32* %10, align 4
  %12 = add i32 %7, %11
  store i32 %12, i32* %sum_36, align 4
  br label %if_n1
if_f1:
  %13 = load i32, i32* %i_37, align 4
  %14 = load i32, i32* %stride_35, align 4
  %15 = sub i32 %14, 1
  %16 = icmp eq i32 %13, %15
  br i1 %16, label %if_t2, label %if_f2
if_t2:
  %17 = load i32*, i32** %arr_34, align 4
  %18 = getelementptr i32, i32* %17, i32 0
  %19 = load i32, i32* %18, align 4
  store i32 %19, i32* %lastnum_38, align 4
  %20 = load i32*, i32** %arr_34, align 4
  %21 = getelementptr i32, i32* %20, i32 0
  %22 = load i32, i32* %sum_36, align 4
  %23 = load i32, i32* %stride_35, align 4
  %24 = sdiv i32 %22, %23
  store i32 %24, i32* %21, align 4
  br label %if_n2
if_f2:
  %25 = load i32, i32* %sum_36, align 4
  %26 = load i32*, i32** %arr_34, align 4
  %27 = load i32, i32* %i_37, align 4
  %28 = getelementptr i32, i32* %26, i32 %27
  %29 = load i32, i32* %28, align 4
  %30 = add i32 %25, %29
  %31 = load i32, i32* %lastnum_38, align 4
  %32 = sub i32 %30, %31
  store i32 %32, i32* %sum_36, align 4
  %33 = load i32*, i32** %arr_34, align 4
  %34 = load i32, i32* %i_37, align 4
  %35 = load i32, i32* %stride_35, align 4
  %36 = sub i32 %34, %35
  %37 = add i32 %36, 1
  %38 = getelementptr i32, i32* %33, i32 %37
  %39 = load i32, i32* %38, align 4
  store i32 %39, i32* %lastnum_38, align 4
  %40 = load i32*, i32** %arr_34, align 4
  %41 = load i32, i32* %i_37, align 4
  %42 = load i32, i32* %stride_35, align 4
  %43 = sub i32 %41, %42
  %44 = add i32 %43, 1
  %45 = getelementptr i32, i32* %40, i32 %44
  %46 = load i32, i32* %sum_36, align 4
  %47 = load i32, i32* %stride_35, align 4
  %48 = sdiv i32 %46, %47
  store i32 %48, i32* %45, align 4
  br label %if_n2
if_n2:
  br label %if_n1
if_n1:
  %49 = load i32, i32* %i_37, align 4
  %50 = add i32 %49, 1
  store i32 %50, i32* %i_37, align 4
  br label %w_c0
w_n0:
  %51 = load i32, i32* @n, align 4
  %52 = load i32, i32* %stride_35, align 4
  %53 = sub i32 %51, %52
  %54 = add i32 %53, 1
  store i32 %54, i32* %i_37, align 4
  br label %w_c3
w_c3:
  %55 = load i32, i32* %i_37, align 4
  %56 = load i32, i32* @n, align 4
  %57 = icmp slt i32 %55, %56
  br i1 %57, label %w_b3, label %w_n3
w_b3:
  %58 = load i32*, i32** %arr_34, align 4
  %59 = load i32, i32* %i_37, align 4
  %60 = getelementptr i32, i32* %58, i32 %59
  store i32 0, i32* %60, align 4
  %61 = load i32, i32* %i_37, align 4
  %62 = add i32 %61, 1
  store i32 %62, i32* %i_37, align 4
  br label %w_c3
w_n3:
  ret i32 0
}

define i32 @main() {
entry:
  store i32 32, i32* @n, align 4
  %arr_39 = alloca [32 x i32], align 4
  %result_40 = alloca [32 x i32], align 4
  %0 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 0
  store i32 7, i32* %0, align 4
  %1 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 1
  store i32 23, i32* %1, align 4
  %2 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 2
  store i32 89, i32* %2, align 4
  %3 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 3
  store i32 26, i32* %3, align 4
  %4 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 4
  store i32 282, i32* %4, align 4
  %5 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 5
  store i32 254, i32* %5, align 4
  %6 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 6
  store i32 27, i32* %6, align 4
  %7 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 7
  store i32 5, i32* %7, align 4
  %8 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 8
  store i32 83, i32* %8, align 4
  %9 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 9
  store i32 273, i32* %9, align 4
  %10 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 10
  store i32 574, i32* %10, align 4
  %11 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 11
  store i32 905, i32* %11, align 4
  %12 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 12
  store i32 354, i32* %12, align 4
  %13 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 13
  store i32 657, i32* %13, align 4
  %14 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 14
  store i32 935, i32* %14, align 4
  %15 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 15
  store i32 264, i32* %15, align 4
  %16 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 16
  store i32 639, i32* %16, align 4
  %17 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 17
  store i32 459, i32* %17, align 4
  %18 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 18
  store i32 29, i32* %18, align 4
  %19 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 19
  store i32 68, i32* %19, align 4
  %20 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 20
  store i32 929, i32* %20, align 4
  %21 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 21
  store i32 756, i32* %21, align 4
  %22 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 22
  store i32 452, i32* %22, align 4
  %23 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 23
  store i32 279, i32* %23, align 4
  %24 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 24
  store i32 58, i32* %24, align 4
  %25 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 25
  store i32 87, i32* %25, align 4
  %26 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 26
  store i32 96, i32* %26, align 4
  %27 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 27
  store i32 36, i32* %27, align 4
  %28 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 28
  store i32 39, i32* %28, align 4
  %29 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 29
  store i32 28, i32* %29, align 4
  %30 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 30
  store i32 1, i32* %30, align 4
  %31 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 31
  store i32 290, i32* %31, align 4
  %t_41 = alloca i32, align 4
  %32 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 0
  %33 = getelementptr [32 x i32], [32 x i32]* %result_40, i32 0, i32 0
  %34 = call i32 @arrCopy(i32* %32, i32* %33)
  store i32 %34, i32* %t_41, align 4
  %35 = getelementptr [32 x i32], [32 x i32]* %result_40, i32 0, i32 0
  %36 = call i32 @revert(i32* %35)
  store i32 %36, i32* %t_41, align 4
  %i_42 = alloca i32, align 4
  store i32 0, i32* %i_42, align 4
  br label %w_c0
w_c0:
  %37 = load i32, i32* %i_42, align 4
  %38 = icmp slt i32 %37, 32
  br i1 %38, label %w_b0, label %w_n0
w_b0:
  %39 = load i32, i32* %i_42, align 4
  %40 = getelementptr [32 x i32], [32 x i32]* %result_40, i32 0, i32 %39
  %41 = load i32, i32* %40, align 4
  store i32 %41, i32* %t_41, align 4
  %42 = load i32, i32* %t_41, align 4
  call void @putint(i32 %42)
  %43 = load i32, i32* %i_42, align 4
  %44 = add i32 %43, 1
  store i32 %44, i32* %i_42, align 4
  br label %w_c0
w_n0:
  %45 = getelementptr [32 x i32], [32 x i32]* %result_40, i32 0, i32 0
  %46 = call i32 @bubblesort(i32* %45)
  store i32 %46, i32* %t_41, align 4
  store i32 0, i32* %i_42, align 4
  br label %w_c1
w_c1:
  %47 = load i32, i32* %i_42, align 4
  %48 = icmp slt i32 %47, 32
  br i1 %48, label %w_b1, label %w_n1
w_b1:
  %49 = load i32, i32* %i_42, align 4
  %50 = getelementptr [32 x i32], [32 x i32]* %result_40, i32 0, i32 %49
  %51 = load i32, i32* %50, align 4
  store i32 %51, i32* %t_41, align 4
  %52 = load i32, i32* %t_41, align 4
  call void @putint(i32 %52)
  %53 = load i32, i32* %i_42, align 4
  %54 = add i32 %53, 1
  store i32 %54, i32* %i_42, align 4
  br label %w_c1
w_n1:
  %55 = getelementptr [32 x i32], [32 x i32]* %result_40, i32 0, i32 0
  %56 = call i32 @getMid(i32* %55)
  store i32 %56, i32* %t_41, align 4
  %57 = load i32, i32* %t_41, align 4
  call void @putint(i32 %57)
  %58 = getelementptr [32 x i32], [32 x i32]* %result_40, i32 0, i32 0
  %59 = call i32 @getMost(i32* %58)
  store i32 %59, i32* %t_41, align 4
  %60 = load i32, i32* %t_41, align 4
  call void @putint(i32 %60)
  %61 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 0
  %62 = getelementptr [32 x i32], [32 x i32]* %result_40, i32 0, i32 0
  %63 = call i32 @arrCopy(i32* %61, i32* %62)
  store i32 %63, i32* %t_41, align 4
  %64 = getelementptr [32 x i32], [32 x i32]* %result_40, i32 0, i32 0
  %65 = call i32 @bubblesort(i32* %64)
  store i32 %65, i32* %t_41, align 4
  store i32 0, i32* %i_42, align 4
  br label %w_c2
w_c2:
  %66 = load i32, i32* %i_42, align 4
  %67 = icmp slt i32 %66, 32
  br i1 %67, label %w_b2, label %w_n2
w_b2:
  %68 = load i32, i32* %i_42, align 4
  %69 = getelementptr [32 x i32], [32 x i32]* %result_40, i32 0, i32 %68
  %70 = load i32, i32* %69, align 4
  store i32 %70, i32* %t_41, align 4
  %71 = load i32, i32* %t_41, align 4
  call void @putint(i32 %71)
  %72 = load i32, i32* %i_42, align 4
  %73 = add i32 %72, 1
  store i32 %73, i32* %i_42, align 4
  br label %w_c2
w_n2:
  %74 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 0
  %75 = getelementptr [32 x i32], [32 x i32]* %result_40, i32 0, i32 0
  %76 = call i32 @arrCopy(i32* %74, i32* %75)
  store i32 %76, i32* %t_41, align 4
  %77 = getelementptr [32 x i32], [32 x i32]* %result_40, i32 0, i32 0
  %78 = call i32 @insertsort(i32* %77)
  store i32 %78, i32* %t_41, align 4
  store i32 0, i32* %i_42, align 4
  br label %w_c3
w_c3:
  %79 = load i32, i32* %i_42, align 4
  %80 = icmp slt i32 %79, 32
  br i1 %80, label %w_b3, label %w_n3
w_b3:
  %81 = load i32, i32* %i_42, align 4
  %82 = getelementptr [32 x i32], [32 x i32]* %result_40, i32 0, i32 %81
  %83 = load i32, i32* %82, align 4
  store i32 %83, i32* %t_41, align 4
  %84 = load i32, i32* %t_41, align 4
  call void @putint(i32 %84)
  %85 = load i32, i32* %i_42, align 4
  %86 = add i32 %85, 1
  store i32 %86, i32* %i_42, align 4
  br label %w_c3
w_n3:
  %87 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 0
  %88 = getelementptr [32 x i32], [32 x i32]* %result_40, i32 0, i32 0
  %89 = call i32 @arrCopy(i32* %87, i32* %88)
  store i32 %89, i32* %t_41, align 4
  store i32 0, i32* %i_42, align 4
  store i32 31, i32* %t_41, align 4
  %90 = getelementptr [32 x i32], [32 x i32]* %result_40, i32 0, i32 0
  %91 = load i32, i32* %i_42, align 4
  %92 = load i32, i32* %t_41, align 4
  %93 = call i32 @QuickSort(i32* %90, i32 %91, i32 %92)
  store i32 %93, i32* %t_41, align 4
  br label %w_c4
w_c4:
  %94 = load i32, i32* %i_42, align 4
  %95 = icmp slt i32 %94, 32
  br i1 %95, label %w_b4, label %w_n4
w_b4:
  %96 = load i32, i32* %i_42, align 4
  %97 = getelementptr [32 x i32], [32 x i32]* %result_40, i32 0, i32 %96
  %98 = load i32, i32* %97, align 4
  store i32 %98, i32* %t_41, align 4
  %99 = load i32, i32* %t_41, align 4
  call void @putint(i32 %99)
  %100 = load i32, i32* %i_42, align 4
  %101 = add i32 %100, 1
  store i32 %101, i32* %i_42, align 4
  br label %w_c4
w_n4:
  %102 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 0
  %103 = getelementptr [32 x i32], [32 x i32]* %result_40, i32 0, i32 0
  %104 = call i32 @arrCopy(i32* %102, i32* %103)
  store i32 %104, i32* %t_41, align 4
  %105 = getelementptr [32 x i32], [32 x i32]* %result_40, i32 0, i32 0
  %106 = call i32 @calSum(i32* %105, i32 4)
  store i32 %106, i32* %t_41, align 4
  store i32 0, i32* %i_42, align 4
  br label %w_c5
w_c5:
  %107 = load i32, i32* %i_42, align 4
  %108 = icmp slt i32 %107, 32
  br i1 %108, label %w_b5, label %w_n5
w_b5:
  %109 = load i32, i32* %i_42, align 4
  %110 = getelementptr [32 x i32], [32 x i32]* %result_40, i32 0, i32 %109
  %111 = load i32, i32* %110, align 4
  store i32 %111, i32* %t_41, align 4
  %112 = load i32, i32* %t_41, align 4
  call void @putint(i32 %112)
  %113 = load i32, i32* %i_42, align 4
  %114 = add i32 %113, 1
  store i32 %114, i32* %i_42, align 4
  br label %w_c5
w_n5:
  %115 = getelementptr [32 x i32], [32 x i32]* %arr_39, i32 0, i32 0
  %116 = getelementptr [32 x i32], [32 x i32]* %result_40, i32 0, i32 0
  %117 = call i32 @arrCopy(i32* %115, i32* %116)
  store i32 %117, i32* %t_41, align 4
  %118 = getelementptr [32 x i32], [32 x i32]* %result_40, i32 0, i32 0
  %119 = call i32 @avgPooling(i32* %118, i32 3)
  store i32 %119, i32* %t_41, align 4
  store i32 0, i32* %i_42, align 4
  br label %w_c6
w_c6:
  %120 = load i32, i32* %i_42, align 4
  %121 = icmp slt i32 %120, 32
  br i1 %121, label %w_b6, label %w_n6
w_b6:
  %122 = load i32, i32* %i_42, align 4
  %123 = getelementptr [32 x i32], [32 x i32]* %result_40, i32 0, i32 %122
  %124 = load i32, i32* %123, align 4
  store i32 %124, i32* %t_41, align 4
  %125 = load i32, i32* %t_41, align 4
  call void @putint(i32 %125)
  %126 = load i32, i32* %i_42, align 4
  %127 = add i32 %126, 1
  store i32 %127, i32* %i_42, align 4
  br label %w_c6
w_n6:
  ret i32 0
}

declare void @putint(i32)

