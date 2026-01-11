; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @main() {
entry:
  %i_0 = alloca i32, align 4
  %sum_1 = alloca i32, align 4
  %a_2 = alloca [10 x i32], align 4
  store i32 0, i32* %sum_1, align 4
  store i32 0, i32* %i_0, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %i_0, align 4
  %1 = icmp slt i32 %0, 10
  br i1 %1, label %w_b0, label %w_n0
w_b0:
  %2 = load i32, i32* %i_0, align 4
  %3 = getelementptr [10 x i32], [10 x i32]* %a_2, i32 0, i32 %2
  %4 = load i32, i32* %i_0, align 4
  %5 = add i32 %4, 1
  store i32 %5, i32* %3, align 4
  %6 = load i32, i32* %i_0, align 4
  %7 = add i32 %6, 1
  store i32 %7, i32* %i_0, align 4
  br label %w_c0
w_n0:
  %x_3 = alloca i32, align 4
  %high_4 = alloca i32, align 4
  %low_5 = alloca i32, align 4
  %mid_6 = alloca i32, align 4
  %n_7 = alloca i32, align 4
  store i32 10, i32* %n_7, align 4
  %8 = call i32 @getint()
  store i32 %8, i32* %x_3, align 4
  %9 = load i32, i32* %n_7, align 4
  %10 = sub i32 %9, 1
  store i32 %10, i32* %high_4, align 4
  store i32 0, i32* %low_5, align 4
  %11 = load i32, i32* %high_4, align 4
  %12 = load i32, i32* %low_5, align 4
  %13 = add i32 %11, %12
  %14 = sdiv i32 %13, 2
  store i32 %14, i32* %mid_6, align 4
  br label %w_c1
w_c1:
  %15 = load i32, i32* %mid_6, align 4
  %16 = getelementptr [10 x i32], [10 x i32]* %a_2, i32 0, i32 %15
  %17 = load i32, i32* %16, align 4
  %18 = load i32, i32* %x_3, align 4
  %19 = icmp ne i32 %17, %18
  br i1 %19, label %and_next_2, label %w_n1
and_next_2:
  %20 = load i32, i32* %low_5, align 4
  %21 = load i32, i32* %high_4, align 4
  %22 = icmp slt i32 %20, %21
  br i1 %22, label %w_b1, label %w_n1
w_b1:
  %23 = load i32, i32* %high_4, align 4
  %24 = load i32, i32* %low_5, align 4
  %25 = add i32 %23, %24
  %26 = sdiv i32 %25, 2
  store i32 %26, i32* %mid_6, align 4
  %27 = load i32, i32* %x_3, align 4
  %28 = load i32, i32* %mid_6, align 4
  %29 = getelementptr [10 x i32], [10 x i32]* %a_2, i32 0, i32 %28
  %30 = load i32, i32* %29, align 4
  %31 = icmp slt i32 %27, %30
  br i1 %31, label %if_t3, label %if_f3
if_t3:
  %32 = load i32, i32* %mid_6, align 4
  %33 = sub i32 %32, 1
  store i32 %33, i32* %high_4, align 4
  br label %if_n3
if_f3:
  %34 = load i32, i32* %mid_6, align 4
  %35 = add i32 %34, 1
  store i32 %35, i32* %low_5, align 4
  br label %if_n3
if_n3:
  br label %w_c1
w_n1:
  %36 = load i32, i32* %x_3, align 4
  %37 = load i32, i32* %mid_6, align 4
  %38 = getelementptr [10 x i32], [10 x i32]* %a_2, i32 0, i32 %37
  %39 = load i32, i32* %38, align 4
  %40 = icmp eq i32 %36, %39
  br i1 %40, label %if_t4, label %if_f4
if_t4:
  %41 = load i32, i32* %x_3, align 4
  call void @putint(i32 %41)
  br label %if_n4
if_f4:
  store i32 0, i32* %x_3, align 4
  %42 = load i32, i32* %x_3, align 4
  call void @putint(i32 %42)
  br label %if_n4
if_n4:
  store i32 10, i32* %x_3, align 4
  %43 = load i32, i32* %x_3, align 4
  call void @putch(i32 %43)
  ret i32 0
}

declare i32 @getint()

declare void @putint(i32)

declare void @putch(i32)

