; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @palindrome(i32 %arg0) {
entry:
  %n = alloca i32, align 4
  store i32 %arg0, i32* %n, align 4
  %a = alloca [4 x i32], align 4
  %j = alloca i32, align 4
  %flag = alloca i32, align 4
  store i32 0, i32* %j, align 4
  br label %while_cond_0
while_cond_0:
  %0 = load i32, i32* %j, align 4
  %1 = icmp slt i32 %0, 4
  br i1 %1, label %while_body_1, label %while_next_2
while_body_1:
  %2 = load i32, i32* %j, align 4
  %3 = getelementptr [4 x i32], [4 x i32]* %a, i32 0, i32 %2
  %4 = load i32, i32* %n, align 4
  %5 = srem i32 %4, 10
  store i32 %5, i32* %3, align 4
  %6 = load i32, i32* %n, align 4
  %7 = sdiv i32 %6, 10
  store i32 %7, i32* %n, align 4
  %8 = load i32, i32* %j, align 4
  %9 = add i32 %8, 1
  store i32 %9, i32* %j, align 4
  br label %while_cond_0
while_next_2:
  %10 = getelementptr [4 x i32], [4 x i32]* %a, i32 0, i32 0
  %11 = load i32, i32* %10, align 4
  %12 = getelementptr [4 x i32], [4 x i32]* %a, i32 0, i32 3
  %13 = load i32, i32* %12, align 4
  %14 = icmp eq i32 %11, %13
  %15 = getelementptr [4 x i32], [4 x i32]* %a, i32 0, i32 1
  %16 = load i32, i32* %15, align 4
  %17 = getelementptr [4 x i32], [4 x i32]* %a, i32 0, i32 2
  %18 = load i32, i32* %17, align 4
  %19 = icmp eq i32 %16, %18
  %20 = and i1 %14, %19
  br i1 %20, label %if_true_3, label %if_false_4
if_true_3:
  store i32 1, i32* %flag, align 4
  br label %if_next_5
if_false_4:
  store i32 0, i32* %flag, align 4
  br label %if_next_5
if_next_5:
  %21 = load i32, i32* %flag, align 4
  ret i32 %21
}

define i32 @main() {
entry:
  %test = alloca i32, align 4
  store i32 1221, i32* %test, align 4
  %flag = alloca i32, align 4
  %0 = load i32, i32* %test, align 4
  %1 = call i32 @palindrome(i32 %0)
  store i32 %1, i32* %flag, align 4
  %2 = load i32, i32* %flag, align 4
  %3 = icmp eq i32 %2, 1
  br i1 %3, label %if_true_0, label %if_false_1
if_true_0:
  %4 = load i32, i32* %test, align 4
  call void @putint(i32 %4)
  br label %if_next_2
if_false_1:
  store i32 0, i32* %flag, align 4
  %6 = load i32, i32* %flag, align 4
  call void @putint(i32 %6)
  br label %if_next_2
if_next_2:
  store i32 10, i32* %flag, align 4
  %8 = load i32, i32* %flag, align 4
  call void @putch(i32 %8)
  ret i32 0
}

declare void @putint(i32)

declare void @putch(i32)

