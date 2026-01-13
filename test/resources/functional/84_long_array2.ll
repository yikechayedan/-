; ModuleID = 'module'
source_filename = "module"

@a = global [4096 x i32] zeroinitializer, align 4

define i32 @f1(i32* %arg0) {
entry:
  %b_0 = alloca i32*, align 4
  store i32* %arg0, i32** %b_0, align 4
  %0 = getelementptr [4096 x i32], [4096 x i32]* @a, i32 0, i32 5
  %1 = load i32, i32* %0, align 4
  store i32 4000, i32* %0, align 4
  %2 = getelementptr [4096 x i32], [4096 x i32]* @a, i32 0, i32 4000
  %3 = load i32, i32* %2, align 4
  store i32 3, i32* %2, align 4
  %4 = getelementptr [4096 x i32], [4096 x i32]* @a, i32 0, i32 4095
  %5 = load i32, i32* %4, align 4
  store i32 7, i32* %4, align 4
  %6 = load i32*, i32** %b_0, align 4
  %7 = getelementptr [4096 x i32], [4096 x i32]* @a, i32 0, i32 4095
  %8 = load i32, i32* %7, align 4
  %9 = getelementptr i32, i32* %6, i32 %8
  %10 = load i32, i32* %9, align 4
  %11 = getelementptr [4096 x i32], [4096 x i32]* @a, i32 0, i32 2216
  %12 = load i32, i32* %11, align 4
  %13 = add i32 %12, 9
  store i32 %13, i32* %9, align 4
  %14 = getelementptr [4096 x i32], [4096 x i32]* @a, i32 0, i32 5
  %15 = load i32, i32* %14, align 4
  %16 = getelementptr [4096 x i32], [4096 x i32]* @a, i32 0, i32 %15
  %17 = load i32, i32* %16, align 4
  ret i32 %17
}

define i32 @main() {
entry:
  %var_1 = alloca [4 x [1024 x i32]], align 4
  %init_i_2 = alloca i32, align 4
  store i32 0, i32* %init_i_2, align 4
  br label %init_cond_0
init_cond_0:
  %0 = load i32, i32* %init_i_2, align 4
  %1 = icmp slt i32 %0, 4096
  br i1 %1, label %init_body_0, label %init_end_0
init_body_0:
  %2 = load i32, i32* %init_i_2, align 4
  %3 = getelementptr [4 x [1024 x i32]], [4 x [1024 x i32]]* %var_1, i32 0, i32 0, i32 0
  %4 = getelementptr i32, i32* %3, i32 %2
  store i32 0, i32* %4, align 4
  %5 = add i32 %2, 1
  store i32 %5, i32* %init_i_2, align 4
  br label %init_cond_0
init_end_0:
  %6 = getelementptr [4 x [1024 x i32]], [4 x [1024 x i32]]* %var_1, i32 0, i32 1, i32 0
  store i32 1, i32* %6, align 4
  %7 = getelementptr [4 x [1024 x i32]], [4 x [1024 x i32]]* %var_1, i32 0, i32 2, i32 0
  store i32 2, i32* %7, align 4
  %8 = getelementptr [4 x [1024 x i32]], [4 x [1024 x i32]]* %var_1, i32 0, i32 2, i32 1
  store i32 3, i32* %8, align 4
  %9 = getelementptr [4 x [1024 x i32]], [4 x [1024 x i32]]* %var_1, i32 0, i32 3, i32 0
  store i32 4, i32* %9, align 4
  %10 = getelementptr [4 x [1024 x i32]], [4 x [1024 x i32]]* %var_1, i32 0, i32 3, i32 1
  store i32 5, i32* %10, align 4
  %11 = getelementptr [4 x [1024 x i32]], [4 x [1024 x i32]]* %var_1, i32 0, i32 3, i32 2
  store i32 6, i32* %11, align 4
  %var_3 = alloca [1024 x [4 x i32]], align 4
  %init_i_4 = alloca i32, align 4
  store i32 0, i32* %init_i_4, align 4
  br label %init_cond_1
init_cond_1:
  %12 = load i32, i32* %init_i_4, align 4
  %13 = icmp slt i32 %12, 4096
  br i1 %13, label %init_body_1, label %init_end_1
init_body_1:
  %14 = load i32, i32* %init_i_4, align 4
  %15 = getelementptr [1024 x [4 x i32]], [1024 x [4 x i32]]* %var_3, i32 0, i32 0, i32 0
  %16 = getelementptr i32, i32* %15, i32 %14
  store i32 0, i32* %16, align 4
  %17 = add i32 %14, 1
  store i32 %17, i32* %init_i_4, align 4
  br label %init_cond_1
init_end_1:
  %18 = getelementptr [1024 x [4 x i32]], [1024 x [4 x i32]]* %var_3, i32 0, i32 0, i32 0
  store i32 1, i32* %18, align 4
  %19 = getelementptr [1024 x [4 x i32]], [1024 x [4 x i32]]* %var_3, i32 0, i32 0, i32 1
  store i32 2, i32* %19, align 4
  %20 = getelementptr [1024 x [4 x i32]], [1024 x [4 x i32]]* %var_3, i32 0, i32 1, i32 0
  store i32 3, i32* %20, align 4
  %21 = getelementptr [1024 x [4 x i32]], [1024 x [4 x i32]]* %var_3, i32 0, i32 1, i32 1
  store i32 4, i32* %21, align 4
  %22 = getelementptr [1024 x [4 x i32]], [1024 x [4 x i32]]* %var_3, i32 0, i32 0
  %23 = getelementptr [4 x i32], [4 x i32]* %22, i32 0, i32 0
  %24 = call i32 @f1(i32* %23)
  call void @putint(i32 %24)
  call void @putch(i32 10)
  %25 = getelementptr [1024 x [4 x i32]], [1024 x [4 x i32]]* %var_3, i32 0, i32 2, i32 0
  %26 = load i32, i32* %25, align 4
  ret i32 %26
}

declare void @putint(i32)

declare void @putch(i32)

