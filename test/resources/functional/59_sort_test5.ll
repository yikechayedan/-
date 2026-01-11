; ModuleID = 'moudle'
source_filename = "moudle"

@n = global i32 zeroinitializer, align 4

define i32 @swap(i32* %arg0, i32 %arg1, i32 %arg2) {
entry:
  %array_0 = alloca i32*, align 4
  store i32* %arg0, i32** %array_0, align 4
  %i_1 = alloca i32, align 4
  store i32 %arg1, i32* %i_1, align 4
  %j_2 = alloca i32, align 4
  store i32 %arg2, i32* %j_2, align 4
  %temp_3 = alloca i32, align 4
  %0 = load i32*, i32** %array_0, align 4
  %1 = load i32, i32* %i_1, align 4
  %2 = getelementptr i32, i32* %0, i32 %1
  %3 = load i32, i32* %2, align 4
  store i32 %3, i32* %temp_3, align 4
  %4 = load i32*, i32** %array_0, align 4
  %5 = load i32, i32* %i_1, align 4
  %6 = getelementptr i32, i32* %4, i32 %5
  %7 = load i32*, i32** %array_0, align 4
  %8 = load i32, i32* %j_2, align 4
  %9 = getelementptr i32, i32* %7, i32 %8
  %10 = load i32, i32* %9, align 4
  store i32 %10, i32* %6, align 4
  %11 = load i32*, i32** %array_0, align 4
  %12 = load i32, i32* %j_2, align 4
  %13 = getelementptr i32, i32* %11, i32 %12
  %14 = load i32, i32* %temp_3, align 4
  store i32 %14, i32* %13, align 4
  ret i32 0
}

define i32 @heap_ajust(i32* %arg0, i32 %arg1, i32 %arg2) {
entry:
  %arr_4 = alloca i32*, align 4
  store i32* %arg0, i32** %arr_4, align 4
  %start_5 = alloca i32, align 4
  store i32 %arg1, i32* %start_5, align 4
  %end_6 = alloca i32, align 4
  store i32 %arg2, i32* %end_6, align 4
  %dad_7 = alloca i32, align 4
  %0 = load i32, i32* %start_5, align 4
  store i32 %0, i32* %dad_7, align 4
  %son_8 = alloca i32, align 4
  %1 = load i32, i32* %dad_7, align 4
  %2 = mul i32 %1, 2
  %3 = add i32 %2, 1
  store i32 %3, i32* %son_8, align 4
  br label %w_c0
w_c0:
  %4 = load i32, i32* %son_8, align 4
  %5 = load i32, i32* %end_6, align 4
  %6 = add i32 %5, 1
  %7 = icmp slt i32 %4, %6
  br i1 %7, label %w_b0, label %w_n0
w_b0:
  %8 = load i32, i32* %son_8, align 4
  %9 = load i32, i32* %end_6, align 4
  %10 = icmp slt i32 %8, %9
  br i1 %10, label %and_next_2, label %if_n1
and_next_2:
  %11 = load i32*, i32** %arr_4, align 4
  %12 = load i32, i32* %son_8, align 4
  %13 = getelementptr i32, i32* %11, i32 %12
  %14 = load i32, i32* %13, align 4
  %15 = load i32*, i32** %arr_4, align 4
  %16 = load i32, i32* %son_8, align 4
  %17 = add i32 %16, 1
  %18 = getelementptr i32, i32* %15, i32 %17
  %19 = load i32, i32* %18, align 4
  %20 = icmp slt i32 %14, %19
  br i1 %20, label %if_t1, label %if_n1
if_t1:
  %21 = load i32, i32* %son_8, align 4
  %22 = add i32 %21, 1
  store i32 %22, i32* %son_8, align 4
  br label %if_n1
if_n1:
  %23 = load i32*, i32** %arr_4, align 4
  %24 = load i32, i32* %dad_7, align 4
  %25 = getelementptr i32, i32* %23, i32 %24
  %26 = load i32, i32* %25, align 4
  %27 = load i32*, i32** %arr_4, align 4
  %28 = load i32, i32* %son_8, align 4
  %29 = getelementptr i32, i32* %27, i32 %28
  %30 = load i32, i32* %29, align 4
  %31 = icmp sgt i32 %26, %30
  br i1 %31, label %if_t3, label %if_f3
if_t3:
  ret i32 0
if_f3:
  %32 = load i32*, i32** %arr_4, align 4
  %33 = load i32, i32* %dad_7, align 4
  %34 = load i32, i32* %son_8, align 4
  %35 = call i32 @swap(i32* %32, i32 %33, i32 %34)
  store i32 %35, i32* %dad_7, align 4
  %36 = load i32, i32* %son_8, align 4
  store i32 %36, i32* %dad_7, align 4
  %37 = load i32, i32* %dad_7, align 4
  %38 = mul i32 %37, 2
  %39 = add i32 %38, 1
  store i32 %39, i32* %son_8, align 4
  br label %if_n3
if_n3:
  br label %w_c0
w_n0:
  ret i32 0
}

define i32 @heap_sort(i32* %arg0, i32 %arg1) {
entry:
  %arr_9 = alloca i32*, align 4
  store i32* %arg0, i32** %arr_9, align 4
  %len_10 = alloca i32, align 4
  store i32 %arg1, i32* %len_10, align 4
  %i_11 = alloca i32, align 4
  %tmp_12 = alloca i32, align 4
  %0 = load i32, i32* %len_10, align 4
  %1 = sdiv i32 %0, 2
  %2 = sub i32 %1, 1
  store i32 %2, i32* %i_11, align 4
  br label %w_c0
w_c0:
  %3 = load i32, i32* %i_11, align 4
  %4 = sub i32 0, 1
  %5 = icmp sgt i32 %3, %4
  br i1 %5, label %w_b0, label %w_n0
w_b0:
  %6 = load i32, i32* %len_10, align 4
  %7 = sub i32 %6, 1
  store i32 %7, i32* %tmp_12, align 4
  %8 = load i32*, i32** %arr_9, align 4
  %9 = load i32, i32* %i_11, align 4
  %10 = load i32, i32* %tmp_12, align 4
  %11 = call i32 @heap_ajust(i32* %8, i32 %9, i32 %10)
  store i32 %11, i32* %tmp_12, align 4
  %12 = load i32, i32* %i_11, align 4
  %13 = sub i32 %12, 1
  store i32 %13, i32* %i_11, align 4
  br label %w_c0
w_n0:
  %14 = load i32, i32* %len_10, align 4
  %15 = sub i32 %14, 1
  store i32 %15, i32* %i_11, align 4
  br label %w_c1
w_c1:
  %16 = load i32, i32* %i_11, align 4
  %17 = icmp sgt i32 %16, 0
  br i1 %17, label %w_b1, label %w_n1
w_b1:
  %tmp0_13 = alloca i32, align 4
  store i32 0, i32* %tmp0_13, align 4
  %18 = load i32*, i32** %arr_9, align 4
  %19 = load i32, i32* %tmp0_13, align 4
  %20 = load i32, i32* %i_11, align 4
  %21 = call i32 @swap(i32* %18, i32 %19, i32 %20)
  store i32 %21, i32* %tmp_12, align 4
  %22 = load i32, i32* %i_11, align 4
  %23 = sub i32 %22, 1
  store i32 %23, i32* %tmp_12, align 4
  %24 = load i32*, i32** %arr_9, align 4
  %25 = load i32, i32* %tmp0_13, align 4
  %26 = load i32, i32* %tmp_12, align 4
  %27 = call i32 @heap_ajust(i32* %24, i32 %25, i32 %26)
  store i32 %27, i32* %tmp_12, align 4
  %28 = load i32, i32* %i_11, align 4
  %29 = sub i32 %28, 1
  store i32 %29, i32* %i_11, align 4
  br label %w_c1
w_n1:
  ret i32 0
}

define i32 @main() {
entry:
  store i32 10, i32* @n, align 4
  %a_14 = alloca [10 x i32], align 4
  %0 = getelementptr [10 x i32], [10 x i32]* %a_14, i32 0, i32 0
  store i32 4, i32* %0, align 4
  %1 = getelementptr [10 x i32], [10 x i32]* %a_14, i32 0, i32 1
  store i32 3, i32* %1, align 4
  %2 = getelementptr [10 x i32], [10 x i32]* %a_14, i32 0, i32 2
  store i32 9, i32* %2, align 4
  %3 = getelementptr [10 x i32], [10 x i32]* %a_14, i32 0, i32 3
  store i32 2, i32* %3, align 4
  %4 = getelementptr [10 x i32], [10 x i32]* %a_14, i32 0, i32 4
  store i32 0, i32* %4, align 4
  %5 = getelementptr [10 x i32], [10 x i32]* %a_14, i32 0, i32 5
  store i32 1, i32* %5, align 4
  %6 = getelementptr [10 x i32], [10 x i32]* %a_14, i32 0, i32 6
  store i32 6, i32* %6, align 4
  %7 = getelementptr [10 x i32], [10 x i32]* %a_14, i32 0, i32 7
  store i32 5, i32* %7, align 4
  %8 = getelementptr [10 x i32], [10 x i32]* %a_14, i32 0, i32 8
  store i32 7, i32* %8, align 4
  %9 = getelementptr [10 x i32], [10 x i32]* %a_14, i32 0, i32 9
  store i32 8, i32* %9, align 4
  %i_15 = alloca i32, align 4
  store i32 0, i32* %i_15, align 4
  %10 = getelementptr [10 x i32], [10 x i32]* %a_14, i32 0, i32 0
  %11 = load i32, i32* @n, align 4
  %12 = call i32 @heap_sort(i32* %10, i32 %11)
  store i32 %12, i32* %i_15, align 4
  br label %w_c0
w_c0:
  %13 = load i32, i32* %i_15, align 4
  %14 = load i32, i32* @n, align 4
  %15 = icmp slt i32 %13, %14
  br i1 %15, label %w_b0, label %w_n0
w_b0:
  %tmp_16 = alloca i32, align 4
  %16 = load i32, i32* %i_15, align 4
  %17 = getelementptr [10 x i32], [10 x i32]* %a_14, i32 0, i32 %16
  %18 = load i32, i32* %17, align 4
  store i32 %18, i32* %tmp_16, align 4
  %19 = load i32, i32* %tmp_16, align 4
  call void @putint(i32 %19)
  store i32 10, i32* %tmp_16, align 4
  %20 = load i32, i32* %tmp_16, align 4
  call void @putch(i32 %20)
  %21 = load i32, i32* %i_15, align 4
  %22 = add i32 %21, 1
  store i32 %22, i32* %i_15, align 4
  br label %w_c0
w_n0:
  ret i32 0
}

declare void @putint(i32)

declare void @putch(i32)

