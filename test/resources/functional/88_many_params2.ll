; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @func(i32 %arg0, i32 %arg1, i32 %arg2, i32 %arg3, i32 %arg4, i32 %arg5, i32 %arg6, i32 %arg7, i32 %arg8) {
entry:
  %a = alloca i32, align 4
  store i32 %arg0, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 %arg1, i32* %b, align 4
  %c = alloca i32, align 4
  store i32 %arg2, i32* %c, align 4
  %d = alloca i32, align 4
  store i32 %arg3, i32* %d, align 4
  %e = alloca i32, align 4
  store i32 %arg4, i32* %e, align 4
  %f = alloca i32, align 4
  store i32 %arg5, i32* %f, align 4
  %g = alloca i32, align 4
  store i32 %arg6, i32* %g, align 4
  %h = alloca i32, align 4
  store i32 %arg7, i32* %h, align 4
  %i = alloca i32, align 4
  store i32 %arg8, i32* %i, align 4
  %index = alloca i32, align 4
  store i32 0, i32* %index, align 4
  br label %while_cond_0
while_cond_0:
  %0 = load i32, i32* %index, align 4
  %1 = icmp slt i32 %0, 10
  br i1 %1, label %while_body_1, label %while_next_2
while_body_1:
  %2 = load i32, i32* %a, align 4
  %3 = load i32, i32* %index, align 4
  %4 = getelementptr i32, i32* %b, i32 %2, i32 %3
  %5 = load i32, i32* %4, align 4
  call void @putint(i32 %5)
  %7 = load i32, i32* %index, align 4
  %8 = add i32 %7, 1
  store i32 %8, i32* %index, align 4
  br label %while_cond_0
while_next_2:
  call void @putch(i32 10)
  %10 = load i32, i32* %c, align 4
  %11 = getelementptr i32, i32* %d, i32 %10
  %12 = load i32, i32* %11, align 4
  call void @putint(i32 %12)
  call void @putch(i32 10)
  br label %while_cond_3
while_cond_3:
  %15 = load i32, i32* %i, align 4
  %16 = icmp slt i32 %15, 10
  br i1 %16, label %while_body_4, label %while_next_5
while_body_4:
  %17 = load i32, i32* %i, align 4
  %18 = getelementptr i32, i32* %g, i32 %17
  %19 = load i32, i32* %h, align 4
  %20 = mul i32 %19, 128875
  %21 = srem i32 %20, 3724
  store i32 %21, i32* %18, align 4
  %22 = load i32, i32* %i, align 4
  %23 = add i32 %22, 1
  store i32 %23, i32* %i, align 4
  %24 = load i32, i32* %h, align 4
  %25 = add i32 %24, 7
  store i32 %25, i32* %h, align 4
  br label %while_cond_3
while_next_5:
  %26 = load i32, i32* %e, align 4
  %27 = load i32, i32* %f, align 4
  %28 = add i32 %26, %27
  ret i32 %28
}

declare void @putint(i32)

declare void @putch(i32)

define i32 @main() {
entry:
  %a = alloca [61 x [67 x i32]], align 4
  %b = alloca [53 x [59 x i32]], align 4
  %0 = getelementptr [61 x [67 x i32]], [61 x [67 x i32]]* %a, i32 0, i32 17, i32 1
  store i32 6, i32* %0, align 4
  %1 = getelementptr [61 x [67 x i32]], [61 x [67 x i32]]* %a, i32 0, i32 17, i32 3
  store i32 7, i32* %1, align 4
  %2 = getelementptr [61 x [67 x i32]], [61 x [67 x i32]]* %a, i32 0, i32 17, i32 4
  store i32 4, i32* %2, align 4
  %3 = getelementptr [61 x [67 x i32]], [61 x [67 x i32]]* %a, i32 0, i32 17, i32 7
  store i32 9, i32* %3, align 4
  %4 = getelementptr [61 x [67 x i32]], [61 x [67 x i32]]* %a, i32 0, i32 17, i32 11
  store i32 11, i32* %4, align 4
  %5 = getelementptr [53 x [59 x i32]], [53 x [59 x i32]]* %b, i32 0, i32 6, i32 1
  store i32 1, i32* %5, align 4
  %6 = getelementptr [53 x [59 x i32]], [53 x [59 x i32]]* %b, i32 0, i32 6, i32 2
  store i32 2, i32* %6, align 4
  %7 = getelementptr [53 x [59 x i32]], [53 x [59 x i32]]* %b, i32 0, i32 6, i32 3
  store i32 3, i32* %7, align 4
  %8 = getelementptr [53 x [59 x i32]], [53 x [59 x i32]]* %b, i32 0, i32 6, i32 9
  store i32 9, i32* %8, align 4
  %ret = alloca i32, align 4
  %9 = getelementptr [61 x [67 x i32]], [61 x [67 x i32]]* %a, i32 0, i32 17, i32 1
  %10 = load i32, i32* %9, align 4
  %11 = load [53 x [59 x i32]], [53 x [59 x i32]]* %b, align 4
  %12 = getelementptr [61 x [67 x i32]], [61 x [67 x i32]]* %a, i32 0, i32 17, i32 3
  %13 = load i32, i32* %12, align 4
  %14 = getelementptr [61 x [67 x i32]], [61 x [67 x i32]]* %a, i32 0, i32 17
  %15 = load [67 x i32], [67 x i32]* %14, align 4
  %16 = getelementptr [53 x [59 x i32]], [53 x [59 x i32]]* %b, i32 0, i32 6, i32 3
  %17 = load i32, i32* %16, align 4
  %18 = getelementptr [53 x [59 x i32]], [53 x [59 x i32]]* %b, i32 0, i32 6, i32 0
  %19 = load i32, i32* %18, align 4
  %20 = getelementptr [53 x [59 x i32]], [53 x [59 x i32]]* %b, i32 0, i32 6
  %21 = load [59 x i32], [59 x i32]* %20, align 4
  %22 = getelementptr [53 x [59 x i32]], [53 x [59 x i32]]* %b, i32 0, i32 34, i32 4
  %23 = load i32, i32* %22, align 4
  %24 = getelementptr [53 x [59 x i32]], [53 x [59 x i32]]* %b, i32 0, i32 51, i32 18
  %25 = load i32, i32* %24, align 4
  %26 = call i32 @func(i32 %10, [53 x [59 x i32]] %11, i32 %13, [67 x i32] %15, i32 %17, i32 %19, [59 x i32] %21, i32 %23, i32 %25)
  %27 = mul i32 %26, 3
  store i32 %27, i32* %ret, align 4
  br label %while_cond_0
while_cond_0:
  %28 = load i32, i32* %ret, align 4
  %29 = icmp sge i32 %28, 0
  br i1 %29, label %while_body_1, label %while_next_2
while_body_1:
  %30 = load i32, i32* %ret, align 4
  %31 = getelementptr [53 x [59 x i32]], [53 x [59 x i32]]* %b, i32 0, i32 6, i32 %30
  %32 = load i32, i32* %31, align 4
  call void @putint(i32 %32)
  call void @putch(i32 32)
  %35 = load i32, i32* %ret, align 4
  %36 = sub i32 %35, 1
  store i32 %36, i32* %ret, align 4
  br label %while_cond_0
while_next_2:
  call void @putch(i32 10)
  ret i32 0
}

