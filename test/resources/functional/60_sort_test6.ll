; ModuleID = 'moudle'
source_filename = "moudle"

@n = global i32 zeroinitializer, align 4

define i32 @counting_sort(i32 %arg0, i32 %arg1, i32 %arg2) {
entry:
  %ini_arr = alloca i32, align 4
  store i32 %arg0, i32* %ini_arr, align 4
  %sorted_arr = alloca i32, align 4
  store i32 %arg1, i32* %sorted_arr, align 4
  %n = alloca i32, align 4
  store i32 %arg2, i32* %n, align 4
  %count_arr = alloca [10 x i32], align 4
  %i = alloca i32, align 4
  %j = alloca i32, align 4
  %k = alloca i32, align 4
  store i32 0, i32* %k, align 4
  store i32 0, i32* %i, align 4
  store i32 0, i32* %j, align 4
  br label %while_cond_0
while_cond_0:
  %0 = load i32, i32* %k, align 4
  %1 = icmp slt i32 %0, 10
  br i1 %1, label %while_body_1, label %while_next_2
while_body_1:
  %2 = load i32, i32* %k, align 4
  %3 = getelementptr [10 x i32], [10 x i32]* %count_arr, i32 0, i32 %2
  store i32 0, i32* %3, align 4
  %4 = load i32, i32* %k, align 4
  %5 = add i32 %4, 1
  store i32 %5, i32* %k, align 4
  br label %while_cond_0
while_next_2:
  br label %while_cond_3
while_cond_3:
  %6 = load i32, i32* %i, align 4
  %7 = load i32, i32* %n, align 4
  %8 = icmp slt i32 %6, %7
  br i1 %8, label %while_body_4, label %while_next_5
while_body_4:
  %9 = load i32, i32* %i, align 4
  %10 = getelementptr i32, i32* %ini_arr, i32 %9
  %11 = load i32, i32* %10, align 4
  %12 = getelementptr [10 x i32], [10 x i32]* %count_arr, i32 0, i32 %11
  %13 = load i32, i32* %i, align 4
  %14 = getelementptr i32, i32* %ini_arr, i32 %13
  %15 = load i32, i32* %14, align 4
  %16 = getelementptr [10 x i32], [10 x i32]* %count_arr, i32 0, i32 %15
  %17 = load i32, i32* %16, align 4
  %18 = add i32 %17, 1
  store i32 %18, i32* %12, align 4
  %19 = load i32, i32* %i, align 4
  %20 = add i32 %19, 1
  store i32 %20, i32* %i, align 4
  br label %while_cond_3
while_next_5:
  store i32 1, i32* %k, align 4
  br label %while_cond_6
while_cond_6:
  %21 = load i32, i32* %k, align 4
  %22 = icmp slt i32 %21, 10
  br i1 %22, label %while_body_7, label %while_next_8
while_body_7:
  %23 = load i32, i32* %k, align 4
  %24 = getelementptr [10 x i32], [10 x i32]* %count_arr, i32 0, i32 %23
  %25 = load i32, i32* %k, align 4
  %26 = getelementptr [10 x i32], [10 x i32]* %count_arr, i32 0, i32 %25
  %27 = load i32, i32* %26, align 4
  %28 = load i32, i32* %k, align 4
  %29 = sub i32 %28, 1
  %30 = getelementptr [10 x i32], [10 x i32]* %count_arr, i32 0, i32 %29
  %31 = load i32, i32* %30, align 4
  %32 = add i32 %27, %31
  store i32 %32, i32* %24, align 4
  %33 = load i32, i32* %k, align 4
  %34 = add i32 %33, 1
  store i32 %34, i32* %k, align 4
  br label %while_cond_6
while_next_8:
  %35 = load i32, i32* %n, align 4
  store i32 %35, i32* %j, align 4
  br label %while_cond_9
while_cond_9:
  %36 = load i32, i32* %j, align 4
  %37 = icmp sgt i32 %36, 0
  br i1 %37, label %while_body_10, label %while_next_11
while_body_10:
  %38 = load i32, i32* %j, align 4
  %39 = sub i32 %38, 1
  %40 = getelementptr i32, i32* %ini_arr, i32 %39
  %41 = load i32, i32* %40, align 4
  %42 = getelementptr [10 x i32], [10 x i32]* %count_arr, i32 0, i32 %41
  %43 = load i32, i32* %j, align 4
  %44 = sub i32 %43, 1
  %45 = getelementptr i32, i32* %ini_arr, i32 %44
  %46 = load i32, i32* %45, align 4
  %47 = getelementptr [10 x i32], [10 x i32]* %count_arr, i32 0, i32 %46
  %48 = load i32, i32* %47, align 4
  %49 = sub i32 %48, 1
  store i32 %49, i32* %42, align 4
  %50 = load i32, i32* %j, align 4
  %51 = sub i32 %50, 1
  %52 = getelementptr i32, i32* %ini_arr, i32 %51
  %53 = load i32, i32* %52, align 4
  %54 = getelementptr [10 x i32], [10 x i32]* %count_arr, i32 0, i32 %53
  %55 = load i32, i32* %54, align 4
  %56 = getelementptr i32, i32* %sorted_arr, i32 %55
  %57 = load i32, i32* %j, align 4
  %58 = sub i32 %57, 1
  %59 = getelementptr i32, i32* %ini_arr, i32 %58
  %60 = load i32, i32* %59, align 4
  store i32 %60, i32* %56, align 4
  %61 = load i32, i32* %j, align 4
  %62 = sub i32 %61, 1
  store i32 %62, i32* %j, align 4
  br label %while_cond_9
while_next_11:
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
  %b = alloca [10 x i32], align 4
  %10 = load [10 x i32], [10 x i32]* %a, align 4
  %11 = load [10 x i32], [10 x i32]* %b, align 4
  %12 = load i32, i32* @n, align 4
  %13 = call i32 @counting_sort([10 x i32] %10, [10 x i32] %11, i32 %12)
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
  %18 = getelementptr [10 x i32], [10 x i32]* %b, i32 0, i32 %17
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

