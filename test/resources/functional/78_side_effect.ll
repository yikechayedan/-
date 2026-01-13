; ModuleID = 'module'
source_filename = "module"

@a = global i32 -1, align 4
@b = global i32 1, align 4

define i32 @inc_a() {
entry:
  %var_0 = alloca i32, align 4
  %0 = load i32, i32* @a, align 4
  store i32 %0, i32* %var_0, align 4
  %1 = load i32, i32* %var_0, align 4
  %2 = load i32, i32* %var_0, align 4
  %3 = add i32 %2, 1
  store i32 %3, i32* %var_0, align 4
  %4 = load i32, i32* @a, align 4
  %5 = load i32, i32* %var_0, align 4
  store i32 %5, i32* @a, align 4
  %6 = load i32, i32* @a, align 4
  ret i32 %6
}

define i32 @main() {
entry:
  %var_1 = alloca i32, align 4
  store i32 5, i32* %var_1, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %var_1, align 4
  %1 = icmp sge i32 %0, 0
  br i1 %1, label %w_b0, label %w_n0
w_b0:
  %2 = call i32 @inc_a()
  %3 = icmp ne i32 %2, 0
  br i1 %3, label %and_next_3, label %if_n1
and_next_3:
  %4 = call i32 @inc_a()
  %5 = icmp ne i32 %4, 0
  br i1 %5, label %and_next_2, label %if_n1
and_next_2:
  %6 = call i32 @inc_a()
  %7 = icmp ne i32 %6, 0
  br i1 %7, label %if_t1, label %if_n1
if_t1:
  %8 = load i32, i32* @a, align 4
  call void @putint(i32 %8)
  call void @putch(i32 32)
  %9 = load i32, i32* @b, align 4
  call void @putint(i32 %9)
  call void @putch(i32 10)
  br label %if_n1
if_n1:
  %10 = call i32 @inc_a()
  %11 = icmp slt i32 %10, 14
  br i1 %11, label %if_t4, label %or_next_5
or_next_5:
  %12 = call i32 @inc_a()
  %13 = icmp ne i32 %12, 0
  br i1 %13, label %and_next_6, label %if_f4
and_next_6:
  %14 = call i32 @inc_a()
  %15 = call i32 @inc_a()
  %16 = sub i32 %14, %15
  %17 = add i32 %16, 1
  %18 = icmp ne i32 %17, 0
  br i1 %18, label %if_t4, label %if_f4
if_t4:
  %19 = load i32, i32* @a, align 4
  call void @putint(i32 %19)
  call void @putch(i32 10)
  %20 = load i32, i32* @b, align 4
  %21 = load i32, i32* @b, align 4
  %22 = mul i32 %21, 2
  store i32 %22, i32* @b, align 4
  br label %if_n4
if_f4:
  %23 = call i32 @inc_a()
  br label %if_n4
if_n4:
  %24 = load i32, i32* %var_1, align 4
  %25 = load i32, i32* %var_1, align 4
  %26 = sub i32 %25, 1
  store i32 %26, i32* %var_1, align 4
  br label %w_c0
w_n0:
  %27 = load i32, i32* @a, align 4
  call void @putint(i32 %27)
  call void @putch(i32 32)
  %28 = load i32, i32* @b, align 4
  call void @putint(i32 %28)
  call void @putch(i32 10)
  %29 = load i32, i32* @a, align 4
  ret i32 %29
}

declare void @putint(i32)

declare void @putch(i32)

