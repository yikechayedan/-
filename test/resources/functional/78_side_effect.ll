; ModuleID = 'moudle'
source_filename = "moudle"

@a = global i32 -1, align 4
@b = global i32 1, align 4

define i32 @inc_a() {
entry:
  %b_0 = alloca i32, align 4
  %0 = load i32, i32* @a, align 4
  store i32 %0, i32* %b_0, align 4
  %1 = load i32, i32* %b_0, align 4
  %2 = add i32 %1, 1
  store i32 %2, i32* %b_0, align 4
  %3 = load i32, i32* %b_0, align 4
  store i32 %3, i32* @a, align 4
  %4 = load i32, i32* @a, align 4
  ret i32 %4
}

define i32 @main() {
entry:
  %k_1 = alloca i32, align 4
  store i32 5, i32* %k_1, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %k_1, align 4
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
  %21 = mul i32 %20, 2
  store i32 %21, i32* @b, align 4
  br label %if_n4
if_f4:
  %22 = call i32 @inc_a()
  br label %if_n4
if_n4:
  %23 = load i32, i32* %k_1, align 4
  %24 = sub i32 %23, 1
  store i32 %24, i32* %k_1, align 4
  br label %w_c0
w_n0:
  %25 = load i32, i32* @a, align 4
  call void @putint(i32 %25)
  call void @putch(i32 32)
  %26 = load i32, i32* @b, align 4
  call void @putint(i32 %26)
  call void @putch(i32 10)
  %27 = load i32, i32* @a, align 4
  ret i32 %27
}

declare void @putint(i32)

declare void @putch(i32)

