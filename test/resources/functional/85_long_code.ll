; ModuleID = 'moudle'
source_filename = "moudle"

@n = global i32 zeroinitializer, align 4

define i32 @bubblesort(i32 %arg0) {
entry:
  %arr = alloca i32, align 4
  store i32 %arg0, i32* %arr, align 4
  %i = alloca i32, align 4
  %j = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %while_cond_0
while_cond_0:
  %0 = load i32, i32* %i, align 4
  %1 = load i32, i32* @n, align 4
  %2 = sub i32 %1, 1
  %3 = icmp slt i32 %0, %2
  br i1 %3, label %while_body_1, label %while_next_2
while_body_1:
  store i32 0, i32* %j, align 4
  br label %while_cond_3
while_cond_3:
  %4 = load i32, i32* %j, align 4
  %5 = load i32, i32* @n, align 4
  %6 = load i32, i32* %i, align 4
  %7 = sub i32 %5, %6
  %8 = sub i32 %7, 1
  %9 = icmp slt i32 %4, %8
  br i1 %9, label %while_body_4, label %while_next_5
while_body_4:
  %10 = load i32, i32* %j, align 4
  %11 = getelementptr i32, i32* %arr, i32 %10
  %12 = load i32, i32* %11, align 4
  %13 = load i32, i32* %j, align 4
  %14 = add i32 %13, 1
  %15 = getelementptr i32, i32* %arr, i32 %14
  %16 = load i32, i32* %15, align 4
  %17 = icmp sgt i32 %12, %16
  br i1 %17, label %if_true_6, label %if_next_7
if_true_6:
  %tmp = alloca i32, align 4
  %18 = load i32, i32* %j, align 4
  %19 = add i32 %18, 1
  %20 = getelementptr i32, i32* %arr, i32 %19
  %21 = load i32, i32* %20, align 4
  store i32 %21, i32* %tmp, align 4
  %22 = load i32, i32* %j, align 4
  %23 = add i32 %22, 1
  %24 = getelementptr i32, i32* %arr, i32 %23
  %25 = load i32, i32* %j, align 4
  %26 = getelementptr i32, i32* %arr, i32 %25
  %27 = load i32, i32* %26, align 4
  store i32 %27, i32* %24, align 4
  %28 = load i32, i32* %j, align 4
  %29 = getelementptr i32, i32* %arr, i32 %28
  %30 = load i32, i32* %tmp, align 4
  store i32 %30, i32* %29, align 4
  br label %if_next_7
if_next_7:
  %31 = load i32, i32* %j, align 4
  %32 = add i32 %31, 1
  store i32 %32, i32* %j, align 4
  br label %while_cond_3
while_next_5:
  %33 = load i32, i32* %i, align 4
  %34 = add i32 %33, 1
  store i32 %34, i32* %i, align 4
  br label %while_cond_0
while_next_2:
  ret i32 0
}

define i32 @insertsort(i32 %arg0) {
entry:
  %a = alloca i32, align 4
  store i32 %arg0, i32* %a, align 4
  %i = alloca i32, align 4
  store i32 1, i32* %i, align 4
  br label %while_cond_0
while_cond_0:
  %0 = load i32, i32* %i, align 4
  %1 = load i32, i32* @n, align 4
  %2 = icmp slt i32 %0, %1
  br i1 %2, label %while_body_1, label %while_next_2
while_body_1:
  %temp = alloca i32, align 4
  %3 = load i32, i32* %i, align 4
  %4 = getelementptr i32, i32* %a, i32 %3
  %5 = load i32, i32* %4, align 4
  store i32 %5, i32* %temp, align 4
  %j = alloca i32, align 4
  %6 = load i32, i32* %i, align 4
  %7 = sub i32 %6, 1
  store i32 %7, i32* %j, align 4
  br label %while_cond_3
while_cond_3:
  %8 = load i32, i32* %j, align 4
  %9 = sub i32 0, 1
  %10 = icmp sgt i32 %8, %9
  %11 = load i32, i32* %temp, align 4
  %12 = load i32, i32* %j, align 4
  %13 = getelementptr i32, i32* %a, i32 %12
  %14 = load i32, i32* %13, align 4
  %15 = icmp slt i32 %11, %14
  %16 = and i1 %10, %15
  br i1 %16, label %while_body_4, label %while_next_5
while_body_4:
  %17 = load i32, i32* %j, align 4
  %18 = add i32 %17, 1
  %19 = getelementptr i32, i32* %a, i32 %18
  %20 = load i32, i32* %j, align 4
  %21 = getelementptr i32, i32* %a, i32 %20
  %22 = load i32, i32* %21, align 4
  store i32 %22, i32* %19, align 4
  %23 = load i32, i32* %j, align 4
  %24 = sub i32 %23, 1
  store i32 %24, i32* %j, align 4
  br label %while_cond_3
while_next_5:
  %25 = load i32, i32* %j, align 4
  %26 = add i32 %25, 1
  %27 = getelementptr i32, i32* %a, i32 %26
  %28 = load i32, i32* %temp, align 4
  store i32 %28, i32* %27, align 4
  %29 = load i32, i32* %i, align 4
  %30 = add i32 %29, 1
  store i32 %30, i32* %i, align 4
  br label %while_cond_0
while_next_2:
  ret i32 0
}

define i32 @QuickSort(i32 %arg0, i32 %arg1, i32 %arg2) {
entry:
  %arr = alloca i32, align 4
  store i32 %arg0, i32* %arr, align 4
  %low = alloca i32, align 4
  store i32 %arg1, i32* %low, align 4
  %high = alloca i32, align 4
  store i32 %arg2, i32* %high, align 4
  %0 = load i32, i32* %low, align 4
  %1 = load i32, i32* %high, align 4
  %2 = icmp slt i32 %0, %1
  br i1 %2, label %if_true_0, label %if_next_1
if_true_0:
  %i = alloca i32, align 4
  %3 = load i32, i32* %low, align 4
  store i32 %3, i32* %i, align 4
  %j = alloca i32, align 4
  %4 = load i32, i32* %high, align 4
  store i32 %4, i32* %j, align 4
  %k = alloca i32, align 4
  %5 = load i32, i32* %low, align 4
  %6 = getelementptr i32, i32* %arr, i32 %5
  %7 = load i32, i32* %6, align 4
  store i32 %7, i32* %k, align 4
  br label %while_cond_2
while_cond_2:
  %8 = load i32, i32* %i, align 4
  %9 = load i32, i32* %j, align 4
  %10 = icmp slt i32 %8, %9
  br i1 %10, label %while_body_3, label %while_next_4
while_body_3:
  br label %while_cond_5
while_cond_5:
  %11 = load i32, i32* %i, align 4
  %12 = load i32, i32* %j, align 4
  %13 = icmp slt i32 %11, %12
  %14 = load i32, i32* %j, align 4
  %15 = getelementptr i32, i32* %arr, i32 %14
  %16 = load i32, i32* %15, align 4
  %17 = load i32, i32* %k, align 4
  %18 = sub i32 %17, 1
  %19 = icmp sgt i32 %16, %18
  %20 = and i1 %13, %19
  br i1 %20, label %while_body_6, label %while_next_7
while_body_6:
  %21 = load i32, i32* %j, align 4
  %22 = sub i32 %21, 1
  store i32 %22, i32* %j, align 4
  br label %while_cond_5
while_next_7:
  %23 = load i32, i32* %i, align 4
  %24 = load i32, i32* %j, align 4
  %25 = icmp slt i32 %23, %24
  br i1 %25, label %if_true_8, label %if_next_9
if_true_8:
  %26 = load i32, i32* %i, align 4
  %27 = getelementptr i32, i32* %arr, i32 %26
  %28 = load i32, i32* %j, align 4
  %29 = getelementptr i32, i32* %arr, i32 %28
  %30 = load i32, i32* %29, align 4
  store i32 %30, i32* %27, align 4
  %31 = load i32, i32* %i, align 4
  %32 = add i32 %31, 1
  store i32 %32, i32* %i, align 4
  br label %if_next_9
if_next_9:
  br label %while_cond_10
while_cond_10:
  %33 = load i32, i32* %i, align 4
  %34 = load i32, i32* %j, align 4
  %35 = icmp slt i32 %33, %34
  %36 = load i32, i32* %i, align 4
  %37 = getelementptr i32, i32* %arr, i32 %36
  %38 = load i32, i32* %37, align 4
  %39 = load i32, i32* %k, align 4
  %40 = icmp slt i32 %38, %39
  %41 = and i1 %35, %40
  br i1 %41, label %while_body_11, label %while_next_12
while_body_11:
  %42 = load i32, i32* %i, align 4
  %43 = add i32 %42, 1
  store i32 %43, i32* %i, align 4
  br label %while_cond_10
while_next_12:
  %44 = load i32, i32* %i, align 4
  %45 = load i32, i32* %j, align 4
  %46 = icmp slt i32 %44, %45
  br i1 %46, label %if_true_13, label %if_next_14
if_true_13:
  %47 = load i32, i32* %j, align 4
  %48 = getelementptr i32, i32* %arr, i32 %47
  %49 = load i32, i32* %i, align 4
  %50 = getelementptr i32, i32* %arr, i32 %49
  %51 = load i32, i32* %50, align 4
  store i32 %51, i32* %48, align 4
  %52 = load i32, i32* %j, align 4
  %53 = sub i32 %52, 1
  store i32 %53, i32* %j, align 4
  br label %if_next_14
if_next_14:
  br label %while_cond_2
while_next_4:
  %54 = load i32, i32* %i, align 4
  %55 = getelementptr i32, i32* %arr, i32 %54
  %56 = load i32, i32* %k, align 4
  store i32 %56, i32* %55, align 4
  %tmp = alloca i32, align 4
  %57 = load i32, i32* %i, align 4
  %58 = sub i32 %57, 1
  store i32 %58, i32* %tmp, align 4
  %59 = load i32, i32* %arr, align 4
  %60 = load i32, i32* %low, align 4
  %61 = load i32, i32* %tmp, align 4
  %62 = call i32 @QuickSort(i32 %59, i32 %60, i32 %61)
  store i32 %62, i32* %tmp, align 4
  %63 = load i32, i32* %i, align 4
  %64 = add i32 %63, 1
  store i32 %64, i32* %tmp, align 4
  %65 = load i32, i32* %arr, align 4
  %66 = load i32, i32* %tmp, align 4
  %67 = load i32, i32* %high, align 4
  %68 = call i32 @QuickSort(i32 %65, i32 %66, i32 %67)
  store i32 %68, i32* %tmp, align 4
  br label %if_next_1
if_next_1:
  ret i32 0
}

define i32 @getMid(i32 %arg0) {
entry:
  %arr = alloca i32, align 4
  store i32 %arg0, i32* %arr, align 4
  %mid = alloca i32, align 4
  %0 = load i32, i32* @n, align 4
  %1 = srem i32 %0, 2
  %2 = icmp eq i32 %1, 0
  br i1 %2, label %if_true_0, label %if_false_1
if_true_0:
  %3 = load i32, i32* @n, align 4
  %4 = sdiv i32 %3, 2
  store i32 %4, i32* %mid, align 4
  %5 = load i32, i32* %mid, align 4
  %6 = getelementptr i32, i32* %arr, i32 %5
  %7 = load i32, i32* %6, align 4
  %8 = load i32, i32* %mid, align 4
  %9 = sub i32 %8, 1
  %10 = getelementptr i32, i32* %arr, i32 %9
  %11 = load i32, i32* %10, align 4
  %12 = add i32 %7, %11
  %13 = sdiv i32 %12, 2
  ret i32 %13
if_false_1:
  %14 = load i32, i32* @n, align 4
  %15 = sdiv i32 %14, 2
  store i32 %15, i32* %mid, align 4
  %16 = load i32, i32* %mid, align 4
  %17 = getelementptr i32, i32* %arr, i32 %16
  %18 = load i32, i32* %17, align 4
  ret i32 %18
if_next_2:
  ret i32 0
}

define i32 @getMost(i32 %arg0) {
entry:
  %arr = alloca i32, align 4
  store i32 %arg0, i32* %arr, align 4
  %count = alloca [1000 x i32], align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %while_cond_0
while_cond_0:
  %0 = load i32, i32* %i, align 4
  %1 = icmp slt i32 %0, 1000
  br i1 %1, label %while_body_1, label %while_next_2
while_body_1:
  %2 = load i32, i32* %i, align 4
  %3 = getelementptr [1000 x i32], [1000 x i32]* %count, i32 0, i32 %2
  store i32 0, i32* %3, align 4
  %4 = load i32, i32* %i, align 4
  %5 = add i32 %4, 1
  store i32 %5, i32* %i, align 4
  br label %while_cond_0
while_next_2:
  store i32 0, i32* %i, align 4
  %max = alloca i32, align 4
  %number = alloca i32, align 4
  store i32 0, i32* %max, align 4
  br label %while_cond_3
while_cond_3:
  %6 = load i32, i32* %i, align 4
  %7 = load i32, i32* @n, align 4
  %8 = icmp slt i32 %6, %7
  br i1 %8, label %while_body_4, label %while_next_5
while_body_4:
  %num = alloca i32, align 4
  %9 = load i32, i32* %i, align 4
  %10 = getelementptr i32, i32* %arr, i32 %9
  %11 = load i32, i32* %10, align 4
  store i32 %11, i32* %num, align 4
  %12 = load i32, i32* %num, align 4
  %13 = getelementptr [1000 x i32], [1000 x i32]* %count, i32 0, i32 %12
  %14 = load i32, i32* %num, align 4
  %15 = getelementptr [1000 x i32], [1000 x i32]* %count, i32 0, i32 %14
  %16 = load i32, i32* %15, align 4
  %17 = add i32 %16, 1
  store i32 %17, i32* %13, align 4
  %18 = load i32, i32* %num, align 4
  %19 = getelementptr [1000 x i32], [1000 x i32]* %count, i32 0, i32 %18
  %20 = load i32, i32* %19, align 4
  %21 = load i32, i32* %max, align 4
  %22 = icmp sgt i32 %20, %21
  br i1 %22, label %if_true_6, label %if_next_7
if_true_6:
  %23 = load i32, i32* %num, align 4
  %24 = getelementptr [1000 x i32], [1000 x i32]* %count, i32 0, i32 %23
  %25 = load i32, i32* %24, align 4
  store i32 %25, i32* %max, align 4
  %26 = load i32, i32* %num, align 4
  store i32 %26, i32* %number, align 4
  br label %if_next_7
if_next_7:
  %27 = load i32, i32* %i, align 4
  %28 = add i32 %27, 1
  store i32 %28, i32* %i, align 4
  br label %while_cond_3
while_next_5:
  %29 = load i32, i32* %number, align 4
  ret i32 %29
}

define i32 @revert(i32 %arg0) {
entry:
  %arr = alloca i32, align 4
  store i32 %arg0, i32* %arr, align 4
  %temp = alloca i32, align 4
  %i = alloca i32, align 4
  %j = alloca i32, align 4
  store i32 0, i32* %i, align 4
  store i32 0, i32* %j, align 4
  br label %while_cond_0
while_cond_0:
  %0 = load i32, i32* %i, align 4
  %1 = load i32, i32* %j, align 4
  %2 = icmp slt i32 %0, %1
  br i1 %2, label %while_body_1, label %while_next_2
while_body_1:
  %3 = load i32, i32* %i, align 4
  %4 = getelementptr i32, i32* %arr, i32 %3
  %5 = load i32, i32* %4, align 4
  store i32 %5, i32* %temp, align 4
  %6 = load i32, i32* %i, align 4
  %7 = getelementptr i32, i32* %arr, i32 %6
  %8 = load i32, i32* %j, align 4
  %9 = getelementptr i32, i32* %arr, i32 %8
  %10 = load i32, i32* %9, align 4
  store i32 %10, i32* %7, align 4
  %11 = load i32, i32* %j, align 4
  %12 = getelementptr i32, i32* %arr, i32 %11
  %13 = load i32, i32* %temp, align 4
  store i32 %13, i32* %12, align 4
  %14 = load i32, i32* %i, align 4
  %15 = add i32 %14, 1
  store i32 %15, i32* %i, align 4
  %16 = load i32, i32* %j, align 4
  %17 = sub i32 %16, 1
  store i32 %17, i32* %j, align 4
  br label %while_cond_0
while_next_2:
  ret i32 0
}

define i32 @arrCopy(i32 %arg0, i32 %arg1) {
entry:
  %src = alloca i32, align 4
  store i32 %arg0, i32* %src, align 4
  %target = alloca i32, align 4
  store i32 %arg1, i32* %target, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %while_cond_0
while_cond_0:
  %0 = load i32, i32* %i, align 4
  %1 = load i32, i32* @n, align 4
  %2 = icmp slt i32 %0, %1
  br i1 %2, label %while_body_1, label %while_next_2
while_body_1:
  %3 = load i32, i32* %i, align 4
  %4 = getelementptr i32, i32* %target, i32 %3
  %5 = load i32, i32* %i, align 4
  %6 = getelementptr i32, i32* %src, i32 %5
  %7 = load i32, i32* %6, align 4
  store i32 %7, i32* %4, align 4
  %8 = load i32, i32* %i, align 4
  %9 = add i32 %8, 1
  store i32 %9, i32* %i, align 4
  br label %while_cond_0
while_next_2:
  ret i32 0
}

define i32 @calSum(i32 %arg0, i32 %arg1) {
entry:
  %arr = alloca i32, align 4
  store i32 %arg0, i32* %arr, align 4
  %stride = alloca i32, align 4
  store i32 %arg1, i32* %stride, align 4
  %sum = alloca i32, align 4
  store i32 0, i32* %sum, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %while_cond_0
while_cond_0:
  %0 = load i32, i32* %i, align 4
  %1 = load i32, i32* @n, align 4
  %2 = icmp slt i32 %0, %1
  br i1 %2, label %while_body_1, label %while_next_2
while_body_1:
  %3 = load i32, i32* %sum, align 4
  %4 = load i32, i32* %i, align 4
  %5 = getelementptr i32, i32* %arr, i32 %4
  %6 = load i32, i32* %5, align 4
  %7 = add i32 %3, %6
  store i32 %7, i32* %sum, align 4
  %8 = load i32, i32* %i, align 4
  %9 = load i32, i32* %stride, align 4
  %10 = srem i32 %8, %9
  %11 = load i32, i32* %stride, align 4
  %12 = sub i32 %11, 1
  %13 = icmp ne i32 %10, %12
  br i1 %13, label %if_true_3, label %if_false_4
if_true_3:
  %14 = load i32, i32* %i, align 4
  %15 = getelementptr i32, i32* %arr, i32 %14
  store i32 0, i32* %15, align 4
  br label %if_next_5
if_false_4:
  %16 = load i32, i32* %i, align 4
  %17 = getelementptr i32, i32* %arr, i32 %16
  %18 = load i32, i32* %sum, align 4
  store i32 %18, i32* %17, align 4
  store i32 0, i32* %sum, align 4
  br label %if_next_5
if_next_5:
  %19 = load i32, i32* %i, align 4
  %20 = add i32 %19, 1
  store i32 %20, i32* %i, align 4
  br label %while_cond_0
while_next_2:
  ret i32 0
}

define i32 @avgPooling(i32 %arg0, i32 %arg1) {
entry:
  %arr = alloca i32, align 4
  store i32 %arg0, i32* %arr, align 4
  %stride = alloca i32, align 4
  store i32 %arg1, i32* %stride, align 4
  %sum = alloca i32, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  store i32 0, i32* %sum, align 4
  %lastnum = alloca i32, align 4
  br label %while_cond_0
while_cond_0:
  %0 = load i32, i32* %i, align 4
  %1 = load i32, i32* @n, align 4
  %2 = icmp slt i32 %0, %1
  br i1 %2, label %while_body_1, label %while_next_2
while_body_1:
  %3 = load i32, i32* %i, align 4
  %4 = load i32, i32* %stride, align 4
  %5 = sub i32 %4, 1
  %6 = icmp slt i32 %3, %5
  br i1 %6, label %if_true_3, label %if_false_4
if_true_3:
  %7 = load i32, i32* %sum, align 4
  %8 = load i32, i32* %i, align 4
  %9 = getelementptr i32, i32* %arr, i32 %8
  %10 = load i32, i32* %9, align 4
  %11 = add i32 %7, %10
  store i32 %11, i32* %sum, align 4
  br label %if_next_5
if_false_4:
  %12 = load i32, i32* %i, align 4
  %13 = load i32, i32* %stride, align 4
  %14 = sub i32 %13, 1
  %15 = icmp eq i32 %12, %14
  br i1 %15, label %if_true_6, label %if_false_7
if_true_6:
  %16 = getelementptr i32, i32* %arr, i32 0
  %17 = load i32, i32* %16, align 4
  store i32 %17, i32* %lastnum, align 4
  %18 = getelementptr i32, i32* %arr, i32 0
  %19 = load i32, i32* %sum, align 4
  %20 = load i32, i32* %stride, align 4
  %21 = sdiv i32 %19, %20
  store i32 %21, i32* %18, align 4
  br label %if_next_8
if_false_7:
  %22 = load i32, i32* %sum, align 4
  %23 = load i32, i32* %i, align 4
  %24 = getelementptr i32, i32* %arr, i32 %23
  %25 = load i32, i32* %24, align 4
  %26 = add i32 %22, %25
  %27 = load i32, i32* %lastnum, align 4
  %28 = sub i32 %26, %27
  store i32 %28, i32* %sum, align 4
  %29 = load i32, i32* %i, align 4
  %30 = load i32, i32* %stride, align 4
  %31 = sub i32 %29, %30
  %32 = add i32 %31, 1
  %33 = getelementptr i32, i32* %arr, i32 %32
  %34 = load i32, i32* %33, align 4
  store i32 %34, i32* %lastnum, align 4
  %35 = load i32, i32* %i, align 4
  %36 = load i32, i32* %stride, align 4
  %37 = sub i32 %35, %36
  %38 = add i32 %37, 1
  %39 = getelementptr i32, i32* %arr, i32 %38
  %40 = load i32, i32* %sum, align 4
  %41 = load i32, i32* %stride, align 4
  %42 = sdiv i32 %40, %41
  store i32 %42, i32* %39, align 4
  br label %if_next_8
if_next_8:
  br label %if_next_5
if_next_5:
  %43 = load i32, i32* %i, align 4
  %44 = add i32 %43, 1
  store i32 %44, i32* %i, align 4
  br label %while_cond_0
while_next_2:
  %45 = load i32, i32* @n, align 4
  %46 = load i32, i32* %stride, align 4
  %47 = sub i32 %45, %46
  %48 = add i32 %47, 1
  store i32 %48, i32* %i, align 4
  br label %while_cond_9
while_cond_9:
  %49 = load i32, i32* %i, align 4
  %50 = load i32, i32* @n, align 4
  %51 = icmp slt i32 %49, %50
  br i1 %51, label %while_body_10, label %while_next_11
while_body_10:
  %52 = load i32, i32* %i, align 4
  %53 = getelementptr i32, i32* %arr, i32 %52
  store i32 0, i32* %53, align 4
  %54 = load i32, i32* %i, align 4
  %55 = add i32 %54, 1
  store i32 %55, i32* %i, align 4
  br label %while_cond_9
while_next_11:
  ret i32 0
}

define i32 @main() {
entry:
  store i32 32, i32* @n, align 4
  %arr = alloca [32 x i32], align 4
  %result = alloca [32 x i32], align 4
  %0 = getelementptr [32 x i32], [32 x i32]* %arr, i32 0, i32 0
  store i32 7, i32* %0, align 4
  %1 = getelementptr [32 x i32], [32 x i32]* %arr, i32 0, i32 1
  store i32 23, i32* %1, align 4
  %2 = getelementptr [32 x i32], [32 x i32]* %arr, i32 0, i32 2
  store i32 89, i32* %2, align 4
  %3 = getelementptr [32 x i32], [32 x i32]* %arr, i32 0, i32 3
  store i32 26, i32* %3, align 4
  %4 = getelementptr [32 x i32], [32 x i32]* %arr, i32 0, i32 4
  store i32 282, i32* %4, align 4
  %5 = getelementptr [32 x i32], [32 x i32]* %arr, i32 0, i32 5
  store i32 254, i32* %5, align 4
  %6 = getelementptr [32 x i32], [32 x i32]* %arr, i32 0, i32 6
  store i32 27, i32* %6, align 4
  %7 = getelementptr [32 x i32], [32 x i32]* %arr, i32 0, i32 7
  store i32 5, i32* %7, align 4
  %8 = getelementptr [32 x i32], [32 x i32]* %arr, i32 0, i32 8
  store i32 83, i32* %8, align 4
  %9 = getelementptr [32 x i32], [32 x i32]* %arr, i32 0, i32 9
  store i32 273, i32* %9, align 4
  %10 = getelementptr [32 x i32], [32 x i32]* %arr, i32 0, i32 10
  store i32 574, i32* %10, align 4
  %11 = getelementptr [32 x i32], [32 x i32]* %arr, i32 0, i32 11
  store i32 905, i32* %11, align 4
  %12 = getelementptr [32 x i32], [32 x i32]* %arr, i32 0, i32 12
  store i32 354, i32* %12, align 4
  %13 = getelementptr [32 x i32], [32 x i32]* %arr, i32 0, i32 13
  store i32 657, i32* %13, align 4
  %14 = getelementptr [32 x i32], [32 x i32]* %arr, i32 0, i32 14
  store i32 935, i32* %14, align 4
  %15 = getelementptr [32 x i32], [32 x i32]* %arr, i32 0, i32 15
  store i32 264, i32* %15, align 4
  %16 = getelementptr [32 x i32], [32 x i32]* %arr, i32 0, i32 16
  store i32 639, i32* %16, align 4
  %17 = getelementptr [32 x i32], [32 x i32]* %arr, i32 0, i32 17
  store i32 459, i32* %17, align 4
  %18 = getelementptr [32 x i32], [32 x i32]* %arr, i32 0, i32 18
  store i32 29, i32* %18, align 4
  %19 = getelementptr [32 x i32], [32 x i32]* %arr, i32 0, i32 19
  store i32 68, i32* %19, align 4
  %20 = getelementptr [32 x i32], [32 x i32]* %arr, i32 0, i32 20
  store i32 929, i32* %20, align 4
  %21 = getelementptr [32 x i32], [32 x i32]* %arr, i32 0, i32 21
  store i32 756, i32* %21, align 4
  %22 = getelementptr [32 x i32], [32 x i32]* %arr, i32 0, i32 22
  store i32 452, i32* %22, align 4
  %23 = getelementptr [32 x i32], [32 x i32]* %arr, i32 0, i32 23
  store i32 279, i32* %23, align 4
  %24 = getelementptr [32 x i32], [32 x i32]* %arr, i32 0, i32 24
  store i32 58, i32* %24, align 4
  %25 = getelementptr [32 x i32], [32 x i32]* %arr, i32 0, i32 25
  store i32 87, i32* %25, align 4
  %26 = getelementptr [32 x i32], [32 x i32]* %arr, i32 0, i32 26
  store i32 96, i32* %26, align 4
  %27 = getelementptr [32 x i32], [32 x i32]* %arr, i32 0, i32 27
  store i32 36, i32* %27, align 4
  %28 = getelementptr [32 x i32], [32 x i32]* %arr, i32 0, i32 28
  store i32 39, i32* %28, align 4
  %29 = getelementptr [32 x i32], [32 x i32]* %arr, i32 0, i32 29
  store i32 28, i32* %29, align 4
  %30 = getelementptr [32 x i32], [32 x i32]* %arr, i32 0, i32 30
  store i32 1, i32* %30, align 4
  %31 = getelementptr [32 x i32], [32 x i32]* %arr, i32 0, i32 31
  store i32 290, i32* %31, align 4
  %t = alloca i32, align 4
  %32 = load [32 x i32], [32 x i32]* %arr, align 4
  %33 = load [32 x i32], [32 x i32]* %result, align 4
  %34 = call i32 @arrCopy([32 x i32] %32, [32 x i32] %33)
  store i32 %34, i32* %t, align 4
  %35 = load [32 x i32], [32 x i32]* %result, align 4
  %36 = call i32 @revert([32 x i32] %35)
  store i32 %36, i32* %t, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %while_cond_0
while_cond_0:
  %37 = load i32, i32* %i, align 4
  %38 = icmp slt i32 %37, 32
  br i1 %38, label %while_body_1, label %while_next_2
while_body_1:
  %39 = load i32, i32* %i, align 4
  %40 = getelementptr [32 x i32], [32 x i32]* %result, i32 0, i32 %39
  %41 = load i32, i32* %40, align 4
  store i32 %41, i32* %t, align 4
  %42 = load i32, i32* %t, align 4
  call void @putint(i32 %42)
  %44 = load i32, i32* %i, align 4
  %45 = add i32 %44, 1
  store i32 %45, i32* %i, align 4
  br label %while_cond_0
while_next_2:
  %46 = load [32 x i32], [32 x i32]* %result, align 4
  %47 = call i32 @bubblesort([32 x i32] %46)
  store i32 %47, i32* %t, align 4
  store i32 0, i32* %i, align 4
  br label %while_cond_3
while_cond_3:
  %48 = load i32, i32* %i, align 4
  %49 = icmp slt i32 %48, 32
  br i1 %49, label %while_body_4, label %while_next_5
while_body_4:
  %50 = load i32, i32* %i, align 4
  %51 = getelementptr [32 x i32], [32 x i32]* %result, i32 0, i32 %50
  %52 = load i32, i32* %51, align 4
  store i32 %52, i32* %t, align 4
  %53 = load i32, i32* %t, align 4
  call void @putint(i32 %53)
  %55 = load i32, i32* %i, align 4
  %56 = add i32 %55, 1
  store i32 %56, i32* %i, align 4
  br label %while_cond_3
while_next_5:
  %57 = load [32 x i32], [32 x i32]* %result, align 4
  %58 = call i32 @getMid([32 x i32] %57)
  store i32 %58, i32* %t, align 4
  %59 = load i32, i32* %t, align 4
  call void @putint(i32 %59)
  %61 = load [32 x i32], [32 x i32]* %result, align 4
  %62 = call i32 @getMost([32 x i32] %61)
  store i32 %62, i32* %t, align 4
  %63 = load i32, i32* %t, align 4
  call void @putint(i32 %63)
  %65 = load [32 x i32], [32 x i32]* %arr, align 4
  %66 = load [32 x i32], [32 x i32]* %result, align 4
  %67 = call i32 @arrCopy([32 x i32] %65, [32 x i32] %66)
  store i32 %67, i32* %t, align 4
  %68 = load [32 x i32], [32 x i32]* %result, align 4
  %69 = call i32 @bubblesort([32 x i32] %68)
  store i32 %69, i32* %t, align 4
  store i32 0, i32* %i, align 4
  br label %while_cond_6
while_cond_6:
  %70 = load i32, i32* %i, align 4
  %71 = icmp slt i32 %70, 32
  br i1 %71, label %while_body_7, label %while_next_8
while_body_7:
  %72 = load i32, i32* %i, align 4
  %73 = getelementptr [32 x i32], [32 x i32]* %result, i32 0, i32 %72
  %74 = load i32, i32* %73, align 4
  store i32 %74, i32* %t, align 4
  %75 = load i32, i32* %t, align 4
  call void @putint(i32 %75)
  %77 = load i32, i32* %i, align 4
  %78 = add i32 %77, 1
  store i32 %78, i32* %i, align 4
  br label %while_cond_6
while_next_8:
  %79 = load [32 x i32], [32 x i32]* %arr, align 4
  %80 = load [32 x i32], [32 x i32]* %result, align 4
  %81 = call i32 @arrCopy([32 x i32] %79, [32 x i32] %80)
  store i32 %81, i32* %t, align 4
  %82 = load [32 x i32], [32 x i32]* %result, align 4
  %83 = call i32 @insertsort([32 x i32] %82)
  store i32 %83, i32* %t, align 4
  store i32 0, i32* %i, align 4
  br label %while_cond_9
while_cond_9:
  %84 = load i32, i32* %i, align 4
  %85 = icmp slt i32 %84, 32
  br i1 %85, label %while_body_10, label %while_next_11
while_body_10:
  %86 = load i32, i32* %i, align 4
  %87 = getelementptr [32 x i32], [32 x i32]* %result, i32 0, i32 %86
  %88 = load i32, i32* %87, align 4
  store i32 %88, i32* %t, align 4
  %89 = load i32, i32* %t, align 4
  call void @putint(i32 %89)
  %91 = load i32, i32* %i, align 4
  %92 = add i32 %91, 1
  store i32 %92, i32* %i, align 4
  br label %while_cond_9
while_next_11:
  %93 = load [32 x i32], [32 x i32]* %arr, align 4
  %94 = load [32 x i32], [32 x i32]* %result, align 4
  %95 = call i32 @arrCopy([32 x i32] %93, [32 x i32] %94)
  store i32 %95, i32* %t, align 4
  store i32 0, i32* %i, align 4
  store i32 31, i32* %t, align 4
  %96 = load [32 x i32], [32 x i32]* %result, align 4
  %97 = load i32, i32* %i, align 4
  %98 = load i32, i32* %t, align 4
  %99 = call i32 @QuickSort([32 x i32] %96, i32 %97, i32 %98)
  store i32 %99, i32* %t, align 4
  br label %while_cond_12
while_cond_12:
  %100 = load i32, i32* %i, align 4
  %101 = icmp slt i32 %100, 32
  br i1 %101, label %while_body_13, label %while_next_14
while_body_13:
  %102 = load i32, i32* %i, align 4
  %103 = getelementptr [32 x i32], [32 x i32]* %result, i32 0, i32 %102
  %104 = load i32, i32* %103, align 4
  store i32 %104, i32* %t, align 4
  %105 = load i32, i32* %t, align 4
  call void @putint(i32 %105)
  %107 = load i32, i32* %i, align 4
  %108 = add i32 %107, 1
  store i32 %108, i32* %i, align 4
  br label %while_cond_12
while_next_14:
  %109 = load [32 x i32], [32 x i32]* %arr, align 4
  %110 = load [32 x i32], [32 x i32]* %result, align 4
  %111 = call i32 @arrCopy([32 x i32] %109, [32 x i32] %110)
  store i32 %111, i32* %t, align 4
  %112 = load [32 x i32], [32 x i32]* %result, align 4
  %113 = call i32 @calSum([32 x i32] %112, i32 4)
  store i32 %113, i32* %t, align 4
  store i32 0, i32* %i, align 4
  br label %while_cond_15
while_cond_15:
  %114 = load i32, i32* %i, align 4
  %115 = icmp slt i32 %114, 32
  br i1 %115, label %while_body_16, label %while_next_17
while_body_16:
  %116 = load i32, i32* %i, align 4
  %117 = getelementptr [32 x i32], [32 x i32]* %result, i32 0, i32 %116
  %118 = load i32, i32* %117, align 4
  store i32 %118, i32* %t, align 4
  %119 = load i32, i32* %t, align 4
  call void @putint(i32 %119)
  %121 = load i32, i32* %i, align 4
  %122 = add i32 %121, 1
  store i32 %122, i32* %i, align 4
  br label %while_cond_15
while_next_17:
  %123 = load [32 x i32], [32 x i32]* %arr, align 4
  %124 = load [32 x i32], [32 x i32]* %result, align 4
  %125 = call i32 @arrCopy([32 x i32] %123, [32 x i32] %124)
  store i32 %125, i32* %t, align 4
  %126 = load [32 x i32], [32 x i32]* %result, align 4
  %127 = call i32 @avgPooling([32 x i32] %126, i32 3)
  store i32 %127, i32* %t, align 4
  store i32 0, i32* %i, align 4
  br label %while_cond_18
while_cond_18:
  %128 = load i32, i32* %i, align 4
  %129 = icmp slt i32 %128, 32
  br i1 %129, label %while_body_19, label %while_next_20
while_body_19:
  %130 = load i32, i32* %i, align 4
  %131 = getelementptr [32 x i32], [32 x i32]* %result, i32 0, i32 %130
  %132 = load i32, i32* %131, align 4
  store i32 %132, i32* %t, align 4
  %133 = load i32, i32* %t, align 4
  call void @putint(i32 %133)
  %135 = load i32, i32* %i, align 4
  %136 = add i32 %135, 1
  store i32 %136, i32* %i, align 4
  br label %while_cond_18
while_next_20:
  ret i32 0
}

declare void @putint(i32)

