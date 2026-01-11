; ModuleID = 'moudle'
source_filename = "moudle"

@a = global i32 1, align 4
@b = global i32 0, align 4
@c = global i32 1, align 4
@d = global i32 2, align 4
@e = global i32 4, align 4

define i32 @main() {
entry:
  %flag = alloca i32, align 4
  store i32 0, i32* %flag, align 4
  %0 = load i32, i32* @a, align 4
  %1 = load i32, i32* @b, align 4
  %2 = mul i32 %0, %1
  %3 = load i32, i32* @c, align 4
  %4 = sdiv i32 %2, %3
  %5 = load i32, i32* @e, align 4
  %6 = load i32, i32* @d, align 4
  %7 = add i32 %5, %6
  %8 = icmp eq i32 %4, %7
  %9 = load i32, i32* @a, align 4
  %10 = load i32, i32* @a, align 4
  %11 = load i32, i32* @b, align 4
  %12 = add i32 %10, %11
  %13 = mul i32 %9, %12
  %14 = load i32, i32* @c, align 4
  %15 = add i32 %13, %14
  %16 = load i32, i32* @d, align 4
  %17 = load i32, i32* @e, align 4
  %18 = add i32 %16, %17
  %19 = icmp sle i32 %15, %18
  %20 = and i1 %8, %19
  %21 = load i32, i32* @a, align 4
  %22 = load i32, i32* @b, align 4
  %23 = load i32, i32* @c, align 4
  %24 = mul i32 %22, %23
  %25 = sub i32 %21, %24
  %26 = load i32, i32* @d, align 4
  %27 = load i32, i32* @a, align 4
  %28 = load i32, i32* @c, align 4
  %29 = sdiv i32 %27, %28
  %30 = sub i32 %26, %29
  %31 = icmp eq i32 %25, %30
  %32 = or i1 %20, %31
  br i1 %32, label %if_true_0, label %if_next_1
if_true_0:
  store i32 1, i32* %flag, align 4
  br label %if_next_1
if_next_1:
  %33 = load i32, i32* %flag, align 4
  call void @putint(i32 %33)
  %35 = load i32, i32* %flag, align 4
  ret i32 %35
}

declare void @putint(i32)

