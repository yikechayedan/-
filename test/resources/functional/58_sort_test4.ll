; ModuleID = 'moudle'
source_filename = "moudle"

@n = global i32 zeroinitializer, align 4

define i32 @select_sort(i32* %arg0, i32 %arg1) {
entry:
  %A = alloca i32*, align 4
  store i32* %arg0, i32** %A, align 4
  %n = alloca i32, align 4
  store i32 %arg1, i32* %n, align 4
  %i = alloca i32, align 4
  %j = alloca i32, align 4
  %min = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %i, align 4
  %1 = load i32, i32* %n, align 4
  %2 = sub i32 %1, 1
  %3 = icmp slt i32 %0, %2
  br i1 %3, label %w_b0, label %w_n0
w_b0:
  %4 = load i32, i32* %i, align 4
  store i32 %4, i32* %min, align 4
  %5 = load i32, i32* %i, align 4
  %6 = add i32 %5, 1
  store i32 %6, i32* %j, align 4
  br label %w_c1
w_c1:
  %7 = load i32, i32* %j, align 4
  %8 = load i32, i32* %n, align 4
  %9 = icmp slt i32 %7, %8
  br i1 %9, label %w_b1, label %w_n1
w_b1:
  %10 = load i32, i32* %min, align 4
  %11 = getelementptr i32*, i32** %A, i32 %10
  %12 = load i32*, i32** %11, align 4
  %13 = load i32, i32* %j, align 4
  %14 = getelementptr i32*, i32** %A, i32 %13
  %15 = load i32*, i32** %14, align 4
  %16 = icmp sgt i32* %12, %15
  br i1 %16, label %if_t2, label %if_n2
if_t2:
  %17 = load i32, i32* %j, align 4
  store i32 %17, i32* %min, align 4
  br label %if_n2
if_n2:
  %18 = load i32, i32* %j, align 4
  %19 = add i32 %18, 1
  store i32 %19, i32* %j, align 4
  br label %w_c1
w_n1:
  %20 = load i32, i32* %min, align 4
  %21 = load i32, i32* %i, align 4
  %22 = icmp ne i32 %20, %21
  br i1 %22, label %if_t3, label %if_n3
if_t3:
  %tmp = alloca i32, align 4
  %23 = load i32, i32* %min, align 4
  %24 = getelementptr i32*, i32** %A, i32 %23
  %25 = load i32*, i32** %24, align 4
  store i32* %25, i32* %tmp, align 4
  %26 = load i32, i32* %min, align 4
  %27 = getelementptr i32*, i32** %A, i32 %26
  %28 = load i32, i32* %i, align 4
  %29 = getelementptr i32*, i32** %A, i32 %28
  %30 = load i32*, i32** %29, align 4
  store i32* %30, i32** %27, align 4
  %31 = load i32, i32* %i, align 4
  %32 = getelementptr i32*, i32** %A, i32 %31
  %33 = load i32, i32* %tmp, align 4
  store i32 %33, i32** %32, align 4
  br label %if_n3
if_n3:
  %34 = load i32, i32* %i, align 4
  %35 = add i32 %34, 1
  store i32 %35, i32* %i, align 4
  br label %w_c0
w_n0:
  ret i32 0
}

define i32 @main() {
entry:
  store i32 10, i32* @n, align 4
  %a = alloca [10 x i32], align 4
  %0 = getelementptr [10 x i32], [10 x i32]* %a, i32 0, i32 0
  store i32 4, i32* %0, align 4
  %1 = getelementptr [10 x i32], [10 x i32]* %a, i32 0, i32 1
  store i32 3, i32* %1, align 4
  %2 = getelementptr [10 x i32], [10 x i32]* %a, i32 0, i32 2
  store i32 9, i32* %2, align 4
  %3 = getelementptr [10 x i32], [10 x i32]* %a, i32 0, i32 3
  store i32 2, i32* %3, align 4
  %4 = getelementptr [10 x i32], [10 x i32]* %a, i32 0, i32 4
  store i32 0, i32* %4, align 4
  %5 = getelementptr [10 x i32], [10 x i32]* %a, i32 0, i32 5
  store i32 1, i32* %5, align 4
  %6 = getelementptr [10 x i32], [10 x i32]* %a, i32 0, i32 6
  store i32 6, i32* %6, align 4
  %7 = getelementptr [10 x i32], [10 x i32]* %a, i32 0, i32 7
  store i32 5, i32* %7, align 4
  %8 = getelementptr [10 x i32], [10 x i32]* %a, i32 0, i32 8
  store i32 7, i32* %8, align 4
  %9 = getelementptr [10 x i32], [10 x i32]* %a, i32 0, i32 9
  store i32 8, i32* %9, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  %10 = getelementptr [10 x i32], [10 x i32]* %a, i32 0, i32 0
  %11 = load i32, i32* @n, align 4
  %12 = call i32 @select_sort(i32* %10, i32 %11)
  store i32 %12, i32* %i, align 4
  br label %w_c0
w_c0:
  %13 = load i32, i32* %i, align 4
  %14 = load i32, i32* @n, align 4
  %15 = icmp slt i32 %13, %14
  br i1 %15, label %w_b0, label %w_n0
w_b0:
  %tmp = alloca i32, align 4
  %16 = load i32, i32* %i, align 4
  %17 = getelementptr [10 x i32], [10 x i32]* %a, i32 0, i32 %16
  %18 = load i32, i32* %17, align 4
  store i32 %18, i32* %tmp, align 4
  %19 = load i32, i32* %tmp, align 4
  call void @putint(i32 %19)
  store i32 10, i32* %tmp, align 4
  %21 = load i32, i32* %tmp, align 4
  call void @putch(i32 %21)
  %23 = load i32, i32* %i, align 4
  %24 = add i32 %23, 1
  store i32 %24, i32* %i, align 4
  br label %w_c0
w_n0:
  ret i32 0
}

declare void @putint(i32)

declare void @putch(i32)

