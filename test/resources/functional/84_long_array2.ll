; ModuleID = 'moudle'
source_filename = "moudle"

@a = global [4096 x i32] zeroinitializer, align 4

define i32 @f1(i32 %arg0) {
entry:
  %b = alloca i32, align 4
  store i32 %arg0, i32* %b, align 4
  %0 = getelementptr [4096 x i32], [4096 x i32]* @a, i32 0, i32 5
  store i32 4000, i32* %0, align 4
  %1 = getelementptr [4096 x i32], [4096 x i32]* @a, i32 0, i32 4000
  store i32 3, i32* %1, align 4
  %2 = getelementptr [4096 x i32], [4096 x i32]* @a, i32 0, i32 4095
  store i32 7, i32* %2, align 4
  %3 = getelementptr [4096 x i32], [4096 x i32]* @a, i32 0, i32 4095
  %4 = load i32, i32* %3, align 4
  %5 = getelementptr i32, i32* %b, i32 %4
  %6 = getelementptr [4096 x i32], [4096 x i32]* @a, i32 0, i32 2216
  %7 = load i32, i32* %6, align 4
  %8 = add i32 %7, 9
  store i32 %8, i32* %5, align 4
  %9 = getelementptr [4096 x i32], [4096 x i32]* @a, i32 0, i32 5
  %10 = load i32, i32* %9, align 4
  %11 = getelementptr [4096 x i32], [4096 x i32]* @a, i32 0, i32 %10
  %12 = load i32, i32* %11, align 4
  ret i32 %12
}

define i32 @main() {
entry:
  %b = alloca [4 x [1024 x i32]], align 4
  %0 = getelementptr [4 x [1024 x i32]], [4 x [1024 x i32]]* %b, i32 0, i32 0
  store [], [1024 x i32]* %0, align 4
  %1 = getelementptr [4 x [1024 x i32]], [4 x [1024 x i32]]* %b, i32 0, i32 1
  store [i32 1], [1024 x i32]* %1, align 4
  %2 = getelementptr [4 x [1024 x i32]], [4 x [1024 x i32]]* %b, i32 0, i32 2
  store [i32 2, i32 3], [1024 x i32]* %2, align 4
  %3 = getelementptr [4 x [1024 x i32]], [4 x [1024 x i32]]* %b, i32 0, i32 3
  store [i32 4, i32 5, i32 6], [1024 x i32]* %3, align 4
  %c = alloca [1024 x [4 x i32]], align 4
  %4 = getelementptr [1024 x [4 x i32]], [1024 x [4 x i32]]* %c, i32 0, i32 0
  store [i32 1, i32 2], [4 x i32]* %4, align 4
  %5 = getelementptr [1024 x [4 x i32]], [1024 x [4 x i32]]* %c, i32 0, i32 1
  store [i32 3, i32 4], [4 x i32]* %5, align 4
  %6 = getelementptr [1024 x [4 x i32]], [1024 x [4 x i32]]* %c, i32 0, i32 0
  %7 = load [4 x i32], [4 x i32]* %6, align 4
  %8 = call i32 @f1([4 x i32] %7)
  call void @putint(i32 %8)
  call void @putch(i32 10)
  %11 = getelementptr [1024 x [4 x i32]], [1024 x [4 x i32]]* %c, i32 0, i32 2, i32 0
  %12 = load i32, i32* %11, align 4
  ret i32 %12
}

declare void @putint(i32)

declare void @putch(i32)

