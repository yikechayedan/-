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
  %6 = load i32, i32* %var_3, align 4
  %7 = mul i32 %6, 1
  %8 = sdiv i32 %7, 2
  %9 = load i32, i32* %var_0, align 4
  %10 = load i32, i32* %var_1, align 4
  %11 = sub i32 %9, %10
  %12 = add i32 %8, %11
  %13 = load i32, i32* %var_2, align 4
  %14 = add i32 %13, 3
  %15 = sub i32 0, %14
  %16 = srem i32 %15, 2
  %17 = sub i32 %12, %16
  store i32 %17, i32* %var_4, align 4
  %18 = load i32, i32* %var_4, align 4
  call void @putint(i32 %18)
  %19 = load i32, i32* %var_4, align 4
  %20 = load i32, i32* %var_3, align 4
  %21 = srem i32 %20, 2
  %22 = add i32 %21, 67
  %23 = load i32, i32* %var_0, align 4
  %24 = load i32, i32* %var_1, align 4
  %25 = sub i32 %23, %24
  %26 = sub i32 0, %25
  %27 = add i32 %22, %26
  %28 = load i32, i32* %var_2, align 4
  %29 = add i32 %28, 2
  %30 = srem i32 %29, 2
  %31 = sub i32 0, %30
  %32 = sub i32 %27, %31
  store i32 %32, i32* %var_4, align 4
  %33 = load i32, i32* %var_4, align 4
  %34 = load i32, i32* %var_4, align 4
  %35 = add i32 %34, 3
  store i32 %35, i32* %var_4, align 4
  %36 = load i32, i32* %var_4, align 4
  call void @putint(i32 %36)
  ret i32 0
}

declare void @putint(i32)

