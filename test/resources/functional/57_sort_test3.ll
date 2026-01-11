; ModuleID = 'moudle'
source_filename = "moudle"

@n = global i32 zeroinitializer, align 4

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
  %tmp = alloca i32, align 4
  store i32 9, i32* %tmp, align 4
  %10 = load [10 x i32], [10 x i32]* %a, align 4
  %11 = load i32, i32* %i, align 4
  %12 = load i32, i32* %tmp, align 4
  %13 = call i32 @QuickSort([10 x i32] %10, i32 %11, i32 %12)
  store i32 %13, i32* %i, align 4
  br label %while_cond_0
while_cond_0:
  %14 = load i32, i32* %i, align 4
  %15 = load i32, i32* @n, align 4
  %16 = icmp slt i32 %14, %15
  br i1 %16, label %while_body_1, label %while_next_2
while_body_1:
  %tmp = alloca i32, align 4
  %17 = load i32, i32* %i, align 4
  %18 = getelementptr [10 x i32], [10 x i32]* %a, i32 0, i32 %17
  %19 = load i32, i32* %18, align 4
  store i32 %19, i32* %tmp, align 4
  %20 = load i32, i32* %tmp, align 4
  call void @putint(i32 %20)
  store i32 10, i32* %tmp, align 4
  %22 = load i32, i32* %tmp, align 4
  call void @putch(i32 %22)
  %24 = load i32, i32* %i, align 4
  %25 = add i32 %24, 1
  store i32 %25, i32* %i, align 4
  br label %while_cond_0
while_next_2:
  ret i32 0
}

declare void @putint(i32)

declare void @putch(i32)

