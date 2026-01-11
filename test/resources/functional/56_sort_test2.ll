; ModuleID = 'moudle'
source_filename = "moudle"

@n = global i32 zeroinitializer, align 4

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
  %10 = load [10 x i32], [10 x i32]* %a, align 4
  %11 = call i32 @insertsort([10 x i32] %10)
  store i32 %11, i32* %i, align 4
  br label %while_cond_0
while_cond_0:
  %12 = load i32, i32* %i, align 4
  %13 = load i32, i32* @n, align 4
  %14 = icmp slt i32 %12, %13
  br i1 %14, label %while_body_1, label %while_next_2
while_body_1:
  %tmp = alloca i32, align 4
  %15 = load i32, i32* %i, align 4
  %16 = getelementptr [10 x i32], [10 x i32]* %a, i32 0, i32 %15
  %17 = load i32, i32* %16, align 4
  store i32 %17, i32* %tmp, align 4
  %18 = load i32, i32* %tmp, align 4
  call void @putint(i32 %18)
  store i32 10, i32* %tmp, align 4
  %20 = load i32, i32* %tmp, align 4
  call void @putch(i32 %20)
  %22 = load i32, i32* %i, align 4
  %23 = add i32 %22, 1
  store i32 %23, i32* %i, align 4
  br label %while_cond_0
while_next_2:
  ret i32 0
}

declare void @putint(i32)

declare void @putch(i32)

