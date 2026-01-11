; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @main() {
entry:
  %a = alloca i32, align 4
  %b = alloca i32, align 4
  %c = alloca i32, align 4
  %d = alloca i32, align 4
  %result = alloca i32, align 4
  store i32 5, i32* %a, align 4
  store i32 5, i32* %b, align 4
  store i32 1, i32* %c, align 4
  %0 = sub i32 0, 2
  store i32 %0, i32* %d, align 4
  store i32 2, i32* %result, align 4
  %1 = load i32, i32* %d, align 4
  %2 = mul i32 %1, 1
  %3 = sdiv i32 %2, 2
  %4 = icmp slt i32 %3, 0
  %5 = load i32, i32* %a, align 4
  %6 = load i32, i32* %b, align 4
  %7 = sub i32 %5, %6
  %8 = icmp ne i32 %7, 0
  %9 = load i32, i32* %c, align 4
  %10 = add i32 %9, 3
  %11 = srem i32 %10, 2
  %12 = icmp ne i32 %11, 0
  %13 = and i1 %8, %12
  %14 = or i1 %4, %13
  br i1 %14, label %if_true_0, label %if_next_1
if_true_0:
  %15 = load i32, i32* %result, align 4
  call void @putint(i32 %15)
  br label %if_next_1
if_next_1:
  %17 = load i32, i32* %d, align 4
  %18 = srem i32 %17, 2
  %19 = add i32 %18, 67
  %20 = icmp slt i32 %19, 0
  %21 = load i32, i32* %a, align 4
  %22 = load i32, i32* %b, align 4
  %23 = sub i32 %21, %22
  %24 = icmp ne i32 %23, 0
  %25 = load i32, i32* %c, align 4
  %26 = add i32 %25, 2
  %27 = srem i32 %26, 2
  %28 = icmp ne i32 %27, 0
  %29 = and i1 %24, %28
  %30 = or i1 %20, %29
  br i1 %30, label %if_true_2, label %if_next_3
if_true_2:
  store i32 4, i32* %result, align 4
  %31 = load i32, i32* %result, align 4
  call void @putint(i32 %31)
  br label %if_next_3
if_next_3:
  ret i32 0
}

declare void @putint(i32)

