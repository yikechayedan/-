; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
entry:
  %var_0 = alloca i32, align 4
  %var_1 = alloca i32, align 4
  %var_2 = alloca i32, align 4
  %var_3 = alloca i32, align 4
  %var_4 = alloca i32, align 4
  %0 = load i32, i32* %var_0, align 4
  store i32 5, i32* %var_0, align 4
  %1 = load i32, i32* %var_1, align 4
  store i32 5, i32* %var_1, align 4
  %2 = load i32, i32* %var_2, align 4
  store i32 1, i32* %var_2, align 4
  %3 = load i32, i32* %var_3, align 4
  %4 = sub i32 0, 2
  store i32 %4, i32* %var_3, align 4
  %5 = load i32, i32* %var_4, align 4
  store i32 2, i32* %var_4, align 4
  %6 = load i32, i32* %var_3, align 4
  %7 = mul i32 %6, 1
  %8 = sdiv i32 %7, 2
  %9 = icmp slt i32 %8, 0
  br i1 %9, label %if_t0, label %or_next_1
or_next_1:
  %10 = load i32, i32* %var_0, align 4
  %11 = load i32, i32* %var_1, align 4
  %12 = sub i32 %10, %11
  %13 = icmp ne i32 %12, 0
  br i1 %13, label %and_next_2, label %if_n0
and_next_2:
  %14 = load i32, i32* %var_2, align 4
  %15 = add i32 %14, 3
  %16 = srem i32 %15, 2
  %17 = icmp ne i32 %16, 0
  br i1 %17, label %if_t0, label %if_n0
if_t0:
  %18 = load i32, i32* %var_4, align 4
  call void @putint(i32 %18)
  br label %if_n0
if_n0:
  %19 = load i32, i32* %var_3, align 4
  %20 = srem i32 %19, 2
  %21 = add i32 %20, 67
  %22 = icmp slt i32 %21, 0
  br i1 %22, label %if_t3, label %or_next_4
or_next_4:
  %23 = load i32, i32* %var_0, align 4
  %24 = load i32, i32* %var_1, align 4
  %25 = sub i32 %23, %24
  %26 = icmp ne i32 %25, 0
  br i1 %26, label %and_next_5, label %if_n3
and_next_5:
  %27 = load i32, i32* %var_2, align 4
  %28 = add i32 %27, 2
  %29 = srem i32 %28, 2
  %30 = icmp ne i32 %29, 0
  br i1 %30, label %if_t3, label %if_n3
if_t3:
  %31 = load i32, i32* %var_4, align 4
  store i32 4, i32* %var_4, align 4
  %32 = load i32, i32* %var_4, align 4
  call void @putint(i32 %32)
  br label %if_n3
if_n3:
  ret i32 0
}

declare void @putint(i32)

