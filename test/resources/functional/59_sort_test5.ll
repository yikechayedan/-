; ModuleID = 'module'
source_filename = "module"

@n = global i32 zeroinitializer, align 4

define i32 @swap(i32* %arg0, i32 %arg1, i32 %arg2) {
entry:
  %array_0 = alloca i32*, align 4
  store i32* %arg0, i32** %array_0, align 4
  %i_1 = alloca i32, align 4
  store i32 %arg1, i32* %i_1, align 4
  %j_2 = alloca i32, align 4
  store i32 %arg2, i32* %j_2, align 4
  %var_3 = alloca i32, align 4
  %0 = load i32, i32* %var_3, align 4
  %1 = load i32*, i32** %array_0, align 4
  %2 = load i32, i32* %i_1, align 4
  %3 = getelementptr i32, i32* %1, i32 %2
  %4 = load i32, i32* %3, align 4
  store i32 %4, i32* %var_3, align 4
  %5 = load i32*, i32** %array_0, align 4
  %6 = load i32, i32* %i_1, align 4
  %7 = getelementptr i32, i32* %5, i32 %6
  %8 = load i32, i32* %7, align 4
  %9 = load i32*, i32** %array_0, align 4
  %10 = load i32, i32* %j_2, align 4
  %11 = getelementptr i32, i32* %9, i32 %10
  %12 = load i32, i32* %11, align 4
  store i32 %12, i32* %7, align 4
  %13 = load i32*, i32** %array_0, align 4
  %14 = load i32, i32* %j_2, align 4
  %15 = getelementptr i32, i32* %13, i32 %14
  %16 = load i32, i32* %15, align 4
  %17 = load i32, i32* %var_3, align 4
  store i32 %17, i32* %15, align 4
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
  %var_7 = alloca i32, align 4
  %0 = load i32, i32* %var_7, align 4
  %1 = load i32, i32* %start_5, align 4
  store i32 %1, i32* %var_7, align 4
  %var_8 = alloca i32, align 4
  %2 = load i32, i32* %var_8, align 4
  %3 = load i32, i32* %var_7, align 4
  %4 = mul i32 %3, 2
  %5 = add i32 %4, 1
  store i32 %5, i32* %var_8, align 4
  br label %w_c0
w_c0:
  %6 = load i32, i32* %var_8, align 4
  %7 = load i32, i32* %end_6, align 4
  %8 = add i32 %7, 1
  %9 = icmp slt i32 %6, %8
  br i1 %9, label %w_b0, label %w_n0
w_b0:
  %10 = load i32, i32* %var_8, align 4
  %11 = load i32, i32* %end_6, align 4
  %12 = icmp slt i32 %10, %11
  br i1 %12, label %and_next_2, label %if_n1
and_next_2:
  %13 = load i32*, i32** %arr_4, align 4
  %14 = load i32, i32* %var_8, align 4
  %15 = getelementptr i32, i32* %13, i32 %14
  %16 = load i32, i32* %15, align 4
  %17 = load i32*, i32** %arr_4, align 4
  %18 = load i32, i32* %var_8, align 4
  %19 = add i32 %18, 1
  %20 = getelementptr i32, i32* %17, i32 %19
  %21 = load i32, i32* %20, align 4
  %22 = icmp slt i32 %16, %21
  br i1 %22, label %if_t1, label %if_n1
if_t1:
  %23 = load i32, i32* %var_8, align 4
  %24 = load i32, i32* %var_8, align 4
  %25 = add i32 %24, 1
  store i32 %25, i32* %var_8, align 4
  br label %if_n1
if_n1:
  %26 = load i32*, i32** %arr_4, align 4
  %27 = load i32, i32* %var_7, align 4
  %28 = getelementptr i32, i32* %26, i32 %27
  %29 = load i32, i32* %28, align 4
  %30 = load i32*, i32** %arr_4, align 4
  %31 = load i32, i32* %var_8, align 4
  %32 = getelementptr i32, i32* %30, i32 %31
  %33 = load i32, i32* %32, align 4
  %34 = icmp sgt i32 %29, %33
  br i1 %34, label %if_t3, label %if_f3
if_t3:
  ret i32 0
if_f3:
  %35 = load i32, i32* %var_7, align 4
  %36 = load i32*, i32** %arr_4, align 4
  %37 = load i32, i32* %var_7, align 4
  %38 = load i32, i32* %var_8, align 4
  %39 = call i32 @swap(i32* %36, i32 %37, i32 %38)
  store i32 %39, i32* %var_7, align 4
  %40 = load i32, i32* %var_7, align 4
  %41 = load i32, i32* %var_8, align 4
  store i32 %41, i32* %var_7, align 4
  %42 = load i32, i32* %var_8, align 4
  %43 = load i32, i32* %var_7, align 4
  %44 = mul i32 %43, 2
  %45 = add i32 %44, 1
  store i32 %45, i32* %var_8, align 4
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
  %var_11 = alloca i32, align 4
  %var_12 = alloca i32, align 4
  %0 = load i32, i32* %var_11, align 4
  %1 = load i32, i32* %len_10, align 4
  %2 = sdiv i32 %1, 2
  %3 = sub i32 %2, 1
  store i32 %3, i32* %var_11, align 4
  br label %w_c0
w_c0:
  %4 = load i32, i32* %var_11, align 4
  %5 = sub i32 0, 1
  %6 = icmp sgt i32 %4, %5
  br i1 %6, label %w_b0, label %w_n0
w_b0:
  %7 = load i32, i32* %var_12, align 4
  %8 = load i32, i32* %len_10, align 4
  %9 = sub i32 %8, 1
  store i32 %9, i32* %var_12, align 4
  %10 = load i32, i32* %var_12, align 4
  %11 = load i32*, i32** %arr_9, align 4
  %12 = load i32, i32* %var_11, align 4
  %13 = load i32, i32* %var_12, align 4
  %14 = call i32 @heap_ajust(i32* %11, i32 %12, i32 %13)
  store i32 %14, i32* %var_12, align 4
  %15 = load i32, i32* %var_11, align 4
  %16 = load i32, i32* %var_11, align 4
  %17 = sub i32 %16, 1
  store i32 %17, i32* %var_11, align 4
  br label %w_c0
w_n0:
  %18 = load i32, i32* %var_11, align 4
  %19 = load i32, i32* %len_10, align 4
  %20 = sub i32 %19, 1
  store i32 %20, i32* %var_11, align 4
  br label %w_c1
w_c1:
  %21 = load i32, i32* %var_11, align 4
  %22 = icmp sgt i32 %21, 0
  br i1 %22, label %w_b1, label %w_n1
w_b1:
  %var_13 = alloca i32, align 4
  %23 = load i32, i32* %var_13, align 4
  store i32 0, i32* %var_13, align 4
  %24 = load i32, i32* %var_12, align 4
  %25 = load i32*, i32** %arr_9, align 4
  %26 = load i32, i32* %var_13, align 4
  %27 = load i32, i32* %var_11, align 4
  %28 = call i32 @swap(i32* %25, i32 %26, i32 %27)
  store i32 %28, i32* %var_12, align 4
  %29 = load i32, i32* %var_12, align 4
  %30 = load i32, i32* %var_11, align 4
  %31 = sub i32 %30, 1
  store i32 %31, i32* %var_12, align 4
  %32 = load i32, i32* %var_12, align 4
  %33 = load i32*, i32** %arr_9, align 4
  %34 = load i32, i32* %var_13, align 4
  %35 = load i32, i32* %var_12, align 4
  %36 = call i32 @heap_ajust(i32* %33, i32 %34, i32 %35)
  store i32 %36, i32* %var_12, align 4
  %37 = load i32, i32* %var_11, align 4
  %38 = load i32, i32* %var_11, align 4
  %39 = sub i32 %38, 1
  store i32 %39, i32* %var_11, align 4
  br label %w_c1
w_n1:
  ret i32 0
}

define i32 @main() {
entry:
  %0 = load i32, i32* @n, align 4
  store i32 10, i32* @n, align 4
  %var_14 = alloca [10 x i32], align 4
  %1 = getelementptr [10 x i32], [10 x i32]* %var_14, i32 0, i32 0
  %2 = load i32, i32* %1, align 4
  store i32 4, i32* %1, align 4
  %3 = getelementptr [10 x i32], [10 x i32]* %var_14, i32 0, i32 1
  %4 = load i32, i32* %3, align 4
  store i32 3, i32* %3, align 4
  %5 = getelementptr [10 x i32], [10 x i32]* %var_14, i32 0, i32 2
  %6 = load i32, i32* %5, align 4
  store i32 9, i32* %5, align 4
  %7 = getelementptr [10 x i32], [10 x i32]* %var_14, i32 0, i32 3
  %8 = load i32, i32* %7, align 4
  store i32 2, i32* %7, align 4
  %9 = getelementptr [10 x i32], [10 x i32]* %var_14, i32 0, i32 4
  %10 = load i32, i32* %9, align 4
  store i32 0, i32* %9, align 4
  %11 = getelementptr [10 x i32], [10 x i32]* %var_14, i32 0, i32 5
  %12 = load i32, i32* %11, align 4
  store i32 1, i32* %11, align 4
  %13 = getelementptr [10 x i32], [10 x i32]* %var_14, i32 0, i32 6
  %14 = load i32, i32* %13, align 4
  store i32 6, i32* %13, align 4
  %15 = getelementptr [10 x i32], [10 x i32]* %var_14, i32 0, i32 7
  %16 = load i32, i32* %15, align 4
  store i32 5, i32* %15, align 4
  %17 = getelementptr [10 x i32], [10 x i32]* %var_14, i32 0, i32 8
  %18 = load i32, i32* %17, align 4
  store i32 7, i32* %17, align 4
  %19 = getelementptr [10 x i32], [10 x i32]* %var_14, i32 0, i32 9
  %20 = load i32, i32* %19, align 4
  store i32 8, i32* %19, align 4
  %var_15 = alloca i32, align 4
  %21 = load i32, i32* %var_15, align 4
  store i32 0, i32* %var_15, align 4
  %22 = load i32, i32* %var_15, align 4
  %23 = getelementptr [10 x i32], [10 x i32]* %var_14, i32 0, i32 0
  %24 = load i32, i32* @n, align 4
  %25 = call i32 @heap_sort(i32* %23, i32 %24)
  store i32 %25, i32* %var_15, align 4
  br label %w_c0
w_c0:
  %26 = load i32, i32* %var_15, align 4
  %27 = load i32, i32* @n, align 4
  %28 = icmp slt i32 %26, %27
  br i1 %28, label %w_b0, label %w_n0
w_b0:
  %var_16 = alloca i32, align 4
  %29 = load i32, i32* %var_16, align 4
  %30 = load i32, i32* %var_15, align 4
  %31 = getelementptr [10 x i32], [10 x i32]* %var_14, i32 0, i32 %30
  %32 = load i32, i32* %31, align 4
  store i32 %32, i32* %var_16, align 4
  %33 = load i32, i32* %var_16, align 4
  call void @putint(i32 %33)
  %34 = load i32, i32* %var_16, align 4
  store i32 10, i32* %var_16, align 4
  %35 = load i32, i32* %var_16, align 4
  call void @putch(i32 %35)
  %36 = load i32, i32* %var_15, align 4
  %37 = load i32, i32* %var_15, align 4
  %38 = add i32 %37, 1
  store i32 %38, i32* %var_15, align 4
  br label %w_c0
w_n0:
  ret i32 0
}

declare void @putint(i32)

declare void @putch(i32)

