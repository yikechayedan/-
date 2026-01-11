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

define i32 @main() {
entry:
  store i32 10, i32* @n, align 4
  %a_4 = alloca [10 x i32], align 4
  %0 = getelementptr [10 x i32], [10 x i32]* %a_4, i32 0, i32 0
  store i32 4, i32* %0, align 4
  %1 = getelementptr [10 x i32], [10 x i32]* %a_4, i32 0, i32 1
  store i32 3, i32* %1, align 4
  %2 = getelementptr [10 x i32], [10 x i32]* %a_4, i32 0, i32 2
  store i32 9, i32* %2, align 4
  %3 = getelementptr [10 x i32], [10 x i32]* %a_4, i32 0, i32 3
  store i32 2, i32* %3, align 4
  %4 = getelementptr [10 x i32], [10 x i32]* %a_4, i32 0, i32 4
  store i32 0, i32* %4, align 4
  %5 = getelementptr [10 x i32], [10 x i32]* %a_4, i32 0, i32 5
  store i32 1, i32* %5, align 4
  %6 = getelementptr [10 x i32], [10 x i32]* %a_4, i32 0, i32 6
  store i32 6, i32* %6, align 4
  %7 = getelementptr [10 x i32], [10 x i32]* %a_4, i32 0, i32 7
  store i32 5, i32* %7, align 4
  %8 = getelementptr [10 x i32], [10 x i32]* %a_4, i32 0, i32 8
  store i32 7, i32* %8, align 4
  %9 = getelementptr [10 x i32], [10 x i32]* %a_4, i32 0, i32 9
  store i32 8, i32* %9, align 4
  %i_5 = alloca i32, align 4
  %10 = getelementptr [10 x i32], [10 x i32]* %a_4, i32 0, i32 0
  %11 = call i32 @bubblesort(i32* %10)
  store i32 %11, i32* %i_5, align 4
  br label %w_c0
w_c0:
  %12 = load i32, i32* %i_5, align 4
  %13 = load i32, i32* @n, align 4
  %14 = icmp slt i32 %12, %13
  br i1 %14, label %w_b0, label %w_n0
w_b0:
  %tmp_6 = alloca i32, align 4
  %15 = load i32, i32* %i_5, align 4
  %16 = getelementptr [10 x i32], [10 x i32]* %a_4, i32 0, i32 %15
  %17 = load i32, i32* %16, align 4
  store i32 %17, i32* %tmp_6, align 4
  %18 = load i32, i32* %tmp_6, align 4
  call void @putint(i32 %18)
  store i32 10, i32* %tmp_6, align 4
  %19 = load i32, i32* %tmp_6, align 4
  call void @putch(i32 %19)
  %20 = load i32, i32* %i_5, align 4
  %21 = add i32 %20, 1
  store i32 %21, i32* %i_5, align 4
  br label %w_c0
w_n0:
  ret i32 0
}

declare void @putint(i32)

declare void @putch(i32)

