; ModuleID = 'moudle'
source_filename = "moudle"

@ascii_0 = global i32 48, align 4

define i32 @my_getint() {
entry:
  %sum_0 = alloca i32, align 4
  store i32 0, i32* %sum_0, align 4
  %c_1 = alloca i32, align 4
  br label %w_c0
w_c0:
  %0 = icmp ne i32 1, 0
  br i1 %0, label %w_b0, label %w_n0
w_b0:
  %1 = call i32 @getch()
  %2 = load i32, i32* @ascii_0, align 4
  %3 = sub i32 %1, %2
  store i32 %3, i32* %c_1, align 4
  %4 = load i32, i32* %c_1, align 4
  %5 = icmp slt i32 %4, 0
  br i1 %5, label %if_t1, label %or_next_2
or_next_2:
  %6 = load i32, i32* %c_1, align 4
  %7 = icmp sgt i32 %6, 9
  br i1 %7, label %if_t1, label %if_f1
if_t1:
  br label %w_c0
if_f1:
  br label %w_n0
if_n1:
  br label %w_c0
w_n0:
  %8 = load i32, i32* %c_1, align 4
  store i32 %8, i32* %sum_0, align 4
  br label %w_c3
w_c3:
  %9 = icmp ne i32 1, 0
  br i1 %9, label %w_b3, label %w_n3
w_b3:
  %10 = call i32 @getch()
  %11 = load i32, i32* @ascii_0, align 4
  %12 = sub i32 %10, %11
  store i32 %12, i32* %c_1, align 4
  %13 = load i32, i32* %c_1, align 4
  %14 = icmp sge i32 %13, 0
  br i1 %14, label %and_next_5, label %if_f4
and_next_5:
  %15 = load i32, i32* %c_1, align 4
  %16 = icmp sle i32 %15, 9
  br i1 %16, label %if_t4, label %if_f4
if_t4:
  %17 = load i32, i32* %sum_0, align 4
  %18 = mul i32 %17, 10
  %19 = load i32, i32* %c_1, align 4
  %20 = add i32 %18, %19
  store i32 %20, i32* %sum_0, align 4
  br label %if_n4
if_f4:
  br label %w_n3
if_n4:
  br label %w_c3
w_n3:
  %21 = load i32, i32* %sum_0, align 4
  ret i32 %21
}

declare i32 @getch()

define void @my_putint(i32 %arg0) {
entry:
  %a_2 = alloca i32, align 4
  store i32 %arg0, i32* %a_2, align 4
  %b_3 = alloca [16 x i32], align 4
  %i_4 = alloca i32, align 4
  store i32 0, i32* %i_4, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %a_2, align 4
  %1 = icmp sgt i32 %0, 0
  br i1 %1, label %w_b0, label %w_n0
w_b0:
  %2 = load i32, i32* %i_4, align 4
  %3 = getelementptr [16 x i32], [16 x i32]* %b_3, i32 0, i32 %2
  %4 = load i32, i32* %a_2, align 4
  %5 = srem i32 %4, 10
  %6 = load i32, i32* @ascii_0, align 4
  %7 = add i32 %5, %6
  store i32 %7, i32* %3, align 4
  %8 = load i32, i32* %a_2, align 4
  %9 = sdiv i32 %8, 10
  store i32 %9, i32* %a_2, align 4
  %10 = load i32, i32* %i_4, align 4
  %11 = add i32 %10, 1
  store i32 %11, i32* %i_4, align 4
  br label %w_c0
w_n0:
  br label %w_c1
w_c1:
  %12 = load i32, i32* %i_4, align 4
  %13 = icmp sgt i32 %12, 0
  br i1 %13, label %w_b1, label %w_n1
w_b1:
  %14 = load i32, i32* %i_4, align 4
  %15 = sub i32 %14, 1
  store i32 %15, i32* %i_4, align 4
  %16 = load i32, i32* %i_4, align 4
  %17 = getelementptr [16 x i32], [16 x i32]* %b_3, i32 0, i32 %16
  %18 = load i32, i32* %17, align 4
  call void @putch(i32 %18)
  br label %w_c1
w_n1:
  ret void
}

declare void @putch(i32)

define i32 @main() {
entry:
  %n_5 = alloca i32, align 4
  %0 = call i32 @my_getint()
  store i32 %0, i32* %n_5, align 4
  br label %w_c0
w_c0:
  %1 = load i32, i32* %n_5, align 4
  %2 = icmp sgt i32 %1, 0
  br i1 %2, label %w_b0, label %w_n0
w_b0:
  %m_6 = alloca i32, align 4
  %3 = call i32 @my_getint()
  store i32 %3, i32* %m_6, align 4
  %4 = load i32, i32* %m_6, align 4
  call void @my_putint(i32 %4)
  call void @putch(i32 10)
  %5 = load i32, i32* %n_5, align 4
  %6 = sub i32 %5, 1
  store i32 %6, i32* %n_5, align 4
  br label %w_c0
w_n0:
  ret i32 0
}

