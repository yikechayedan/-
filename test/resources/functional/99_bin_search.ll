; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @main() {
entry:
  %i = alloca i32, align 4
  %sum = alloca i32, align 4
  %a = alloca [10 x i32], align 4
  store i32 0, i32* %sum, align 4
  store i32 0, i32* %i, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %i, align 4
  %1 = icmp slt i32 %0, 10
  br i1 %1, label %w_b0, label %w_n0
w_b0:
  %2 = load i32, i32* %i, align 4
  %3 = getelementptr [10 x i32], [10 x i32]* %a, i32 0, i32 %2
  %4 = load i32, i32* %i, align 4
  %5 = add i32 %4, 1
  store i32 %5, i32* %3, align 4
  %6 = load i32, i32* %i, align 4
  %7 = add i32 %6, 1
  store i32 %7, i32* %i, align 4
  br label %w_c0
w_n0:
  %x = alloca i32, align 4
  %high = alloca i32, align 4
  %low = alloca i32, align 4
  %mid = alloca i32, align 4
  %n = alloca i32, align 4
  store i32 10, i32* %n, align 4
  %8 = call i32 @getint()
  store i32 %8, i32* %x, align 4
  %9 = load i32, i32* %n, align 4
  %10 = sub i32 %9, 1
  store i32 %10, i32* %high, align 4
  store i32 0, i32* %low, align 4
  %11 = load i32, i32* %high, align 4
  %12 = load i32, i32* %low, align 4
  %13 = add i32 %11, %12
  %14 = sdiv i32 %13, 2
  store i32 %14, i32* %mid, align 4
  br label %w_c1
w_c1:
  %15 = load i32, i32* %mid, align 4
  %16 = getelementptr [10 x i32], [10 x i32]* %a, i32 0, i32 %15
  %17 = load i32, i32* %16, align 4
  %18 = load i32, i32* %x, align 4
  %19 = icmp ne i32 %17, %18
  %20 = load i32, i32* %low, align 4
  %21 = load i32, i32* %high, align 4
  %22 = icmp slt i32 %20, %21
  %23 = and i1 %19, %22
  br i1 %23, label %w_b1, label %w_n1
w_b1:
  %24 = load i32, i32* %high, align 4
  %25 = load i32, i32* %low, align 4
  %26 = add i32 %24, %25
  %27 = sdiv i32 %26, 2
  store i32 %27, i32* %mid, align 4
  %28 = load i32, i32* %x, align 4
  %29 = load i32, i32* %mid, align 4
  %30 = getelementptr [10 x i32], [10 x i32]* %a, i32 0, i32 %29
  %31 = load i32, i32* %30, align 4
  %32 = icmp slt i32 %28, %31
  br i1 %32, label %if_t2, label %if_f2
if_t2:
  %33 = load i32, i32* %mid, align 4
  %34 = sub i32 %33, 1
  store i32 %34, i32* %high, align 4
  br label %if_n2
if_f2:
  %35 = load i32, i32* %mid, align 4
  %36 = add i32 %35, 1
  store i32 %36, i32* %low, align 4
  br label %if_n2
if_n2:
  br label %w_c1
w_n1:
  %37 = load i32, i32* %x, align 4
  %38 = load i32, i32* %mid, align 4
  %39 = getelementptr [10 x i32], [10 x i32]* %a, i32 0, i32 %38
  %40 = load i32, i32* %39, align 4
  %41 = icmp eq i32 %37, %40
  br i1 %41, label %if_t3, label %if_f3
if_t3:
  %42 = load i32, i32* %x, align 4
  call void @putint(i32 %42)
  br label %if_n3
if_f3:
  store i32 0, i32* %x, align 4
  %44 = load i32, i32* %x, align 4
  call void @putint(i32 %44)
  br label %if_n3
if_n3:
  store i32 10, i32* %x, align 4
  %46 = load i32, i32* %x, align 4
  call void @putch(i32 %46)
  ret i32 0
}

declare i32 @getint()

declare void @putint(i32)

declare void @putch(i32)

