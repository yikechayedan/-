; ModuleID = 'module'
source_filename = "module"

define i32 @exgcd(i32 %arg0, i32 %arg1, i32* %arg2, i32* %arg3) {
entry:
  %a_0 = alloca i32, align 4
  store i32 %arg0, i32* %a_0, align 4
  %b_1 = alloca i32, align 4
  store i32 %arg1, i32* %b_1, align 4
  %x_2 = alloca i32*, align 4
  store i32* %arg2, i32** %x_2, align 4
  %y_3 = alloca i32*, align 4
  store i32* %arg3, i32** %y_3, align 4
  %0 = load i32, i32* %b_1, align 4
  %1 = icmp eq i32 %0, 0
  br i1 %1, label %if_t0, label %if_f0
if_t0:
  %2 = load i32*, i32** %x_2, align 4
  %3 = getelementptr i32, i32* %2, i32 0
  %4 = load i32, i32* %3, align 4
  store i32 1, i32* %3, align 4
  %5 = load i32*, i32** %y_3, align 4
  %6 = getelementptr i32, i32* %5, i32 0
  %7 = load i32, i32* %6, align 4
  store i32 0, i32* %6, align 4
  %8 = load i32, i32* %a_0, align 4
  ret i32 %8
if_f0:
  %var_4 = alloca i32, align 4
  %9 = load i32, i32* %b_1, align 4
  %10 = load i32, i32* %a_0, align 4
  %11 = load i32, i32* %b_1, align 4
  %12 = srem i32 %10, %11
  %13 = load i32*, i32** %x_2, align 4
  %14 = load i32*, i32** %y_3, align 4
  %15 = call i32 @exgcd(i32 %9, i32 %12, i32* %13, i32* %14)
  store i32 %15, i32* %var_4, align 4
  %var_5 = alloca i32, align 4
  %16 = load i32*, i32** %x_2, align 4
  %17 = getelementptr i32, i32* %16, i32 0
  %18 = load i32, i32* %17, align 4
  store i32 %18, i32* %var_5, align 4
  %19 = load i32*, i32** %x_2, align 4
  %20 = getelementptr i32, i32* %19, i32 0
  %21 = load i32, i32* %20, align 4
  %22 = load i32*, i32** %y_3, align 4
  %23 = getelementptr i32, i32* %22, i32 0
  %24 = load i32, i32* %23, align 4
  store i32 %24, i32* %20, align 4
  %25 = load i32*, i32** %y_3, align 4
  %26 = getelementptr i32, i32* %25, i32 0
  %27 = load i32, i32* %26, align 4
  %28 = load i32, i32* %var_5, align 4
  %29 = load i32, i32* %a_0, align 4
  %30 = load i32, i32* %b_1, align 4
  %31 = sdiv i32 %29, %30
  %32 = load i32*, i32** %y_3, align 4
  %33 = getelementptr i32, i32* %32, i32 0
  %34 = load i32, i32* %33, align 4
  %35 = mul i32 %31, %34
  %36 = sub i32 %28, %35
  store i32 %36, i32* %26, align 4
  %37 = load i32, i32* %var_4, align 4
  ret i32 %37
if_n0:
  ret i32 0
}

define i32 @main() {
entry:
  %var_6 = alloca i32, align 4
  store i32 7, i32* %var_6, align 4
  %var_7 = alloca i32, align 4
  store i32 15, i32* %var_7, align 4
  %var_8 = alloca [1 x i32], align 4
  %0 = getelementptr [1 x i32], [1 x i32]* %var_8, i32 0, i32 0
  store i32 1, i32* %0, align 4
  %var_9 = alloca [1 x i32], align 4
  %1 = getelementptr [1 x i32], [1 x i32]* %var_9, i32 0, i32 0
  store i32 1, i32* %1, align 4
  %2 = load i32, i32* %var_6, align 4
  %3 = load i32, i32* %var_7, align 4
  %4 = getelementptr [1 x i32], [1 x i32]* %var_8, i32 0, i32 0
  %5 = getelementptr [1 x i32], [1 x i32]* %var_9, i32 0, i32 0
  %6 = call i32 @exgcd(i32 %2, i32 %3, i32* %4, i32* %5)
  %7 = getelementptr [1 x i32], [1 x i32]* %var_8, i32 0, i32 0
  %8 = load i32, i32* %7, align 4
  %9 = getelementptr [1 x i32], [1 x i32]* %var_8, i32 0, i32 0
  %10 = load i32, i32* %9, align 4
  %11 = load i32, i32* %var_7, align 4
  %12 = srem i32 %10, %11
  %13 = load i32, i32* %var_7, align 4
  %14 = add i32 %12, %13
  %15 = load i32, i32* %var_7, align 4
  %16 = srem i32 %14, %15
  store i32 %16, i32* %7, align 4
  %17 = getelementptr [1 x i32], [1 x i32]* %var_8, i32 0, i32 0
  %18 = load i32, i32* %17, align 4
  call void @putint(i32 %18)
  ret i32 0
}

declare void @putint(i32)

