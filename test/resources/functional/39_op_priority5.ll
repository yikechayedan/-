; ModuleID = 'module'
source_filename = "module"

@a = global i32 1, align 4
@b = global i32 0, align 4
@c = global i32 1, align 4
@d = global i32 2, align 4
@e = global i32 4, align 4

define i32 @main() {
entry:
  %var_0 = alloca i32, align 4
  store i32 0, i32* %var_0, align 4
  %0 = load i32, i32* @a, align 4
  %1 = load i32, i32* @b, align 4
  %2 = mul i32 %0, %1
  %3 = load i32, i32* @c, align 4
  %4 = sdiv i32 %2, %3
  %5 = load i32, i32* @e, align 4
  %6 = load i32, i32* @d, align 4
  %7 = add i32 %5, %6
  %8 = icmp eq i32 %4, %7
  br i1 %8, label %and_next_2, label %or_next_1
and_next_2:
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
  br i1 %19, label %if_t0, label %or_next_1
or_next_1:
  %20 = load i32, i32* @a, align 4
  %21 = load i32, i32* @b, align 4
  %22 = load i32, i32* @c, align 4
  %23 = mul i32 %21, %22
  %24 = sub i32 %20, %23
  %25 = load i32, i32* @d, align 4
  %26 = load i32, i32* @a, align 4
  %27 = load i32, i32* @c, align 4
  %28 = sdiv i32 %26, %27
  %29 = sub i32 %25, %28
  %30 = icmp eq i32 %24, %29
  br i1 %30, label %if_t0, label %if_n0
if_t0:
  %31 = load i32, i32* %var_0, align 4
  store i32 1, i32* %var_0, align 4
  br label %if_n0
if_n0:
  %32 = load i32, i32* %var_0, align 4
  call void @putint(i32 %32)
  %33 = load i32, i32* %var_0, align 4
  ret i32 %33
}

declare void @putint(i32)

