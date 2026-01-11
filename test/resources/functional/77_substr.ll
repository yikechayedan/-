; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @MAX(i32 %arg0, i32 %arg1) {
entry:
  %a = alloca i32, align 4
  store i32 %arg0, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 %arg1, i32* %b, align 4
  %0 = load i32, i32* %a, align 4
  %1 = load i32, i32* %b, align 4
  %2 = icmp eq i32 %0, %1
  br i1 %2, label %if_true_0, label %if_false_1
if_true_0:
  %3 = load i32, i32* %a, align 4
  ret i32 %3
if_false_1:
  %4 = load i32, i32* %a, align 4
  %5 = load i32, i32* %b, align 4
  %6 = icmp sgt i32 %4, %5
  br i1 %6, label %if_true_3, label %if_false_4
if_true_3:
  %7 = load i32, i32* %a, align 4
  ret i32 %7
if_false_4:
  %8 = load i32, i32* %b, align 4
  ret i32 %8
if_next_5:
  br label %if_next_2
if_next_2:
  ret i32 0
}

define i32 @max_sum_nonadjacent(i32 %arg0, i32 %arg1) {
entry:
  %arr = alloca i32, align 4
  store i32 %arg0, i32* %arr, align 4
  %n = alloca i32, align 4
  store i32 %arg1, i32* %n, align 4
  %temp = alloca [16 x i32], align 4
  %0 = getelementptr [16 x i32], [16 x i32]* %temp, i32 0, i32 0
  %1 = getelementptr i32, i32* %arr, i32 0
  %2 = load i32, i32* %1, align 4
  store i32 %2, i32* %0, align 4
  %3 = getelementptr [16 x i32], [16 x i32]* %temp, i32 0, i32 1
  %4 = getelementptr i32, i32* %arr, i32 0
  %5 = load i32, i32* %4, align 4
  %6 = getelementptr i32, i32* %arr, i32 1
  %7 = load i32, i32* %6, align 4
  %8 = call i32 @MAX(i32 %5, i32 %7)
  store i32 %8, i32* %3, align 4
  %i = alloca i32, align 4
  store i32 2, i32* %i, align 4
  br label %while_cond_0
while_cond_0:
  %9 = load i32, i32* %i, align 4
  %10 = load i32, i32* %n, align 4
  %11 = icmp slt i32 %9, %10
  br i1 %11, label %while_body_1, label %while_next_2
while_body_1:
  %12 = load i32, i32* %i, align 4
  %13 = getelementptr [16 x i32], [16 x i32]* %temp, i32 0, i32 %12
  %14 = load i32, i32* %i, align 4
  %15 = sub i32 %14, 2
  %16 = getelementptr [16 x i32], [16 x i32]* %temp, i32 0, i32 %15
  %17 = load i32, i32* %16, align 4
  %18 = load i32, i32* %i, align 4
  %19 = getelementptr i32, i32* %arr, i32 %18
  %20 = load i32, i32* %19, align 4
  %21 = add i32 %17, %20
  %22 = load i32, i32* %i, align 4
  %23 = sub i32 %22, 1
  %24 = getelementptr [16 x i32], [16 x i32]* %temp, i32 0, i32 %23
  %25 = load i32, i32* %24, align 4
  %26 = call i32 @MAX(i32 %21, i32 %25)
  store i32 %26, i32* %13, align 4
  %27 = load i32, i32* %i, align 4
  %28 = add i32 %27, 1
  store i32 %28, i32* %i, align 4
  br label %while_cond_0
while_next_2:
  %29 = load i32, i32* %n, align 4
  %30 = sub i32 %29, 1
  %31 = getelementptr [16 x i32], [16 x i32]* %temp, i32 0, i32 %30
  %32 = load i32, i32* %31, align 4
  ret i32 %32
}

define i32 @longest_common_subseq(i32 %arg0, i32 %arg1, i32 %arg2, i32 %arg3) {
entry:
  %arr1 = alloca i32, align 4
  store i32 %arg0, i32* %arr1, align 4
  %len1 = alloca i32, align 4
  store i32 %arg1, i32* %len1, align 4
  %arr2 = alloca i32, align 4
  store i32 %arg2, i32* %arr2, align 4
  %len2 = alloca i32, align 4
  store i32 %arg3, i32* %len2, align 4
  %p = alloca [16 x [16 x i32]], align 4
  %i = alloca i32, align 4
  %j = alloca i32, align 4
  store i32 1, i32* %i, align 4
  br label %while_cond_0
while_cond_0:
  %0 = load i32, i32* %i, align 4
  %1 = load i32, i32* %len1, align 4
  %2 = icmp sle i32 %0, %1
  br i1 %2, label %while_body_1, label %while_next_2
while_body_1:
  store i32 1, i32* %j, align 4
  br label %while_cond_3
while_cond_3:
  %3 = load i32, i32* %j, align 4
  %4 = load i32, i32* %len2, align 4
  %5 = icmp sle i32 %3, %4
  br i1 %5, label %while_body_4, label %while_next_5
while_body_4:
  %6 = load i32, i32* %i, align 4
  %7 = sub i32 %6, 1
  %8 = getelementptr i32, i32* %arr1, i32 %7
  %9 = load i32, i32* %8, align 4
  %10 = load i32, i32* %j, align 4
  %11 = sub i32 %10, 1
  %12 = getelementptr i32, i32* %arr2, i32 %11
  %13 = load i32, i32* %12, align 4
  %14 = icmp eq i32 %9, %13
  br i1 %14, label %if_true_6, label %if_false_7
if_true_6:
  %15 = load i32, i32* %i, align 4
  %16 = load i32, i32* %j, align 4
  %17 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 %15, i32 %16
  %18 = load i32, i32* %i, align 4
  %19 = sub i32 %18, 1
  %20 = load i32, i32* %j, align 4
  %21 = sub i32 %20, 1
  %22 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 %19, i32 %21
  %23 = load i32, i32* %22, align 4
  %24 = add i32 %23, 1
  store i32 %24, i32* %17, align 4
  br label %if_next_8
if_false_7:
  %25 = load i32, i32* %i, align 4
  %26 = load i32, i32* %j, align 4
  %27 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 %25, i32 %26
  %28 = load i32, i32* %i, align 4
  %29 = sub i32 %28, 1
  %30 = load i32, i32* %j, align 4
  %31 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 %29, i32 %30
  %32 = load i32, i32* %31, align 4
  %33 = load i32, i32* %i, align 4
  %34 = load i32, i32* %j, align 4
  %35 = sub i32 %34, 1
  %36 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 %33, i32 %35
  %37 = load i32, i32* %36, align 4
  %38 = call i32 @MAX(i32 %32, i32 %37)
  store i32 %38, i32* %27, align 4
  br label %if_next_8
if_next_8:
  %39 = load i32, i32* %j, align 4
  %40 = add i32 %39, 1
  store i32 %40, i32* %j, align 4
  br label %while_cond_3
while_next_5:
  %41 = load i32, i32* %i, align 4
  %42 = add i32 %41, 1
  store i32 %42, i32* %i, align 4
  br label %while_cond_0
while_next_2:
  %43 = load i32, i32* %len1, align 4
  %44 = load i32, i32* %len2, align 4
  %45 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 %43, i32 %44
  %46 = load i32, i32* %45, align 4
  ret i32 %46
}

define i32 @main() {
entry:
  %A = alloca [15 x i32], align 4
  %0 = getelementptr [15 x i32], [15 x i32]* %A, i32 0, i32 0
  store i32 8, i32* %0, align 4
  %1 = getelementptr [15 x i32], [15 x i32]* %A, i32 0, i32 1
  store i32 7, i32* %1, align 4
  %2 = getelementptr [15 x i32], [15 x i32]* %A, i32 0, i32 2
  store i32 4, i32* %2, align 4
  %3 = getelementptr [15 x i32], [15 x i32]* %A, i32 0, i32 3
  store i32 1, i32* %3, align 4
  %4 = getelementptr [15 x i32], [15 x i32]* %A, i32 0, i32 4
  store i32 2, i32* %4, align 4
  %5 = getelementptr [15 x i32], [15 x i32]* %A, i32 0, i32 5
  store i32 7, i32* %5, align 4
  %6 = getelementptr [15 x i32], [15 x i32]* %A, i32 0, i32 6
  store i32 0, i32* %6, align 4
  %7 = getelementptr [15 x i32], [15 x i32]* %A, i32 0, i32 7
  store i32 1, i32* %7, align 4
  %8 = getelementptr [15 x i32], [15 x i32]* %A, i32 0, i32 8
  store i32 9, i32* %8, align 4
  %9 = getelementptr [15 x i32], [15 x i32]* %A, i32 0, i32 9
  store i32 3, i32* %9, align 4
  %10 = getelementptr [15 x i32], [15 x i32]* %A, i32 0, i32 10
  store i32 4, i32* %10, align 4
  %11 = getelementptr [15 x i32], [15 x i32]* %A, i32 0, i32 11
  store i32 8, i32* %11, align 4
  %12 = getelementptr [15 x i32], [15 x i32]* %A, i32 0, i32 12
  store i32 3, i32* %12, align 4
  %13 = getelementptr [15 x i32], [15 x i32]* %A, i32 0, i32 13
  store i32 7, i32* %13, align 4
  %14 = getelementptr [15 x i32], [15 x i32]* %A, i32 0, i32 14
  store i32 0, i32* %14, align 4
  %B = alloca [13 x i32], align 4
  %15 = getelementptr [13 x i32], [13 x i32]* %B, i32 0, i32 0
  store i32 3, i32* %15, align 4
  %16 = getelementptr [13 x i32], [13 x i32]* %B, i32 0, i32 1
  store i32 9, i32* %16, align 4
  %17 = getelementptr [13 x i32], [13 x i32]* %B, i32 0, i32 2
  store i32 7, i32* %17, align 4
  %18 = getelementptr [13 x i32], [13 x i32]* %B, i32 0, i32 3
  store i32 1, i32* %18, align 4
  %19 = getelementptr [13 x i32], [13 x i32]* %B, i32 0, i32 4
  store i32 4, i32* %19, align 4
  %20 = getelementptr [13 x i32], [13 x i32]* %B, i32 0, i32 5
  store i32 2, i32* %20, align 4
  %21 = getelementptr [13 x i32], [13 x i32]* %B, i32 0, i32 6
  store i32 4, i32* %21, align 4
  %22 = getelementptr [13 x i32], [13 x i32]* %B, i32 0, i32 7
  store i32 3, i32* %22, align 4
  %23 = getelementptr [13 x i32], [13 x i32]* %B, i32 0, i32 8
  store i32 6, i32* %23, align 4
  %24 = getelementptr [13 x i32], [13 x i32]* %B, i32 0, i32 9
  store i32 8, i32* %24, align 4
  %25 = getelementptr [13 x i32], [13 x i32]* %B, i32 0, i32 10
  store i32 0, i32* %25, align 4
  %26 = getelementptr [13 x i32], [13 x i32]* %B, i32 0, i32 11
  store i32 1, i32* %26, align 4
  %27 = getelementptr [13 x i32], [13 x i32]* %B, i32 0, i32 12
  store i32 5, i32* %27, align 4
  %An = alloca i32, align 4
  %Bn = alloca i32, align 4
  %28 = load [15 x i32], [15 x i32]* %A, align 4
  %29 = call i32 @max_sum_nonadjacent([15 x i32] %28, i32 15)
  call void @putint(i32 %29)
  call void @putch(i32 10)
  %32 = load [15 x i32], [15 x i32]* %A, align 4
  %33 = load [13 x i32], [13 x i32]* %B, align 4
  %34 = call i32 @longest_common_subseq([15 x i32] %32, i32 15, [13 x i32] %33, i32 13)
  call void @putint(i32 %34)
  call void @putch(i32 10)
  ret i32 0
}

declare void @putint(i32)

declare void @putch(i32)

