; ModuleID = 'module'
source_filename = "module"

define i32 @MAX(i32 %arg0, i32 %arg1) {
entry:
  %a_0 = alloca i32, align 4
  store i32 %arg0, i32* %a_0, align 4
  %b_1 = alloca i32, align 4
  store i32 %arg1, i32* %b_1, align 4
  %0 = load i32, i32* %a_0, align 4
  %1 = load i32, i32* %b_1, align 4
  %2 = icmp eq i32 %0, %1
  br i1 %2, label %if_t0, label %if_f0
if_t0:
  %3 = load i32, i32* %a_0, align 4
  ret i32 %3
if_f0:
  %4 = load i32, i32* %a_0, align 4
  %5 = load i32, i32* %b_1, align 4
  %6 = icmp sgt i32 %4, %5
  br i1 %6, label %if_t1, label %if_f1
if_t1:
  %7 = load i32, i32* %a_0, align 4
  ret i32 %7
if_f1:
  %8 = load i32, i32* %b_1, align 4
  ret i32 %8
if_n1:
  br label %if_n0
if_n0:
  ret i32 0
}

define i32 @max_sum_nonadjacent(i32* %arg0, i32 %arg1) {
entry:
  %arr_2 = alloca i32*, align 4
  store i32* %arg0, i32** %arr_2, align 4
  %n_3 = alloca i32, align 4
  store i32 %arg1, i32* %n_3, align 4
  %var_4 = alloca [16 x i32], align 4
  %0 = getelementptr [16 x i32], [16 x i32]* %var_4, i32 0, i32 0
  store i32 0, i32* %0, align 4
  %1 = getelementptr [16 x i32], [16 x i32]* %var_4, i32 0, i32 1
  store i32 0, i32* %1, align 4
  %2 = getelementptr [16 x i32], [16 x i32]* %var_4, i32 0, i32 2
  store i32 0, i32* %2, align 4
  %3 = getelementptr [16 x i32], [16 x i32]* %var_4, i32 0, i32 3
  store i32 0, i32* %3, align 4
  %4 = getelementptr [16 x i32], [16 x i32]* %var_4, i32 0, i32 4
  store i32 0, i32* %4, align 4
  %5 = getelementptr [16 x i32], [16 x i32]* %var_4, i32 0, i32 5
  store i32 0, i32* %5, align 4
  %6 = getelementptr [16 x i32], [16 x i32]* %var_4, i32 0, i32 6
  store i32 0, i32* %6, align 4
  %7 = getelementptr [16 x i32], [16 x i32]* %var_4, i32 0, i32 7
  store i32 0, i32* %7, align 4
  %8 = getelementptr [16 x i32], [16 x i32]* %var_4, i32 0, i32 8
  store i32 0, i32* %8, align 4
  %9 = getelementptr [16 x i32], [16 x i32]* %var_4, i32 0, i32 9
  store i32 0, i32* %9, align 4
  %10 = getelementptr [16 x i32], [16 x i32]* %var_4, i32 0, i32 10
  store i32 0, i32* %10, align 4
  %11 = getelementptr [16 x i32], [16 x i32]* %var_4, i32 0, i32 11
  store i32 0, i32* %11, align 4
  %12 = getelementptr [16 x i32], [16 x i32]* %var_4, i32 0, i32 12
  store i32 0, i32* %12, align 4
  %13 = getelementptr [16 x i32], [16 x i32]* %var_4, i32 0, i32 13
  store i32 0, i32* %13, align 4
  %14 = getelementptr [16 x i32], [16 x i32]* %var_4, i32 0, i32 14
  store i32 0, i32* %14, align 4
  %15 = getelementptr [16 x i32], [16 x i32]* %var_4, i32 0, i32 15
  store i32 0, i32* %15, align 4
  %16 = getelementptr [16 x i32], [16 x i32]* %var_4, i32 0, i32 0
  %17 = load i32, i32* %16, align 4
  %18 = load i32*, i32** %arr_2, align 4
  %19 = getelementptr i32, i32* %18, i32 0
  %20 = load i32, i32* %19, align 4
  store i32 %20, i32* %16, align 4
  %21 = getelementptr [16 x i32], [16 x i32]* %var_4, i32 0, i32 1
  %22 = load i32, i32* %21, align 4
  %23 = load i32*, i32** %arr_2, align 4
  %24 = getelementptr i32, i32* %23, i32 0
  %25 = load i32, i32* %24, align 4
  %26 = load i32*, i32** %arr_2, align 4
  %27 = getelementptr i32, i32* %26, i32 1
  %28 = load i32, i32* %27, align 4
  %29 = call i32 @MAX(i32 %25, i32 %28)
  store i32 %29, i32* %21, align 4
  %var_5 = alloca i32, align 4
  store i32 2, i32* %var_5, align 4
  br label %w_c0
w_c0:
  %30 = load i32, i32* %var_5, align 4
  %31 = load i32, i32* %n_3, align 4
  %32 = icmp slt i32 %30, %31
  br i1 %32, label %w_b0, label %w_n0
w_b0:
  %33 = load i32, i32* %var_5, align 4
  %34 = getelementptr [16 x i32], [16 x i32]* %var_4, i32 0, i32 %33
  %35 = load i32, i32* %34, align 4
  %36 = load i32, i32* %var_5, align 4
  %37 = sub i32 %36, 2
  %38 = getelementptr [16 x i32], [16 x i32]* %var_4, i32 0, i32 %37
  %39 = load i32, i32* %38, align 4
  %40 = load i32*, i32** %arr_2, align 4
  %41 = load i32, i32* %var_5, align 4
  %42 = getelementptr i32, i32* %40, i32 %41
  %43 = load i32, i32* %42, align 4
  %44 = add i32 %39, %43
  %45 = load i32, i32* %var_5, align 4
  %46 = sub i32 %45, 1
  %47 = getelementptr [16 x i32], [16 x i32]* %var_4, i32 0, i32 %46
  %48 = load i32, i32* %47, align 4
  %49 = call i32 @MAX(i32 %44, i32 %48)
  store i32 %49, i32* %34, align 4
  %50 = load i32, i32* %var_5, align 4
  %51 = load i32, i32* %var_5, align 4
  %52 = add i32 %51, 1
  store i32 %52, i32* %var_5, align 4
  br label %w_c0
w_n0:
  %53 = load i32, i32* %n_3, align 4
  %54 = sub i32 %53, 1
  %55 = getelementptr [16 x i32], [16 x i32]* %var_4, i32 0, i32 %54
  %56 = load i32, i32* %55, align 4
  ret i32 %56
}

define i32 @longest_common_subseq(i32* %arg0, i32 %arg1, i32* %arg2, i32 %arg3) {
entry:
  %arr1_6 = alloca i32*, align 4
  store i32* %arg0, i32** %arr1_6, align 4
  %len1_7 = alloca i32, align 4
  store i32 %arg1, i32* %len1_7, align 4
  %arr2_8 = alloca i32*, align 4
  store i32* %arg2, i32** %arr2_8, align 4
  %len2_9 = alloca i32, align 4
  store i32 %arg3, i32* %len2_9, align 4
  %var_10 = alloca [16 x [16 x i32]], align 4
  %init_i_11 = alloca i32, align 4
  store i32 0, i32* %init_i_11, align 4
  br label %init_cond_0
init_cond_0:
  %0 = load i32, i32* %init_i_11, align 4
  %1 = icmp slt i32 %0, 256
  br i1 %1, label %init_body_0, label %init_end_0
init_body_0:
  %2 = load i32, i32* %init_i_11, align 4
  %3 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %var_10, i32 0, i32 0, i32 0
  %4 = getelementptr i32, i32* %3, i32 %2
  store i32 0, i32* %4, align 4
  %5 = add i32 %2, 1
  store i32 %5, i32* %init_i_11, align 4
  br label %init_cond_0
init_end_0:
  %var_12 = alloca i32, align 4
  %var_13 = alloca i32, align 4
  %6 = load i32, i32* %var_12, align 4
  store i32 1, i32* %var_12, align 4
  br label %w_c1
w_c1:
  %7 = load i32, i32* %var_12, align 4
  %8 = load i32, i32* %len1_7, align 4
  %9 = icmp sle i32 %7, %8
  br i1 %9, label %w_b1, label %w_n1
w_b1:
  %10 = load i32, i32* %var_13, align 4
  store i32 1, i32* %var_13, align 4
  br label %w_c2
w_c2:
  %11 = load i32, i32* %var_13, align 4
  %12 = load i32, i32* %len2_9, align 4
  %13 = icmp sle i32 %11, %12
  br i1 %13, label %w_b2, label %w_n2
w_b2:
  %14 = load i32*, i32** %arr1_6, align 4
  %15 = load i32, i32* %var_12, align 4
  %16 = sub i32 %15, 1
  %17 = getelementptr i32, i32* %14, i32 %16
  %18 = load i32, i32* %17, align 4
  %19 = load i32*, i32** %arr2_8, align 4
  %20 = load i32, i32* %var_13, align 4
  %21 = sub i32 %20, 1
  %22 = getelementptr i32, i32* %19, i32 %21
  %23 = load i32, i32* %22, align 4
  %24 = icmp eq i32 %18, %23
  br i1 %24, label %if_t3, label %if_f3
if_t3:
  %25 = load i32, i32* %var_12, align 4
  %26 = load i32, i32* %var_13, align 4
  %27 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %var_10, i32 0, i32 %25, i32 %26
  %28 = load i32, i32* %27, align 4
  %29 = load i32, i32* %var_12, align 4
  %30 = sub i32 %29, 1
  %31 = load i32, i32* %var_13, align 4
  %32 = sub i32 %31, 1
  %33 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %var_10, i32 0, i32 %30, i32 %32
  %34 = load i32, i32* %33, align 4
  %35 = add i32 %34, 1
  store i32 %35, i32* %27, align 4
  br label %if_n3
if_f3:
  %36 = load i32, i32* %var_12, align 4
  %37 = load i32, i32* %var_13, align 4
  %38 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %var_10, i32 0, i32 %36, i32 %37
  %39 = load i32, i32* %38, align 4
  %40 = load i32, i32* %var_12, align 4
  %41 = sub i32 %40, 1
  %42 = load i32, i32* %var_13, align 4
  %43 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %var_10, i32 0, i32 %41, i32 %42
  %44 = load i32, i32* %43, align 4
  %45 = load i32, i32* %var_12, align 4
  %46 = load i32, i32* %var_13, align 4
  %47 = sub i32 %46, 1
  %48 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %var_10, i32 0, i32 %45, i32 %47
  %49 = load i32, i32* %48, align 4
  %50 = call i32 @MAX(i32 %44, i32 %49)
  store i32 %50, i32* %38, align 4
  br label %if_n3
if_n3:
  %51 = load i32, i32* %var_13, align 4
  %52 = load i32, i32* %var_13, align 4
  %53 = add i32 %52, 1
  store i32 %53, i32* %var_13, align 4
  br label %w_c2
w_n2:
  %54 = load i32, i32* %var_12, align 4
  %55 = load i32, i32* %var_12, align 4
  %56 = add i32 %55, 1
  store i32 %56, i32* %var_12, align 4
  br label %w_c1
w_n1:
  %57 = load i32, i32* %len1_7, align 4
  %58 = load i32, i32* %len2_9, align 4
  %59 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %var_10, i32 0, i32 %57, i32 %58
  %60 = load i32, i32* %59, align 4
  ret i32 %60
}

define i32 @main() {
entry:
  %var_14 = alloca [15 x i32], align 4
  %0 = getelementptr [15 x i32], [15 x i32]* %var_14, i32 0, i32 0
  store i32 8, i32* %0, align 4
  %1 = getelementptr [15 x i32], [15 x i32]* %var_14, i32 0, i32 1
  store i32 7, i32* %1, align 4
  %2 = getelementptr [15 x i32], [15 x i32]* %var_14, i32 0, i32 2
  store i32 4, i32* %2, align 4
  %3 = getelementptr [15 x i32], [15 x i32]* %var_14, i32 0, i32 3
  store i32 1, i32* %3, align 4
  %4 = getelementptr [15 x i32], [15 x i32]* %var_14, i32 0, i32 4
  store i32 2, i32* %4, align 4
  %5 = getelementptr [15 x i32], [15 x i32]* %var_14, i32 0, i32 5
  store i32 7, i32* %5, align 4
  %6 = getelementptr [15 x i32], [15 x i32]* %var_14, i32 0, i32 6
  store i32 0, i32* %6, align 4
  %7 = getelementptr [15 x i32], [15 x i32]* %var_14, i32 0, i32 7
  store i32 1, i32* %7, align 4
  %8 = getelementptr [15 x i32], [15 x i32]* %var_14, i32 0, i32 8
  store i32 9, i32* %8, align 4
  %9 = getelementptr [15 x i32], [15 x i32]* %var_14, i32 0, i32 9
  store i32 3, i32* %9, align 4
  %10 = getelementptr [15 x i32], [15 x i32]* %var_14, i32 0, i32 10
  store i32 4, i32* %10, align 4
  %11 = getelementptr [15 x i32], [15 x i32]* %var_14, i32 0, i32 11
  store i32 8, i32* %11, align 4
  %12 = getelementptr [15 x i32], [15 x i32]* %var_14, i32 0, i32 12
  store i32 3, i32* %12, align 4
  %13 = getelementptr [15 x i32], [15 x i32]* %var_14, i32 0, i32 13
  store i32 7, i32* %13, align 4
  %14 = getelementptr [15 x i32], [15 x i32]* %var_14, i32 0, i32 14
  store i32 0, i32* %14, align 4
  %var_15 = alloca [13 x i32], align 4
  %15 = getelementptr [13 x i32], [13 x i32]* %var_15, i32 0, i32 0
  store i32 3, i32* %15, align 4
  %16 = getelementptr [13 x i32], [13 x i32]* %var_15, i32 0, i32 1
  store i32 9, i32* %16, align 4
  %17 = getelementptr [13 x i32], [13 x i32]* %var_15, i32 0, i32 2
  store i32 7, i32* %17, align 4
  %18 = getelementptr [13 x i32], [13 x i32]* %var_15, i32 0, i32 3
  store i32 1, i32* %18, align 4
  %19 = getelementptr [13 x i32], [13 x i32]* %var_15, i32 0, i32 4
  store i32 4, i32* %19, align 4
  %20 = getelementptr [13 x i32], [13 x i32]* %var_15, i32 0, i32 5
  store i32 2, i32* %20, align 4
  %21 = getelementptr [13 x i32], [13 x i32]* %var_15, i32 0, i32 6
  store i32 4, i32* %21, align 4
  %22 = getelementptr [13 x i32], [13 x i32]* %var_15, i32 0, i32 7
  store i32 3, i32* %22, align 4
  %23 = getelementptr [13 x i32], [13 x i32]* %var_15, i32 0, i32 8
  store i32 6, i32* %23, align 4
  %24 = getelementptr [13 x i32], [13 x i32]* %var_15, i32 0, i32 9
  store i32 8, i32* %24, align 4
  %25 = getelementptr [13 x i32], [13 x i32]* %var_15, i32 0, i32 10
  store i32 0, i32* %25, align 4
  %26 = getelementptr [13 x i32], [13 x i32]* %var_15, i32 0, i32 11
  store i32 1, i32* %26, align 4
  %27 = getelementptr [13 x i32], [13 x i32]* %var_15, i32 0, i32 12
  store i32 5, i32* %27, align 4
  %var_16 = alloca i32, align 4
  %var_17 = alloca i32, align 4
  %28 = getelementptr [15 x i32], [15 x i32]* %var_14, i32 0, i32 0
  %29 = call i32 @max_sum_nonadjacent(i32* %28, i32 15)
  call void @putint(i32 %29)
  call void @putch(i32 10)
  %30 = getelementptr [15 x i32], [15 x i32]* %var_14, i32 0, i32 0
  %31 = getelementptr [13 x i32], [13 x i32]* %var_15, i32 0, i32 0
  %32 = call i32 @longest_common_subseq(i32* %30, i32 15, i32* %31, i32 13)
  call void @putint(i32 %32)
  call void @putch(i32 10)
  ret i32 0
}

declare void @putint(i32)

declare void @putch(i32)

