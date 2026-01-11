; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @main() {
entry:
  %a = alloca [4 x [2 x i32]], align 4
  %b = alloca [4 x [2 x i32]], align 4
  %0 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %b, i32 0, i32 0
  store i32 1, [2 x i32]* %0, align 4
  %1 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %b, i32 0, i32 1
  store i32 2, [2 x i32]* %1, align 4
  %2 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %b, i32 0, i32 2
  store i32 3, [2 x i32]* %2, align 4
  %3 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %b, i32 0, i32 3
  store i32 4, [2 x i32]* %3, align 4
  %4 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %b, i32 0, i32 4
  store i32 5, [2 x i32]* %4, align 4
  %5 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %b, i32 0, i32 5
  store i32 6, [2 x i32]* %5, align 4
  %6 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %b, i32 0, i32 6
  store i32 7, [2 x i32]* %6, align 4
  %7 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %b, i32 0, i32 7
  store i32 8, [2 x i32]* %7, align 4
  %c = alloca [4 x [2 x i32]], align 4
  %8 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %c, i32 0, i32 0
  store [i32 1, i32 2], [2 x i32]* %8, align 4
  %9 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %c, i32 0, i32 1
  store [i32 3, i32 4], [2 x i32]* %9, align 4
  %10 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %c, i32 0, i32 2
  store [i32 5, i32 6], [2 x i32]* %10, align 4
  %11 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %c, i32 0, i32 3
  store [i32 7, i32 8], [2 x i32]* %11, align 4
  %d = alloca [4 x [2 x i32]], align 4
  %12 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %d, i32 0, i32 0
  store i32 1, [2 x i32]* %12, align 4
  %13 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %d, i32 0, i32 1
  store i32 2, [2 x i32]* %13, align 4
  %14 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %d, i32 0, i32 2
  store [i32 3], [2 x i32]* %14, align 4
  %15 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %d, i32 0, i32 3
  store [i32 5], [2 x i32]* %15, align 4
  %16 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %d, i32 0, i32 4
  store i32 7, [2 x i32]* %16, align 4
  %17 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %d, i32 0, i32 5
  store i32 8, [2 x i32]* %17, align 4
  %e = alloca [4 x [2 x i32]], align 4
  %18 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %d, i32 0, i32 2, i32 1
  %19 = load i32, i32* %18, align 4
  %20 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %c, i32 0, i32 2, i32 1
  %21 = load i32, i32* %20, align 4
  %22 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %e, i32 0, i32 0
  store [i32 %19, i32 %21], [2 x i32]* %22, align 4
  %23 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %e, i32 0, i32 1
  store [i32 3, i32 4], [2 x i32]* %23, align 4
  %24 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %e, i32 0, i32 2
  store [i32 5, i32 6], [2 x i32]* %24, align 4
  %25 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %e, i32 0, i32 3
  store [i32 7, i32 8], [2 x i32]* %25, align 4
  %26 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %e, i32 0, i32 3, i32 1
  %27 = load i32, i32* %26, align 4
  %28 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %e, i32 0, i32 0, i32 0
  %29 = load i32, i32* %28, align 4
  %30 = add i32 %27, %29
  %31 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %e, i32 0, i32 0, i32 1
  %32 = load i32, i32* %31, align 4
  %33 = add i32 %30, %32
  %34 = getelementptr [4 x [2 x i32]], [4 x [2 x i32]]* %a, i32 0, i32 2, i32 0
  %35 = load i32, i32* %34, align 4
  %36 = add i32 %33, %35
  ret i32 %36
}

