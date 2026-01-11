; ModuleID = 'moudle'
source_filename = "moudle"

@n = global i32 zeroinitializer, align 4

define i32 @swap(i32 %arg0, i32 %arg1, i32 %arg2) {
entry:
  %array = alloca i32, align 4
  store i32 %arg0, i32* %array, align 4
  %i = alloca i32, align 4
  store i32 %arg1, i32* %i, align 4
  %j = alloca i32, align 4
  store i32 %arg2, i32* %j, align 4
  %temp = alloca i32, align 4
  %0 = load i32, i32* %i, align 4
  %1 = getelementptr i32, i32* %array, i32 %0
  %2 = load i32, i32* %1, align 4
  store i32 %2, i32* %temp, align 4
  %3 = load i32, i32* %i, align 4
  %4 = getelementptr i32, i32* %array, i32 %3
  %5 = load i32, i32* %j, align 4
  %6 = getelementptr i32, i32* %array, i32 %5
  %7 = load i32, i32* %6, align 4
  store i32 %7, i32* %4, align 4
  %8 = load i32, i32* %j, align 4
  %9 = getelementptr i32, i32* %array, i32 %8
  %10 = load i32, i32* %temp, align 4
  store i32 %10, i32* %9, align 4
  ret i32 0
}

define i32 @heap_ajust(i32 %arg0, i32 %arg1, i32 %arg2) {
entry:
  %arr = alloca i32, align 4
  store i32 %arg0, i32* %arr, align 4
  %start = alloca i32, align 4
  store i32 %arg1, i32* %start, align 4
  %end = alloca i32, align 4
  store i32 %arg2, i32* %end, align 4
  %dad = alloca i32, align 4
  %0 = load i32, i32* %start, align 4
  store i32 %0, i32* %dad, align 4
  %son = alloca i32, align 4
  %1 = load i32, i32* %dad, align 4
  %2 = mul i32 %1, 2
  %3 = add i32 %2, 1
  store i32 %3, i32* %son, align 4
  br label %while_cond_0
while_cond_0:
  %4 = load i32, i32* %son, align 4
  %5 = load i32, i32* %end, align 4
  %6 = add i32 %5, 1
  %7 = icmp slt i32 %4, %6
  br i1 %7, label %while_body_1, label %while_next_2
while_body_1:
  %8 = load i32, i32* %son, align 4
  %9 = load i32, i32* %end, align 4
  %10 = icmp slt i32 %8, %9
  %11 = load i32, i32* %son, align 4
  %12 = getelementptr i32, i32* %arr, i32 %11
  %13 = load i32, i32* %12, align 4
  %14 = load i32, i32* %son, align 4
  %15 = add i32 %14, 1
  %16 = getelementptr i32, i32* %arr, i32 %15
  %17 = load i32, i32* %16, align 4
  %18 = icmp slt i32 %13, %17
  %19 = and i1 %10, %18
  br i1 %19, label %if_true_3, label %if_next_4
if_true_3:
  %20 = load i32, i32* %son, align 4
  %21 = add i32 %20, 1
  store i32 %21, i32* %son, align 4
  br label %if_next_4
if_next_4:
  %22 = load i32, i32* %dad, align 4
  %23 = getelementptr i32, i32* %arr, i32 %22
  %24 = load i32, i32* %23, align 4
  %25 = load i32, i32* %son, align 4
  %26 = getelementptr i32, i32* %arr, i32 %25
  %27 = load i32, i32* %26, align 4
  %28 = icmp sgt i32 %24, %27
  br i1 %28, label %if_true_5, label %if_false_6
if_true_5:
  ret i32 0
if_false_6:
  %29 = load i32, i32* %arr, align 4
  %30 = load i32, i32* %dad, align 4
  %31 = load i32, i32* %son, align 4
  %32 = call i32 @swap(i32 %29, i32 %30, i32 %31)
  store i32 %32, i32* %dad, align 4
  %33 = load i32, i32* %son, align 4
  store i32 %33, i32* %dad, align 4
  %34 = load i32, i32* %dad, align 4
  %35 = mul i32 %34, 2
  %36 = add i32 %35, 1
  store i32 %36, i32* %son, align 4
  br label %if_next_7
if_next_7:
  br label %while_cond_0
while_next_2:
  ret i32 0
}

define i32 @heap_sort(i32 %arg0, i32 %arg1) {
entry:
  %arr = alloca i32, align 4
  store i32 %arg0, i32* %arr, align 4
  %len = alloca i32, align 4
  store i32 %arg1, i32* %len, align 4
  %i = alloca i32, align 4
  %tmp = alloca i32, align 4
  %0 = load i32, i32* %len, align 4
  %1 = sdiv i32 %0, 2
  %2 = sub i32 %1, 1
  store i32 %2, i32* %i, align 4
  br label %while_cond_0
while_cond_0:
  %3 = load i32, i32* %i, align 4
  %4 = sub i32 0, 1
  %5 = icmp sgt i32 %3, %4
  br i1 %5, label %while_body_1, label %while_next_2
while_body_1:
  %6 = load i32, i32* %len, align 4
  %7 = sub i32 %6, 1
  store i32 %7, i32* %tmp, align 4
  %8 = load i32, i32* %arr, align 4
  %9 = load i32, i32* %i, align 4
  %10 = load i32, i32* %tmp, align 4
  %11 = call i32 @heap_ajust(i32 %8, i32 %9, i32 %10)
  store i32 %11, i32* %tmp, align 4
  %12 = load i32, i32* %i, align 4
  %13 = sub i32 %12, 1
  store i32 %13, i32* %i, align 4
  br label %while_cond_0
while_next_2:
  %14 = load i32, i32* %len, align 4
  %15 = sub i32 %14, 1
  store i32 %15, i32* %i, align 4
  br label %while_cond_3
while_cond_3:
  %16 = load i32, i32* %i, align 4
  %17 = icmp sgt i32 %16, 0
  br i1 %17, label %while_body_4, label %while_next_5
while_body_4:
  %tmp0 = alloca i32, align 4
  store i32 0, i32* %tmp0, align 4
  %18 = load i32, i32* %arr, align 4
  %19 = load i32, i32* %tmp0, align 4
  %20 = load i32, i32* %i, align 4
  %21 = call i32 @swap(i32 %18, i32 %19, i32 %20)
  store i32 %21, i32* %tmp, align 4
  %22 = load i32, i32* %i, align 4
  %23 = sub i32 %22, 1
  store i32 %23, i32* %tmp, align 4
  %24 = load i32, i32* %arr, align 4
  %25 = load i32, i32* %tmp0, align 4
  %26 = load i32, i32* %tmp, align 4
  %27 = call i32 @heap_ajust(i32 %24, i32 %25, i32 %26)
  store i32 %27, i32* %tmp, align 4
  %28 = load i32, i32* %i, align 4
  %29 = sub i32 %28, 1
  store i32 %29, i32* %i, align 4
  br label %while_cond_3
while_next_5:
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
  %10 = load [10 x i32], [10 x i32]* %a, align 4
  %11 = load i32, i32* @n, align 4
  %12 = call i32 @heap_sort([10 x i32] %10, i32 %11)
  store i32 %12, i32* %i, align 4
  br label %while_cond_0
while_cond_0:
  %13 = load i32, i32* %i, align 4
  %14 = load i32, i32* @n, align 4
  %15 = icmp slt i32 %13, %14
  br i1 %15, label %while_body_1, label %while_next_2
while_body_1:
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
  br label %while_cond_0
while_next_2:
  ret i32 0
}

declare void @putint(i32)

declare void @putch(i32)

