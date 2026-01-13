; ModuleID = 'module'
source_filename = "module"

@n = global i32 zeroinitializer, align 4

define i32 @insertsort(i32* %arg0) {
entry:
  %a_0 = alloca i32*, align 4
  store i32* %arg0, i32** %a_0, align 4
  %var_1 = alloca i32, align 4
  %0 = load i32, i32* %var_1, align 4
  store i32 1, i32* %var_1, align 4
  br label %w_c0
w_c0:
  %1 = load i32, i32* %var_1, align 4
  %2 = load i32, i32* @n, align 4
  %3 = icmp slt i32 %1, %2
  br i1 %3, label %w_b0, label %w_n0
w_b0:
  %var_2 = alloca i32, align 4
  %4 = load i32, i32* %var_2, align 4
  %5 = load i32*, i32** %a_0, align 4
  %6 = load i32, i32* %var_1, align 4
  %7 = getelementptr i32, i32* %5, i32 %6
  %8 = load i32, i32* %7, align 4
  store i32 %8, i32* %var_2, align 4
  %var_3 = alloca i32, align 4
  %9 = load i32, i32* %var_3, align 4
  %10 = load i32, i32* %var_1, align 4
  %11 = sub i32 %10, 1
  store i32 %11, i32* %var_3, align 4
  br label %w_c1
w_c1:
  %12 = load i32, i32* %var_3, align 4
  %13 = sub i32 0, 1
  %14 = icmp sgt i32 %12, %13
  br i1 %14, label %and_next_2, label %w_n1
and_next_2:
  %15 = load i32, i32* %var_2, align 4
  %16 = load i32*, i32** %a_0, align 4
  %17 = load i32, i32* %var_3, align 4
  %18 = getelementptr i32, i32* %16, i32 %17
  %19 = load i32, i32* %18, align 4
  %20 = icmp slt i32 %15, %19
  br i1 %20, label %w_b1, label %w_n1
w_b1:
  %21 = load i32*, i32** %a_0, align 4
  %22 = load i32, i32* %var_3, align 4
  %23 = add i32 %22, 1
  %24 = getelementptr i32, i32* %21, i32 %23
  %25 = load i32, i32* %24, align 4
  %26 = load i32*, i32** %a_0, align 4
  %27 = load i32, i32* %var_3, align 4
  %28 = getelementptr i32, i32* %26, i32 %27
  %29 = load i32, i32* %28, align 4
  store i32 %29, i32* %24, align 4
  %30 = load i32, i32* %var_3, align 4
  %31 = load i32, i32* %var_3, align 4
  %32 = sub i32 %31, 1
  store i32 %32, i32* %var_3, align 4
  br label %w_c1
w_n1:
  %33 = load i32*, i32** %a_0, align 4
  %34 = load i32, i32* %var_3, align 4
  %35 = add i32 %34, 1
  %36 = getelementptr i32, i32* %33, i32 %35
  %37 = load i32, i32* %36, align 4
  %38 = load i32, i32* %var_2, align 4
  store i32 %38, i32* %36, align 4
  %39 = load i32, i32* %var_1, align 4
  %40 = load i32, i32* %var_1, align 4
  %41 = add i32 %40, 1
  store i32 %41, i32* %var_1, align 4
  br label %w_c0
w_n0:
  ret i32 0
}

define i32 @main() {
entry:
  %0 = load i32, i32* @n, align 4
  store i32 10, i32* @n, align 4
  %var_4 = alloca [10 x i32], align 4
  %1 = getelementptr [10 x i32], [10 x i32]* %var_4, i32 0, i32 0
  %2 = load i32, i32* %1, align 4
  store i32 4, i32* %1, align 4
  %3 = getelementptr [10 x i32], [10 x i32]* %var_4, i32 0, i32 1
  %4 = load i32, i32* %3, align 4
  store i32 3, i32* %3, align 4
  %5 = getelementptr [10 x i32], [10 x i32]* %var_4, i32 0, i32 2
  %6 = load i32, i32* %5, align 4
  store i32 9, i32* %5, align 4
  %7 = getelementptr [10 x i32], [10 x i32]* %var_4, i32 0, i32 3
  %8 = load i32, i32* %7, align 4
  store i32 2, i32* %7, align 4
  %9 = getelementptr [10 x i32], [10 x i32]* %var_4, i32 0, i32 4
  %10 = load i32, i32* %9, align 4
  store i32 0, i32* %9, align 4
  %11 = getelementptr [10 x i32], [10 x i32]* %var_4, i32 0, i32 5
  %12 = load i32, i32* %11, align 4
  store i32 1, i32* %11, align 4
  %13 = getelementptr [10 x i32], [10 x i32]* %var_4, i32 0, i32 6
  %14 = load i32, i32* %13, align 4
  store i32 6, i32* %13, align 4
  %15 = getelementptr [10 x i32], [10 x i32]* %var_4, i32 0, i32 7
  %16 = load i32, i32* %15, align 4
  store i32 5, i32* %15, align 4
  %17 = getelementptr [10 x i32], [10 x i32]* %var_4, i32 0, i32 8
  %18 = load i32, i32* %17, align 4
  store i32 7, i32* %17, align 4
  %19 = getelementptr [10 x i32], [10 x i32]* %var_4, i32 0, i32 9
  %20 = load i32, i32* %19, align 4
  store i32 8, i32* %19, align 4
  %var_5 = alloca i32, align 4
  %21 = load i32, i32* %var_5, align 4
  %22 = getelementptr [10 x i32], [10 x i32]* %var_4, i32 0, i32 0
  %23 = call i32 @insertsort(i32* %22)
  store i32 %23, i32* %var_5, align 4
  br label %w_c0
w_c0:
  %24 = load i32, i32* %var_5, align 4
  %25 = load i32, i32* @n, align 4
  %26 = icmp slt i32 %24, %25
  br i1 %26, label %w_b0, label %w_n0
w_b0:
  %var_6 = alloca i32, align 4
  %27 = load i32, i32* %var_6, align 4
  %28 = load i32, i32* %var_5, align 4
  %29 = getelementptr [10 x i32], [10 x i32]* %var_4, i32 0, i32 %28
  %30 = load i32, i32* %29, align 4
  store i32 %30, i32* %var_6, align 4
  %31 = load i32, i32* %var_6, align 4
  call void @putint(i32 %31)
  %32 = load i32, i32* %var_6, align 4
  store i32 10, i32* %var_6, align 4
  %33 = load i32, i32* %var_6, align 4
  call void @putch(i32 %33)
  %34 = load i32, i32* %var_5, align 4
  %35 = load i32, i32* %var_5, align 4
  %36 = add i32 %35, 1
  store i32 %36, i32* %var_5, align 4
  br label %w_c0
w_n0:
  ret i32 0
}

declare void @putint(i32)

declare void @putch(i32)

