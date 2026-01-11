; ModuleID = 'moudle'
source_filename = "moudle"

define void @get_next(i32* %arg0, i32* %arg1) {
entry:
  %str_0 = alloca i32*, align 4
  store i32* %arg0, i32** %str_0, align 4
  %next_1 = alloca i32*, align 4
  store i32* %arg1, i32** %next_1, align 4
  %0 = load i32*, i32** %next_1, align 4
  %1 = getelementptr i32, i32* %0, i32 0
  %2 = sub i32 0, 1
  store i32 %2, i32* %1, align 4
  %i_2 = alloca i32, align 4
  store i32 0, i32* %i_2, align 4
  %j_3 = alloca i32, align 4
  %3 = sub i32 0, 1
  store i32 %3, i32* %j_3, align 4
  br label %w_c0
w_c0:
  %4 = load i32*, i32** %str_0, align 4
  %5 = load i32, i32* %i_2, align 4
  %6 = getelementptr i32, i32* %4, i32 %5
  %7 = load i32, i32* %6, align 4
  %8 = icmp ne i32 %7, 0
  br i1 %8, label %w_b0, label %w_n0
w_b0:
  %9 = load i32, i32* %j_3, align 4
  %10 = sub i32 0, 1
  %11 = icmp eq i32 %9, %10
  br i1 %11, label %if_t1, label %or_next_2
or_next_2:
  %12 = load i32*, i32** %str_0, align 4
  %13 = load i32, i32* %i_2, align 4
  %14 = getelementptr i32, i32* %12, i32 %13
  %15 = load i32, i32* %14, align 4
  %16 = load i32*, i32** %str_0, align 4
  %17 = load i32, i32* %j_3, align 4
  %18 = getelementptr i32, i32* %16, i32 %17
  %19 = load i32, i32* %18, align 4
  %20 = icmp eq i32 %15, %19
  br i1 %20, label %if_t1, label %if_f1
if_t1:
  %21 = load i32, i32* %j_3, align 4
  %22 = add i32 %21, 1
  store i32 %22, i32* %j_3, align 4
  %23 = load i32, i32* %i_2, align 4
  %24 = add i32 %23, 1
  store i32 %24, i32* %i_2, align 4
  %25 = load i32*, i32** %next_1, align 4
  %26 = load i32, i32* %i_2, align 4
  %27 = getelementptr i32, i32* %25, i32 %26
  %28 = load i32, i32* %j_3, align 4
  store i32 %28, i32* %27, align 4
  br label %if_n1
if_f1:
  %29 = load i32*, i32** %next_1, align 4
  %30 = load i32, i32* %j_3, align 4
  %31 = getelementptr i32, i32* %29, i32 %30
  %32 = load i32, i32* %31, align 4
  store i32 %32, i32* %j_3, align 4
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
  %next_6 = alloca [4096 x i32], align 4
  %0 = load i32*, i32** %dst_4, align 4
  %1 = getelementptr [4096 x i32], [4096 x i32]* %next_6, i32 0, i32 0
  call void @get_next(i32* %0, i32* %1)
  %i_7 = alloca i32, align 4
  store i32 0, i32* %i_7, align 4
  %j_8 = alloca i32, align 4
  store i32 0, i32* %j_8, align 4
  br label %w_c0
w_c0:
  %2 = load i32*, i32** %src_5, align 4
  %3 = load i32, i32* %j_8, align 4
  %4 = getelementptr i32, i32* %2, i32 %3
  %5 = load i32, i32* %4, align 4
  %6 = icmp ne i32 %5, 0
  br i1 %6, label %w_b0, label %w_n0
w_b0:
  %7 = load i32*, i32** %dst_4, align 4
  %8 = load i32, i32* %i_7, align 4
  %9 = getelementptr i32, i32* %7, i32 %8
  %10 = load i32, i32* %9, align 4
  %11 = load i32*, i32** %src_5, align 4
  %12 = load i32, i32* %j_8, align 4
  %13 = getelementptr i32, i32* %11, i32 %12
  %14 = load i32, i32* %13, align 4
  %15 = icmp eq i32 %10, %14
  br i1 %15, label %if_t1, label %if_f1
if_t1:
  %16 = load i32, i32* %i_7, align 4
  %17 = add i32 %16, 1
  store i32 %17, i32* %i_7, align 4
  %18 = load i32, i32* %j_8, align 4
  %19 = add i32 %18, 1
  store i32 %19, i32* %j_8, align 4
  %20 = load i32*, i32** %dst_4, align 4
  %21 = load i32, i32* %i_7, align 4
  %22 = getelementptr i32, i32* %20, i32 %21
  %23 = load i32, i32* %22, align 4
  %24 = icmp eq i32 %23, 0
  %25 = zext i1 %24 to i32
  %26 = icmp ne i32 %25, 0
  br i1 %26, label %if_t2, label %if_n2
if_t2:
  %27 = load i32, i32* %j_8, align 4
  ret i32 %27
if_n2:
  br label %if_n1
if_f1:
  %28 = load i32, i32* %i_7, align 4
  %29 = getelementptr [4096 x i32], [4096 x i32]* %next_6, i32 0, i32 %28
  %30 = load i32, i32* %29, align 4
  store i32 %30, i32* %i_7, align 4
  %31 = load i32, i32* %i_7, align 4
  %32 = sub i32 0, 1
  %33 = icmp eq i32 %31, %32
  br i1 %33, label %if_t3, label %if_n3
if_t3:
  %34 = load i32, i32* %i_7, align 4
  %35 = add i32 %34, 1
  store i32 %35, i32* %i_7, align 4
  %36 = load i32, i32* %j_8, align 4
  %37 = add i32 %36, 1
  store i32 %37, i32* %j_8, align 4
  br label %if_n3
if_n3:
  br label %if_n1
if_n1:
  br label %w_c0
w_n0:
  %38 = sub i32 0, 1
  ret i32 %38
}

define i32 @read_str(i32* %arg0) {
entry:
  %buf_9 = alloca i32*, align 4
  store i32* %arg0, i32** %buf_9, align 4
  %i_10 = alloca i32, align 4
  store i32 0, i32* %i_10, align 4
  br label %w_c0
w_c0:
  %0 = icmp ne i32 1, 0
  br i1 %0, label %w_b0, label %w_n0
w_b0:
  %1 = load i32*, i32** %buf_9, align 4
  %2 = load i32, i32* %i_10, align 4
  %3 = getelementptr i32, i32* %1, i32 %2
  %4 = call i32 @getch()
  store i32 %4, i32* %3, align 4
  %5 = load i32*, i32** %buf_9, align 4
  %6 = load i32, i32* %i_10, align 4
  %7 = getelementptr i32, i32* %5, i32 %6
  %8 = load i32, i32* %7, align 4
  %9 = icmp eq i32 %8, 10
  br i1 %9, label %if_t1, label %if_n1
if_t1:
  br label %w_n0
if_n1:
  %10 = load i32, i32* %i_10, align 4
  %11 = add i32 %10, 1
  store i32 %11, i32* %i_10, align 4
  br label %w_c0
w_n0:
  %12 = load i32*, i32** %buf_9, align 4
  %13 = load i32, i32* %i_10, align 4
  %14 = getelementptr i32, i32* %12, i32 %13
  store i32 0, i32* %14, align 4
  %15 = load i32, i32* %i_10, align 4
  ret i32 %15
}

declare i32 @getch()

define i32 @main() {
entry:
  %dst_11 = alloca [4096 x i32], align 4
  %src_12 = alloca [4096 x i32], align 4
  %0 = getelementptr [4096 x i32], [4096 x i32]* %dst_11, i32 0, i32 0
  %1 = call i32 @read_str(i32* %0)
  %2 = getelementptr [4096 x i32], [4096 x i32]* %src_12, i32 0, i32 0
  %3 = call i32 @read_str(i32* %2)
  %4 = getelementptr [4096 x i32], [4096 x i32]* %dst_11, i32 0, i32 0
  %5 = getelementptr [4096 x i32], [4096 x i32]* %src_12, i32 0, i32 0
  %6 = call i32 @KMP(i32* %4, i32* %5)
  call void @putint(i32 %6)
  call void @putch(i32 10)
  ret i32 0
}

declare void @putint(i32)

declare void @putch(i32)

