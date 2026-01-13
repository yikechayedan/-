; ModuleID = 'module'
source_filename = "module"

@ascii_0 = global i32 48, align 4

define i32 @my_getint() {
entry:
  %var_0 = alloca i32, align 4
  store i32 0, i32* %var_0, align 4
  %var_1 = alloca i32, align 4
  br label %w_c0
w_c0:
  %0 = icmp ne i32 1, 0
  br i1 %0, label %w_b0, label %w_n0
w_b0:
  %1 = load i32, i32* %var_1, align 4
  %2 = call i32 @getch()
  %3 = load i32, i32* @ascii_0, align 4
  %4 = sub i32 %2, %3
  store i32 %4, i32* %var_1, align 4
  %5 = load i32, i32* %var_1, align 4
  %6 = icmp slt i32 %5, 0
  br i1 %6, label %if_t1, label %or_next_2
or_next_2:
  %7 = load i32, i32* %var_1, align 4
  %8 = icmp sgt i32 %7, 9
  br i1 %8, label %if_t1, label %if_f1
if_t1:
  br label %w_c0
if_f1:
  br label %w_n0
if_n1:
  br label %w_c0
w_n0:
  %9 = load i32, i32* %var_0, align 4
  %10 = load i32, i32* %var_1, align 4
  store i32 %10, i32* %var_0, align 4
  br label %w_c3
w_c3:
  %11 = icmp ne i32 1, 0
  br i1 %11, label %w_b3, label %w_n3
w_b3:
  %12 = load i32, i32* %var_1, align 4
  %13 = call i32 @getch()
  %14 = load i32, i32* @ascii_0, align 4
  %15 = sub i32 %13, %14
  store i32 %15, i32* %var_1, align 4
  %16 = load i32, i32* %var_1, align 4
  %17 = icmp sge i32 %16, 0
  br i1 %17, label %and_next_5, label %if_f4
and_next_5:
  %18 = load i32, i32* %var_1, align 4
  %19 = icmp sle i32 %18, 9
  br i1 %19, label %if_t4, label %if_f4
if_t4:
  %20 = load i32, i32* %var_0, align 4
  %21 = load i32, i32* %var_0, align 4
  %22 = mul i32 %21, 10
  %23 = load i32, i32* %var_1, align 4
  %24 = add i32 %22, %23
  store i32 %24, i32* %var_0, align 4
  br label %if_n4
if_f4:
  br label %w_n3
if_n4:
  br label %w_c3
w_n3:
  %25 = load i32, i32* %var_0, align 4
  ret i32 %25
}

declare i32 @getch()

define void @my_putint(i32 %arg0) {
entry:
  %a_2 = alloca i32, align 4
  store i32 %arg0, i32* %a_2, align 4
  %var_3 = alloca [16 x i32], align 4
  %var_4 = alloca i32, align 4
  store i32 0, i32* %var_4, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %a_2, align 4
  %1 = icmp sgt i32 %0, 0
  br i1 %1, label %w_b0, label %w_n0
w_b0:
  %2 = load i32, i32* %var_4, align 4
  %3 = getelementptr [16 x i32], [16 x i32]* %var_3, i32 0, i32 %2
  %4 = load i32, i32* %3, align 4
  %5 = load i32, i32* %a_2, align 4
  %6 = srem i32 %5, 10
  %7 = load i32, i32* @ascii_0, align 4
  %8 = add i32 %6, %7
  store i32 %8, i32* %3, align 4
  %9 = load i32, i32* %a_2, align 4
  %10 = load i32, i32* %a_2, align 4
  %11 = sdiv i32 %10, 10
  store i32 %11, i32* %a_2, align 4
  %12 = load i32, i32* %var_4, align 4
  %13 = load i32, i32* %var_4, align 4
  %14 = add i32 %13, 1
  store i32 %14, i32* %var_4, align 4
  br label %w_c0
w_n0:
  br label %w_c1
w_c1:
  %15 = load i32, i32* %var_4, align 4
  %16 = icmp sgt i32 %15, 0
  br i1 %16, label %w_b1, label %w_n1
w_b1:
  %17 = load i32, i32* %var_4, align 4
  %18 = load i32, i32* %var_4, align 4
  %19 = sub i32 %18, 1
  store i32 %19, i32* %var_4, align 4
  %20 = load i32, i32* %var_4, align 4
  %21 = getelementptr [16 x i32], [16 x i32]* %var_3, i32 0, i32 %20
  %22 = load i32, i32* %21, align 4
  call void @putch(i32 %22)
  br label %w_c1
w_n1:
  ret void
}

declare void @putch(i32)

define i32 @main() {
entry:
  %var_5 = alloca i32, align 4
  %0 = call i32 @my_getint()
  store i32 %0, i32* %var_5, align 4
  br label %w_c0
w_c0:
  %1 = load i32, i32* %var_5, align 4
  %2 = icmp sgt i32 %1, 0
  br i1 %2, label %w_b0, label %w_n0
w_b0:
  %var_6 = alloca i32, align 4
  %3 = call i32 @my_getint()
  store i32 %3, i32* %var_6, align 4
  %4 = load i32, i32* %var_6, align 4
  call void @my_putint(i32 %4)
  call void @putch(i32 10)
  %5 = load i32, i32* %var_5, align 4
  %6 = load i32, i32* %var_5, align 4
  %7 = sub i32 %6, 1
  store i32 %7, i32* %var_5, align 4
  br label %w_c0
w_n0:
  ret i32 0
}

