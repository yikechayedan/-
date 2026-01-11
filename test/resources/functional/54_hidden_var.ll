; ModuleID = 'moudle'
source_filename = "moudle"

@b = global i32 5, align 4
@c = global [4 x i32] [i32 6, i32 7, i32 8, i32 9], align 4

define i32 @main() {
entry:
  %a = alloca i32, align 4
  store i32 1, i32* %a, align 4
  %a = alloca i32, align 4
  store i32 2, i32* %a, align 4
  store i32 3, i32* %a, align 4
  %0 = load i32, i32* %a, align 4
  call void @putint(i32 %0)
  %2 = load i32, i32* %a, align 4
  call void @putint(i32 %2)
  %4 = load i32, i32* %a, align 4
  call void @putint(i32 %4)
  call void @putch(i32 10)
  br label %while_cond_0
while_cond_0:
  %7 = load i32, i32* %a, align 4
  %8 = icmp slt i32 %7, 5
  br i1 %8, label %while_body_1, label %while_next_2
while_body_1:
  %a = alloca i32, align 4
  store i32 0, i32* %a, align 4
  %9 = load i32, i32* %a, align 4
  %10 = add i32 %9, 1
  store i32 %10, i32* %a, align 4
  %11 = load i32, i32* %a, align 4
  %12 = icmp ne i32 %11, 0
  br i1 %12, label %if_true_3, label %if_next_4
if_true_3:
  br label %while_next_2
if_next_4:
  br label %while_cond_0
while_next_2:
  %13 = load i32, i32* %a, align 4
  call void @putint(i32 %13)
  call void @putch(i32 10)
  %16 = getelementptr [4 x i32], [4 x i32]* @c, i32 0, i32 2
  store i32 1, i32* %16, align 4
  %c = alloca [2 x [8 x i32]], align 4
  %17 = getelementptr [2 x [8 x i32]], [2 x [8 x i32]]* %c, i32 0, i32 0
  store [i32 0, i32 9], [8 x i32]* %17, align 4
  %18 = getelementptr [2 x [8 x i32]], [2 x [8 x i32]]* %c, i32 0, i32 1
  store i32 8, [8 x i32]* %18, align 4
  %19 = getelementptr [2 x [8 x i32]], [2 x [8 x i32]]* %c, i32 0, i32 2
  store i32 3, [8 x i32]* %19, align 4
  %b = alloca i32, align 4
  store i32 2, i32* %b, align 4
  %20 = getelementptr [4 x i32], [4 x i32]* @c, i32 0, i32 2
  %21 = load i32, i32* %20, align 4
  %22 = icmp ne i32 %21, 0
  br i1 %22, label %if_true_5, label %if_next_6
if_true_5:
  %c = alloca [7 x [1 x [5 x i32]]], align 4
  %23 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 0
  store [], [1 x [5 x i32]]* %23, align 4
  %24 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 1
  store [], [1 x [5 x i32]]* %24, align 4
  %25 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 2
  store [i32 2, i32 1, i32 8], [1 x [5 x i32]]* %25, align 4
  %26 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 3
  store [[]], [1 x [5 x i32]]* %26, align 4
  %27 = load i32, i32* %b, align 4
  %28 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 %27, i32 0, i32 0
  %29 = load i32, i32* %28, align 4
  call void @putint(i32 %29)
  %31 = load i32, i32* %b, align 4
  %32 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 %31, i32 0, i32 1
  %33 = load i32, i32* %32, align 4
  call void @putint(i32 %33)
  %35 = load i32, i32* %b, align 4
  %36 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 %35, i32 0, i32 2
  %37 = load i32, i32* %36, align 4
  call void @putint(i32 %37)
  br label %if_next_6
if_next_6:
  call void @putch(i32 10)
  %40 = load i32, i32* @b, align 4
  call void @putint(i32 %40)
  call void @putch(i32 10)
  %43 = getelementptr [4 x i32], [4 x i32]* @c, i32 0, i32 0
  %44 = load i32, i32* %43, align 4
  call void @putint(i32 %44)
  %46 = getelementptr [4 x i32], [4 x i32]* @c, i32 0, i32 1
  %47 = load i32, i32* %46, align 4
  call void @putint(i32 %47)
  %49 = getelementptr [4 x i32], [4 x i32]* @c, i32 0, i32 2
  %50 = load i32, i32* %49, align 4
  call void @putint(i32 %50)
  %52 = getelementptr [4 x i32], [4 x i32]* @c, i32 0, i32 3
  %53 = load i32, i32* %52, align 4
  call void @putint(i32 %53)
  call void @putch(i32 10)
  ret i32 0
}

declare void @putint(i32)

declare void @putch(i32)

