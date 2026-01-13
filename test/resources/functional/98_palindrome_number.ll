; ModuleID = 'module'
source_filename = "module"

define i32 @palindrome(i32 %arg0) {
entry:
  %n_0 = alloca i32, align 4
  store i32 %arg0, i32* %n_0, align 4
  %var_1 = alloca [4 x i32], align 4
  %var_2 = alloca i32, align 4
  %var_3 = alloca i32, align 4
  %0 = load i32, i32* %var_2, align 4
  store i32 0, i32* %var_2, align 4
  br label %w_c0
w_c0:
  %1 = load i32, i32* %var_2, align 4
  %2 = icmp slt i32 %1, 4
  br i1 %2, label %w_b0, label %w_n0
w_b0:
  %3 = load i32, i32* %var_2, align 4
  %4 = getelementptr [4 x i32], [4 x i32]* %var_1, i32 0, i32 %3
  %5 = load i32, i32* %4, align 4
  %6 = load i32, i32* %n_0, align 4
  %7 = srem i32 %6, 10
  store i32 %7, i32* %4, align 4
  %8 = load i32, i32* %n_0, align 4
  %9 = load i32, i32* %n_0, align 4
  %10 = sdiv i32 %9, 10
  store i32 %10, i32* %n_0, align 4
  %11 = load i32, i32* %var_2, align 4
  %12 = load i32, i32* %var_2, align 4
  %13 = add i32 %12, 1
  store i32 %13, i32* %var_2, align 4
  br label %w_c0
w_n0:
  %14 = getelementptr [4 x i32], [4 x i32]* %var_1, i32 0, i32 0
  %15 = load i32, i32* %14, align 4
  %16 = getelementptr [4 x i32], [4 x i32]* %var_1, i32 0, i32 3
  %17 = load i32, i32* %16, align 4
  %18 = icmp eq i32 %15, %17
  br i1 %18, label %and_next_2, label %if_f1
and_next_2:
  %19 = getelementptr [4 x i32], [4 x i32]* %var_1, i32 0, i32 1
  %20 = load i32, i32* %19, align 4
  %21 = getelementptr [4 x i32], [4 x i32]* %var_1, i32 0, i32 2
  %22 = load i32, i32* %21, align 4
  %23 = icmp eq i32 %20, %22
  br i1 %23, label %if_t1, label %if_f1
if_t1:
  %24 = load i32, i32* %var_3, align 4
  store i32 1, i32* %var_3, align 4
  br label %if_n1
if_f1:
  %25 = load i32, i32* %var_3, align 4
  store i32 0, i32* %var_3, align 4
  br label %if_n1
if_n1:
  %26 = load i32, i32* %var_3, align 4
  ret i32 %26
}

define i32 @main() {
entry:
  %var_4 = alloca i32, align 4
  %0 = load i32, i32* %var_4, align 4
  store i32 1221, i32* %var_4, align 4
  %var_5 = alloca i32, align 4
  %1 = load i32, i32* %var_5, align 4
  %2 = load i32, i32* %var_4, align 4
  %3 = call i32 @palindrome(i32 %2)
  store i32 %3, i32* %var_5, align 4
  %4 = load i32, i32* %var_5, align 4
  %5 = icmp eq i32 %4, 1
  br i1 %5, label %if_t0, label %if_f0
if_t0:
  %6 = load i32, i32* %var_4, align 4
  call void @putint(i32 %6)
  br label %if_n0
if_f0:
  %7 = load i32, i32* %var_5, align 4
  store i32 0, i32* %var_5, align 4
  %8 = load i32, i32* %var_5, align 4
  call void @putint(i32 %8)
  br label %if_n0
if_n0:
  %9 = load i32, i32* %var_5, align 4
  store i32 10, i32* %var_5, align 4
  %10 = load i32, i32* %var_5, align 4
  call void @putch(i32 %10)
  ret i32 0
}

declare void @putint(i32)

declare void @putch(i32)

