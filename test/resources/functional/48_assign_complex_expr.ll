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
  %1 = load i32, i32* %d, align 4
  %2 = mul i32 %1, 1
  %3 = sdiv i32 %2, 2
  %4 = load i32, i32* %a, align 4
  %5 = load i32, i32* %b, align 4
  %6 = sub i32 %4, %5
  %7 = add i32 %3, %6
  %8 = load i32, i32* %c, align 4
  %9 = add i32 %8, 3
  %10 = sub i32 0, %9
  %11 = srem i32 %10, 2
  %12 = sub i32 %7, %11
  store i32 %12, i32* %result, align 4
  %13 = load i32, i32* %result, align 4
  call void @putint(i32 %13)
  %15 = load i32, i32* %d, align 4
  %16 = srem i32 %15, 2
  %17 = add i32 %16, 67
  %18 = load i32, i32* %a, align 4
  %19 = load i32, i32* %b, align 4
  %20 = sub i32 %18, %19
  %21 = sub i32 0, %20
  %22 = add i32 %17, %21
  %23 = load i32, i32* %c, align 4
  %24 = add i32 %23, 2
  %25 = srem i32 %24, 2
  %26 = sub i32 0, %25
  %27 = sub i32 %22, %26
  store i32 %27, i32* %result, align 4
  %28 = load i32, i32* %result, align 4
  %29 = add i32 %28, 3
  store i32 %29, i32* %result, align 4
  %30 = load i32, i32* %result, align 4
  call void @putint(i32 %30)
  ret i32 0
}

declare void @putint(i32)

