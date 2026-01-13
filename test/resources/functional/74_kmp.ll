; ModuleID = 'module'
source_filename = "module"

define void @get_next(i32* %arg0, i32* %arg1) {
entry:
  %str_0 = alloca i32*, align 4
  store i32* %arg0, i32** %str_0, align 4
  %next_1 = alloca i32*, align 4
  store i32* %arg1, i32** %next_1, align 4
  %0 = load i32*, i32** %next_1, align 4
  %1 = getelementptr i32, i32* %0, i32 0
  %2 = load i32, i32* %1, align 4
  %3 = sub i32 0, 1
  store i32 %3, i32* %1, align 4
  %var_2 = alloca i32, align 4
  store i32 0, i32* %var_2, align 4
  %var_3 = alloca i32, align 4
  %4 = sub i32 0, 1
  store i32 %4, i32* %var_3, align 4
  br label %w_c0
w_c0:
  %5 = load i32*, i32** %str_0, align 4
  %6 = load i32, i32* %var_2, align 4
  %7 = getelementptr i32, i32* %5, i32 %6
  %8 = load i32, i32* %7, align 4
  %9 = icmp ne i32 %8, 0
  br i1 %9, label %w_b0, label %w_n0
w_b0:
  %10 = load i32, i32* %var_3, align 4
  %11 = sub i32 0, 1
  %12 = icmp eq i32 %10, %11
  br i1 %12, label %if_t1, label %or_next_2
or_next_2:
  %13 = load i32*, i32** %str_0, align 4
  %14 = load i32, i32* %var_2, align 4
  %15 = getelementptr i32, i32* %13, i32 %14
  %16 = load i32, i32* %15, align 4
  %17 = load i32*, i32** %str_0, align 4
  %18 = load i32, i32* %var_3, align 4
  %19 = getelementptr i32, i32* %17, i32 %18
  %20 = load i32, i32* %19, align 4
  %21 = icmp eq i32 %16, %20
  br i1 %21, label %if_t1, label %if_f1
if_t1:
  %22 = load i32, i32* %var_3, align 4
  %23 = load i32, i32* %var_3, align 4
  %24 = add i32 %23, 1
  store i32 %24, i32* %var_3, align 4
  %25 = load i32, i32* %var_2, align 4
  %26 = load i32, i32* %var_2, align 4
  %27 = add i32 %26, 1
  store i32 %27, i32* %var_2, align 4
  %28 = load i32*, i32** %next_1, align 4
  %29 = load i32, i32* %var_2, align 4
  %30 = getelementptr i32, i32* %28, i32 %29
  %31 = load i32, i32* %30, align 4
  %32 = load i32, i32* %var_3, align 4
  store i32 %32, i32* %30, align 4
  br label %if_n1
if_f1:
  %33 = load i32, i32* %var_3, align 4
  %34 = load i32*, i32** %next_1, align 4
  %35 = load i32, i32* %var_3, align 4
  %36 = getelementptr i32, i32* %34, i32 %35
  %37 = load i32, i32* %36, align 4
  store i32 %37, i32* %var_3, align 4
  br label %if_n1
if_n1:
  br label %w_c0
w_n0:
  ret void
}

define i32 @KMP(i32* %arg0, i32* %arg1) {
entry:
  %dst_4 = alloca i32*, align 4
  store i32* %arg0, i32** %dst_4, align 4
  %src_5 = alloca i32*, align 4
  store i32* %arg1, i32** %src_5, align 4
  %var_6 = alloca [4096 x i32], align 4
  %0 = load i32*, i32** %dst_4, align 4
  %1 = getelementptr [4096 x i32], [4096 x i32]* %var_6, i32 0, i32 0
  call void @get_next(i32* %0, i32* %1)
  %var_7 = alloca i32, align 4
  store i32 0, i32* %var_7, align 4
  %var_8 = alloca i32, align 4
  store i32 0, i32* %var_8, align 4
  br label %w_c0
w_c0:
  %2 = load i32*, i32** %src_5, align 4
  %3 = load i32, i32* %var_8, align 4
  %4 = getelementptr i32, i32* %2, i32 %3
  %5 = load i32, i32* %4, align 4
  %6 = icmp ne i32 %5, 0
  br i1 %6, label %w_b0, label %w_n0
w_b0:
  %7 = load i32*, i32** %dst_4, align 4
  %8 = load i32, i32* %var_7, align 4
  %9 = getelementptr i32, i32* %7, i32 %8
  %10 = load i32, i32* %9, align 4
  %11 = load i32*, i32** %src_5, align 4
  %12 = load i32, i32* %var_8, align 4
  %13 = getelementptr i32, i32* %11, i32 %12
  %14 = load i32, i32* %13, align 4
  %15 = icmp eq i32 %10, %14
  br i1 %15, label %if_t1, label %if_f1
if_t1:
  %16 = load i32, i32* %var_7, align 4
  %17 = load i32, i32* %var_7, align 4
  %18 = add i32 %17, 1
  store i32 %18, i32* %var_7, align 4
  %19 = load i32, i32* %var_8, align 4
  %20 = load i32, i32* %var_8, align 4
  %21 = add i32 %20, 1
  store i32 %21, i32* %var_8, align 4
  %22 = load i32*, i32** %dst_4, align 4
  %23 = load i32, i32* %var_7, align 4
  %24 = getelementptr i32, i32* %22, i32 %23
  %25 = load i32, i32* %24, align 4
  %26 = icmp eq i32 %25, 0
  %27 = zext i1 %26 to i32
  %28 = icmp ne i32 %27, 0
  br i1 %28, label %if_t2, label %if_n2
if_t2:
  %29 = load i32, i32* %var_8, align 4
  ret i32 %29
if_n2:
  br label %if_n1
if_f1:
  %30 = load i32, i32* %var_7, align 4
  %31 = load i32, i32* %var_7, align 4
  %32 = getelementptr [4096 x i32], [4096 x i32]* %var_6, i32 0, i32 %31
  %33 = load i32, i32* %32, align 4
  store i32 %33, i32* %var_7, align 4
  %34 = load i32, i32* %var_7, align 4
  %35 = sub i32 0, 1
  %36 = icmp eq i32 %34, %35
  br i1 %36, label %if_t3, label %if_n3
if_t3:
  %37 = load i32, i32* %var_7, align 4
  %38 = load i32, i32* %var_7, align 4
  %39 = add i32 %38, 1
  store i32 %39, i32* %var_7, align 4
  %40 = load i32, i32* %var_8, align 4
  %41 = load i32, i32* %var_8, align 4
  %42 = add i32 %41, 1
  store i32 %42, i32* %var_8, align 4
  br label %if_n3
if_n3:
  br label %if_n1
if_n1:
  br label %w_c0
w_n0:
  %43 = sub i32 0, 1
  ret i32 %43
}

define i32 @read_str(i32* %arg0) {
entry:
  %buf_9 = alloca i32*, align 4
  store i32* %arg0, i32** %buf_9, align 4
  %var_10 = alloca i32, align 4
  store i32 0, i32* %var_10, align 4
  br label %w_c0
w_c0:
  %0 = icmp ne i32 1, 0
  br i1 %0, label %w_b0, label %w_n0
w_b0:
  %1 = load i32*, i32** %buf_9, align 4
  %2 = load i32, i32* %var_10, align 4
  %3 = getelementptr i32, i32* %1, i32 %2
  %4 = load i32, i32* %3, align 4
  %5 = call i32 @getch()
  store i32 %5, i32* %3, align 4
  %6 = load i32*, i32** %buf_9, align 4
  %7 = load i32, i32* %var_10, align 4
  %8 = getelementptr i32, i32* %6, i32 %7
  %9 = load i32, i32* %8, align 4
  %10 = icmp eq i32 %9, 10
  br i1 %10, label %if_t1, label %if_n1
if_t1:
  br label %w_n0
if_n1:
  %11 = load i32, i32* %var_10, align 4
  %12 = load i32, i32* %var_10, align 4
  %13 = add i32 %12, 1
  store i32 %13, i32* %var_10, align 4
  br label %w_c0
w_n0:
  %14 = load i32*, i32** %buf_9, align 4
  %15 = load i32, i32* %var_10, align 4
  %16 = getelementptr i32, i32* %14, i32 %15
  %17 = load i32, i32* %16, align 4
  store i32 0, i32* %16, align 4
  %18 = load i32, i32* %var_10, align 4
  ret i32 %18
}

declare i32 @getch()

define i32 @main() {
entry:
  %var_11 = alloca [4096 x i32], align 4
  %var_12 = alloca [4096 x i32], align 4
  %0 = getelementptr [4096 x i32], [4096 x i32]* %var_11, i32 0, i32 0
  %1 = call i32 @read_str(i32* %0)
  %2 = getelementptr [4096 x i32], [4096 x i32]* %var_12, i32 0, i32 0
  %3 = call i32 @read_str(i32* %2)
  %4 = getelementptr [4096 x i32], [4096 x i32]* %var_11, i32 0, i32 0
  %5 = getelementptr [4096 x i32], [4096 x i32]* %var_12, i32 0, i32 0
  %6 = call i32 @KMP(i32* %4, i32* %5)
  call void @putint(i32 %6)
  call void @putch(i32 10)
  ret i32 0
}

declare void @putint(i32)

declare void @putch(i32)

