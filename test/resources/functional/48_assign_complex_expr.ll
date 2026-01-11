; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @main() {
entry:
  %a_0 = alloca i32, align 4
  %b_1 = alloca i32, align 4
  %c_2 = alloca i32, align 4
  %d_3 = alloca i32, align 4
  %result_4 = alloca i32, align 4
  store i32 5, i32* %a_0, align 4
  store i32 5, i32* %b_1, align 4
  store i32 1, i32* %c_2, align 4
  %0 = sub i32 0, 2
  store i32 %0, i32* %d_3, align 4
  %1 = load i32, i32* %d_3, align 4
  %2 = mul i32 %1, 1
  %3 = sdiv i32 %2, 2
  %4 = load i32, i32* %a_0, align 4
  %5 = load i32, i32* %b_1, align 4
  %6 = sub i32 %4, %5
  %7 = add i32 %3, %6
  %8 = load i32, i32* %c_2, align 4
  %9 = add i32 %8, 3
  %10 = sub i32 0, %9
  %11 = srem i32 %10, 2
  %12 = sub i32 %7, %11
  store i32 %12, i32* %result_4, align 4
  %13 = load i32, i32* %result_4, align 4
  call void @putint(i32 %13)
  %14 = load i32, i32* %d_3, align 4
  %15 = srem i32 %14, 2
  %16 = add i32 %15, 67
  %17 = load i32, i32* %a_0, align 4
  %18 = load i32, i32* %b_1, align 4
  %19 = sub i32 %17, %18
  %20 = sub i32 0, %19
  %21 = add i32 %16, %20
  %22 = load i32, i32* %c_2, align 4
  %23 = add i32 %22, 2
  %24 = srem i32 %23, 2
  %25 = sub i32 0, %24
  %26 = sub i32 %21, %25
  store i32 %26, i32* %result_4, align 4
  %27 = load i32, i32* %result_4, align 4
  %28 = add i32 %27, 3
  store i32 %28, i32* %result_4, align 4
  %29 = load i32, i32* %result_4, align 4
  call void @putint(i32 %29)
  ret i32 0
}

declare void @putint(i32)

