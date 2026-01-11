; ModuleID = 'moudle'
source_filename = "moudle"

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
  store i32 1, i32* %3, align 4
  %4 = load i32*, i32** %y_3, align 4
  %5 = getelementptr i32, i32* %4, i32 0
  store i32 0, i32* %5, align 4
  %6 = load i32, i32* %a_0, align 4
  ret i32 %6
if_f0:
  %r_4 = alloca i32, align 4
  %7 = load i32, i32* %b_1, align 4
  %8 = load i32, i32* %a_0, align 4
  %9 = load i32, i32* %b_1, align 4
  %10 = srem i32 %8, %9
  %11 = load i32*, i32** %x_2, align 4
  %12 = load i32*, i32** %y_3, align 4
  %13 = call i32 @exgcd(i32 %7, i32 %10, i32* %11, i32* %12)
  store i32 %13, i32* %r_4, align 4
  %t_5 = alloca i32, align 4
  %14 = load i32*, i32** %x_2, align 4
  %15 = getelementptr i32, i32* %14, i32 0
  %16 = load i32, i32* %15, align 4
  store i32 %16, i32* %t_5, align 4
  %17 = load i32*, i32** %x_2, align 4
  %18 = getelementptr i32, i32* %17, i32 0
  %19 = load i32*, i32** %y_3, align 4
  %20 = getelementptr i32, i32* %19, i32 0
  %21 = load i32, i32* %20, align 4
  store i32 %21, i32* %18, align 4
  %22 = load i32*, i32** %y_3, align 4
  %23 = getelementptr i32, i32* %22, i32 0
  %24 = load i32, i32* %t_5, align 4
  %25 = load i32, i32* %a_0, align 4
  %26 = load i32, i32* %b_1, align 4
  %27 = sdiv i32 %25, %26
  %28 = load i32*, i32** %y_3, align 4
  %29 = getelementptr i32, i32* %28, i32 0
  %30 = load i32, i32* %29, align 4
  %31 = mul i32 %27, %30
  %32 = sub i32 %24, %31
  store i32 %32, i32* %23, align 4
  %33 = load i32, i32* %r_4, align 4
  ret i32 %33
if_n0:
  ret i32 0
}

define i32 @main() {
entry:
  %a_6 = alloca i32, align 4
  store i32 7, i32* %a_6, align 4
  %b_7 = alloca i32, align 4
  store i32 15, i32* %b_7, align 4
  %x_8 = alloca [1 x i32], align 4
  %0 = getelementptr [1 x i32], [1 x i32]* %x_8, i32 0, i32 0
  store i32 1, i32* %0, align 4
  %y_9 = alloca [1 x i32], align 4
  %1 = getelementptr [1 x i32], [1 x i32]* %y_9, i32 0, i32 0
  store i32 1, i32* %1, align 4
  %2 = load i32, i32* %a_6, align 4
  %3 = load i32, i32* %b_7, align 4
  %4 = getelementptr [1 x i32], [1 x i32]* %x_8, i32 0, i32 0
  %5 = getelementptr [1 x i32], [1 x i32]* %y_9, i32 0, i32 0
  %6 = call i32 @exgcd(i32 %2, i32 %3, i32* %4, i32* %5)
  %7 = getelementptr [1 x i32], [1 x i32]* %x_8, i32 0, i32 0
  %8 = getelementptr [1 x i32], [1 x i32]* %x_8, i32 0, i32 0
  %9 = load i32, i32* %8, align 4
  %10 = load i32, i32* %b_7, align 4
  %11 = srem i32 %9, %10
  %12 = load i32, i32* %b_7, align 4
  %13 = add i32 %11, %12
  %14 = load i32, i32* %b_7, align 4
  %15 = srem i32 %13, %14
  store i32 %15, i32* %7, align 4
  %16 = getelementptr [1 x i32], [1 x i32]* %x_8, i32 0, i32 0
  %17 = load i32, i32* %16, align 4
  call void @putint(i32 %17)
  ret i32 0
}

declare void @putint(i32)

