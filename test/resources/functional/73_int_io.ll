; ModuleID = 'moudle'
source_filename = "moudle"

@ascii_0 = global i32 48, align 4

define i32 @my_getint() {
entry:
  %sum = alloca i32, align 4
  store i32 0, i32* %sum, align 4
  %c = alloca i32, align 4
  br label %w_c0
w_c0:
  %0 = icmp ne i32 1, 0
  br i1 %0, label %w_b0, label %w_n0
w_b0:
  %1 = call i32 @getch()
  %2 = load i32, i32* @ascii_0, align 4
  %3 = sub i32 %1, %2
  store i32 %3, i32* %c, align 4
  %4 = load i32, i32* %c, align 4
  %5 = icmp slt i32 %4, 0
  %6 = load i32, i32* %c, align 4
  %7 = icmp sgt i32 %6, 9
  %8 = or i1 %5, %7
  br i1 %8, label %if_t1, label %if_f1
if_t1:
  br label %w_c0
if_f1:
  br label %w_n0
if_n1:
  br label %w_c0
w_n0:
  %9 = load i32, i32* %c, align 4
  store i32 %9, i32* %sum, align 4
  br label %w_c2
w_c2:
  %10 = icmp ne i32 1, 0
  br i1 %10, label %w_b2, label %w_n2
w_b2:
  %11 = call i32 @getch()
  %12 = load i32, i32* @ascii_0, align 4
  %13 = sub i32 %11, %12
  store i32 %13, i32* %c, align 4
  %14 = load i32, i32* %c, align 4
  %15 = icmp sge i32 %14, 0
  %16 = load i32, i32* %c, align 4
  %17 = icmp sle i32 %16, 9
  %18 = and i1 %15, %17
  br i1 %18, label %if_t3, label %if_f3
if_t3:
  %19 = load i32, i32* %sum, align 4
  %20 = mul i32 %19, 10
  %21 = load i32, i32* %c, align 4
  %22 = add i32 %20, %21
  store i32 %22, i32* %sum, align 4
  br label %if_n3
if_f3:
  br label %w_n2
if_n3:
  br label %w_c2
w_n2:
  %23 = load i32, i32* %sum, align 4
  ret i32 %23
}

declare i32 @getch()

define void @my_putint(i32 %arg0) {
entry:
  %a = alloca i32, align 4
  store i32 %arg0, i32* %a, align 4
  %b = alloca [16 x i32], align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %a, align 4
  %1 = icmp sgt i32 %0, 0
  br i1 %1, label %w_b0, label %w_n0
w_b0:
  %2 = load i32, i32* %i, align 4
  %3 = getelementptr [16 x i32], [16 x i32]* %b, i32 0, i32 %2
  %4 = load i32, i32* %a, align 4
  %5 = srem i32 %4, 10
  %6 = load i32, i32* @ascii_0, align 4
  %7 = add i32 %5, %6
  store i32 %7, i32* %3, align 4
  %8 = load i32, i32* %a, align 4
  %9 = sdiv i32 %8, 10
  store i32 %9, i32* %a, align 4
  %10 = load i32, i32* %i, align 4
  %11 = add i32 %10, 1
  store i32 %11, i32* %i, align 4
  br label %w_c0
w_n0:
  br label %w_c1
w_c1:
  %12 = load i32, i32* %i, align 4
  %13 = icmp sgt i32 %12, 0
  br i1 %13, label %w_b1, label %w_n1
w_b1:
  %14 = load i32, i32* %i, align 4
  %15 = sub i32 %14, 1
  store i32 %15, i32* %i, align 4
  %16 = load i32, i32* %i, align 4
  %17 = getelementptr [16 x i32], [16 x i32]* %b, i32 0, i32 %16
  %18 = load i32, i32* %17, align 4
  call void @putch(i32 %18)
  br label %w_c1
w_n1:
  ret void
}

declare void @putch(i32)

define i32 @main() {
entry:
  %n = alloca i32, align 4
  %0 = call i32 @my_getint()
  store i32 %0, i32* %n, align 4
  br label %w_c0
w_c0:
  %1 = load i32, i32* %n, align 4
  %2 = icmp sgt i32 %1, 0
  br i1 %2, label %w_b0, label %w_n0
w_b0:
  %m = alloca i32, align 4
  %3 = call i32 @my_getint()
  store i32 %3, i32* %m, align 4
  %4 = load i32, i32* %m, align 4
  call void @my_putint(i32 %4)
  call void @putch(i32 10)
  %7 = load i32, i32* %n, align 4
  %8 = sub i32 %7, 1
  store i32 %8, i32* %n, align 4
  br label %w_c0
w_n0:
  ret i32 0
}

