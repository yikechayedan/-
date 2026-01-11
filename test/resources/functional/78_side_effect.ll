; ModuleID = 'moudle'
source_filename = "moudle"

@a = global i32 -1, align 4
@b = global i32 1, align 4

define i32 @inc_a() {
entry:
  %b = alloca i32, align 4
  %0 = load i32, i32* @a, align 4
  store i32 %0, i32* %b, align 4
  %1 = load i32, i32* %b, align 4
  %2 = add i32 %1, 1
  store i32 %2, i32* %b, align 4
  %3 = load i32, i32* %b, align 4
  store i32 %3, i32* @a, align 4
  %4 = load i32, i32* @a, align 4
  ret i32 %4
}

define i32 @main() {
entry:
  %k = alloca i32, align 4
  store i32 5, i32* %k, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %k, align 4
  %1 = icmp sge i32 %0, 0
  br i1 %1, label %w_b0, label %w_n0
w_b0:
  %2 = call i32 @inc_a()
  %3 = call i32 @inc_a()
  %4 = icmp ne i32 %2, 0
  %5 = icmp ne i32 %3, 0
  %6 = and i1 %4, %5
  %7 = call i32 @inc_a()
  %8 = icmp ne i32 %7, 0
  %9 = and i1 %6, %8
  br i1 %9, label %if_t1, label %if_n1
if_t1:
  %10 = load i32, i32* @a, align 4
  call void @putint(i32 %10)
  call void @putch(i32 32)
  %13 = load i32, i32* @b, align 4
  call void @putint(i32 %13)
  call void @putch(i32 10)
  br label %if_n1
if_n1:
  %16 = call i32 @inc_a()
  %17 = icmp slt i32 %16, 14
  %18 = call i32 @inc_a()
  %19 = call i32 @inc_a()
  %20 = call i32 @inc_a()
  %21 = sub i32 %19, %20
  %22 = add i32 %21, 1
  %23 = icmp ne i32 %18, 0
  %24 = icmp ne i32 %22, 0
  %25 = and i1 %23, %24
  %26 = or i1 %17, %25
  br i1 %26, label %if_t2, label %if_f2
if_t2:
  %27 = load i32, i32* @a, align 4
  call void @putint(i32 %27)
  call void @putch(i32 10)
  %30 = load i32, i32* @b, align 4
  %31 = mul i32 %30, 2
  store i32 %31, i32* @b, align 4
  br label %if_n2
if_f2:
  %32 = call i32 @inc_a()
  br label %if_n2
if_n2:
  %33 = load i32, i32* %k, align 4
  %34 = sub i32 %33, 1
  store i32 %34, i32* %k, align 4
  br label %w_c0
w_n0:
  %35 = load i32, i32* @a, align 4
  call void @putint(i32 %35)
  call void @putch(i32 32)
  %38 = load i32, i32* @b, align 4
  call void @putint(i32 %38)
  call void @putch(i32 10)
  %41 = load i32, i32* @a, align 4
  ret i32 %41
}

declare void @putint(i32)

declare void @putch(i32)

