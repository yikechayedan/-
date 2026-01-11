; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @exgcd(i32 %arg0, i32 %arg1, i32* %arg2, i32* %arg3) {
entry:
  %a = alloca i32, align 4
  store i32 %arg0, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 %arg1, i32* %b, align 4
  %x = alloca i32*, align 4
  store i32* %arg2, i32** %x, align 4
  %y = alloca i32*, align 4
  store i32* %arg3, i32** %y, align 4
  %0 = load i32, i32* %b, align 4
  %1 = icmp eq i32 %0, 0
  br i1 %1, label %if_t0, label %if_f0
if_t0:
  %2 = getelementptr i32*, i32** %x, i32 0
  store i32 1, i32** %2, align 4
  %3 = getelementptr i32*, i32** %y, i32 0
  store i32 0, i32** %3, align 4
  %4 = load i32, i32* %a, align 4
  ret i32 %4
if_f0:
  %r = alloca i32, align 4
  %5 = load i32, i32* %b, align 4
  %6 = load i32, i32* %a, align 4
  %7 = load i32, i32* %b, align 4
  %8 = srem i32 %6, %7
  %9 = load i32*, i32** %x, align 4
  %10 = load i32*, i32** %y, align 4
  %11 = call i32 @exgcd(i32 %5, i32 %8, i32* %9, i32* %10)
  store i32 %11, i32* %r, align 4
  %t = alloca i32, align 4
  %12 = getelementptr i32*, i32** %x, i32 0
  %13 = load i32*, i32** %12, align 4
  store i32* %13, i32* %t, align 4
  %14 = getelementptr i32*, i32** %x, i32 0
  %15 = getelementptr i32*, i32** %y, i32 0
  %16 = load i32*, i32** %15, align 4
  store i32* %16, i32** %14, align 4
  %17 = getelementptr i32*, i32** %y, i32 0
  %18 = load i32, i32* %t, align 4
  %19 = load i32, i32* %a, align 4
  %20 = load i32, i32* %b, align 4
  %21 = sdiv i32 %19, %20
  %22 = getelementptr i32*, i32** %y, i32 0
  %23 = load i32*, i32** %22, align 4
  %24 = mul i32 %21, %23
  %25 = sub i32 %18, %24
  store i32 %25, i32** %17, align 4
  %26 = load i32, i32* %r, align 4
  ret i32 %26
if_n0:
  ret i32 0
}

define i32 @main() {
entry:
  %a = alloca i32, align 4
  store i32 7, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 15, i32* %b, align 4
  %x = alloca [1 x i32], align 4
  %0 = getelementptr [1 x i32], [1 x i32]* %x, i32 0, i32 0
  store i32 1, i32* %0, align 4
  %y = alloca [1 x i32], align 4
  %1 = getelementptr [1 x i32], [1 x i32]* %y, i32 0, i32 0
  store i32 1, i32* %1, align 4
  %2 = load i32, i32* %a, align 4
  %3 = load i32, i32* %b, align 4
  %4 = getelementptr [1 x i32], [1 x i32]* %x, i32 0, i32 0
  %5 = getelementptr [1 x i32], [1 x i32]* %y, i32 0, i32 0
  %6 = call i32 @exgcd(i32 %2, i32 %3, i32* %4, i32* %5)
  %7 = getelementptr [1 x i32], [1 x i32]* %x, i32 0, i32 0
  %8 = getelementptr [1 x i32], [1 x i32]* %x, i32 0, i32 0
  %9 = load i32, i32* %8, align 4
  %10 = load i32, i32* %b, align 4
  %11 = srem i32 %9, %10
  %12 = load i32, i32* %b, align 4
  %13 = add i32 %11, %12
  %14 = load i32, i32* %b, align 4
  %15 = srem i32 %13, %14
  store i32 %15, i32* %7, align 4
  %16 = getelementptr [1 x i32], [1 x i32]* %x, i32 0, i32 0
  %17 = load i32, i32* %16, align 4
  call void @putint(i32 %17)
  ret i32 0
}

declare void @putint(i32)

