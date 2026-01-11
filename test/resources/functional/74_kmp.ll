; ModuleID = 'moudle'
source_filename = "moudle"

define void @get_next(i32* %arg0, i32* %arg1) {
entry:
  %str = alloca i32*, align 4
  store i32* %arg0, i32** %str, align 4
  %next = alloca i32*, align 4
  store i32* %arg1, i32** %next, align 4
  %0 = getelementptr i32*, i32** %next, i32 0
  %1 = sub i32 0, 1
  store i32 %1, i32** %0, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  %j = alloca i32, align 4
  %2 = sub i32 0, 1
  store i32 %2, i32* %j, align 4
  br label %w_c0
w_c0:
  %3 = load i32, i32* %i, align 4
  %4 = getelementptr i32*, i32** %str, i32 %3
  %5 = load i32*, i32** %4, align 4
  br i1 %5, label %w_b0, label %w_n0
w_b0:
  %6 = load i32, i32* %j, align 4
  %7 = sub i32 0, 1
  %8 = icmp eq i32 %6, %7
  %9 = load i32, i32* %i, align 4
  %10 = getelementptr i32*, i32** %str, i32 %9
  %11 = load i32*, i32** %10, align 4
  %12 = load i32, i32* %j, align 4
  %13 = getelementptr i32*, i32** %str, i32 %12
  %14 = load i32*, i32** %13, align 4
  %15 = icmp eq i32* %11, %14
  %16 = or i1 %8, %15
  br i1 %16, label %if_t1, label %if_f1
if_t1:
  %17 = load i32, i32* %j, align 4
  %18 = add i32 %17, 1
  store i32 %18, i32* %j, align 4
  %19 = load i32, i32* %i, align 4
  %20 = add i32 %19, 1
  store i32 %20, i32* %i, align 4
  %21 = load i32, i32* %i, align 4
  %22 = getelementptr i32*, i32** %next, i32 %21
  %23 = load i32, i32* %j, align 4
  store i32 %23, i32** %22, align 4
  br label %if_n1
if_f1:
  %24 = load i32, i32* %j, align 4
  %25 = getelementptr i32*, i32** %next, i32 %24
  %26 = load i32*, i32** %25, align 4
  store i32* %26, i32* %j, align 4
  br label %if_n1
if_n1:
  br label %w_c0
w_n0:
  ret void
}

define i32 @KMP(i32* %arg0, i32* %arg1) {
entry:
  %dst = alloca i32*, align 4
  store i32* %arg0, i32** %dst, align 4
  %src = alloca i32*, align 4
  store i32* %arg1, i32** %src, align 4
  %next = alloca [4096 x i32], align 4
  %0 = load i32*, i32** %dst, align 4
  %1 = getelementptr [4096 x i32], [4096 x i32]* %next, i32 0, i32 0
  call void @get_next(i32* %0, i32* %1)
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  %j = alloca i32, align 4
  store i32 0, i32* %j, align 4
  br label %w_c0
w_c0:
  %3 = load i32, i32* %j, align 4
  %4 = getelementptr i32*, i32** %src, i32 %3
  %5 = load i32*, i32** %4, align 4
  br i1 %5, label %w_b0, label %w_n0
w_b0:
  %6 = load i32, i32* %i, align 4
  %7 = getelementptr i32*, i32** %dst, i32 %6
  %8 = load i32*, i32** %7, align 4
  %9 = load i32, i32* %j, align 4
  %10 = getelementptr i32*, i32** %src, i32 %9
  %11 = load i32*, i32** %10, align 4
  %12 = icmp eq i32* %8, %11
  br i1 %12, label %if_t1, label %if_f1
if_t1:
  %13 = load i32, i32* %i, align 4
  %14 = add i32 %13, 1
  store i32 %14, i32* %i, align 4
  %15 = load i32, i32* %j, align 4
  %16 = add i32 %15, 1
  store i32 %16, i32* %j, align 4
  %17 = load i32, i32* %i, align 4
  %18 = getelementptr i32*, i32** %dst, i32 %17
  %19 = load i32*, i32** %18, align 4
  %20 = icmp eq i32* %19, 0
  %21 = zext i1 %20 to i32
  %22 = icmp ne i32 %21, 0
  br i1 %22, label %if_t2, label %if_n2
if_t2:
  %23 = load i32, i32* %j, align 4
  ret i32 %23
if_n2:
  br label %if_n1
if_f1:
  %24 = load i32, i32* %i, align 4
  %25 = getelementptr [4096 x i32], [4096 x i32]* %next, i32 0, i32 %24
  %26 = load i32, i32* %25, align 4
  store i32 %26, i32* %i, align 4
  %27 = load i32, i32* %i, align 4
  %28 = sub i32 0, 1
  %29 = icmp eq i32 %27, %28
  br i1 %29, label %if_t3, label %if_n3
if_t3:
  %30 = load i32, i32* %i, align 4
  %31 = add i32 %30, 1
  store i32 %31, i32* %i, align 4
  %32 = load i32, i32* %j, align 4
  %33 = add i32 %32, 1
  store i32 %33, i32* %j, align 4
  br label %if_n3
if_n3:
  br label %if_n1
if_n1:
  br label %w_c0
w_n0:
  %34 = sub i32 0, 1
  ret i32 %34
}

define i32 @read_str(i32* %arg0) {
entry:
  %buf = alloca i32*, align 4
  store i32* %arg0, i32** %buf, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %w_c0
w_c0:
  %0 = icmp ne i32 1, 0
  br i1 %0, label %w_b0, label %w_n0
w_b0:
  %1 = load i32, i32* %i, align 4
  %2 = getelementptr i32*, i32** %buf, i32 %1
  %3 = call i32 @getch()
  store i32 %3, i32** %2, align 4
  %4 = load i32, i32* %i, align 4
  %5 = getelementptr i32*, i32** %buf, i32 %4
  %6 = load i32*, i32** %5, align 4
  %7 = icmp eq i32* %6, 10
  br i1 %7, label %if_t1, label %if_n1
if_t1:
  br label %w_n0
if_n1:
  %8 = load i32, i32* %i, align 4
  %9 = add i32 %8, 1
  store i32 %9, i32* %i, align 4
  br label %w_c0
w_n0:
  %10 = load i32, i32* %i, align 4
  %11 = getelementptr i32*, i32** %buf, i32 %10
  store i32 0, i32** %11, align 4
  %12 = load i32, i32* %i, align 4
  ret i32 %12
}

declare i32 @getch()

define i32 @main() {
entry:
  %dst = alloca [4096 x i32], align 4
  %src = alloca [4096 x i32], align 4
  %0 = getelementptr [4096 x i32], [4096 x i32]* %dst, i32 0, i32 0
  %1 = call i32 @read_str(i32* %0)
  %2 = getelementptr [4096 x i32], [4096 x i32]* %src, i32 0, i32 0
  %3 = call i32 @read_str(i32* %2)
  %4 = getelementptr [4096 x i32], [4096 x i32]* %dst, i32 0, i32 0
  %5 = getelementptr [4096 x i32], [4096 x i32]* %src, i32 0, i32 0
  %6 = call i32 @KMP(i32* %4, i32* %5)
  call void @putint(i32 %6)
  call void @putch(i32 10)
  ret i32 0
}

declare void @putint(i32)

declare void @putch(i32)

