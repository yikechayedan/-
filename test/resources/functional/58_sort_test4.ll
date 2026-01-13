; ModuleID = 'module'
source_filename = "module"

@n = global i32 zeroinitializer, align 4

define i32 @select_sort(i32* %arg0, i32 %arg1) {
entry:
  %A_0 = alloca i32*, align 4
  store i32* %arg0, i32** %A_0, align 4
  %n_1 = alloca i32, align 4
  store i32 %arg1, i32* %n_1, align 4
  %var_2 = alloca i32, align 4
  %var_3 = alloca i32, align 4
  %var_4 = alloca i32, align 4
  %0 = load i32, i32* %var_2, align 4
  store i32 0, i32* %var_2, align 4
  br label %w_c0
w_c0:
  %1 = load i32, i32* %var_2, align 4
  %2 = load i32, i32* %n_1, align 4
  %3 = sub i32 %2, 1
  %4 = icmp slt i32 %1, %3
  br i1 %4, label %w_b0, label %w_n0
w_b0:
  %5 = load i32, i32* %var_4, align 4
  %6 = load i32, i32* %var_2, align 4
  store i32 %6, i32* %var_4, align 4
  %7 = load i32, i32* %var_3, align 4
  %8 = load i32, i32* %var_2, align 4
  %9 = add i32 %8, 1
  store i32 %9, i32* %var_3, align 4
  br label %w_c1
w_c1:
  %10 = load i32, i32* %var_3, align 4
  %11 = load i32, i32* %n_1, align 4
  %12 = icmp slt i32 %10, %11
  br i1 %12, label %w_b1, label %w_n1
w_b1:
  %13 = load i32*, i32** %A_0, align 4
  %14 = load i32, i32* %var_4, align 4
  %15 = getelementptr i32, i32* %13, i32 %14
  %16 = load i32, i32* %15, align 4
  %17 = load i32*, i32** %A_0, align 4
  %18 = load i32, i32* %var_3, align 4
  %19 = getelementptr i32, i32* %17, i32 %18
  %20 = load i32, i32* %19, align 4
  %21 = icmp sgt i32 %16, %20
  br i1 %21, label %if_t2, label %if_n2
if_t2:
  %22 = load i32, i32* %var_4, align 4
  %23 = load i32, i32* %var_3, align 4
  store i32 %23, i32* %var_4, align 4
  br label %if_n2
if_n2:
  %24 = load i32, i32* %var_3, align 4
  %25 = load i32, i32* %var_3, align 4
  %26 = add i32 %25, 1
  store i32 %26, i32* %var_3, align 4
  br label %w_c1
w_n1:
  %27 = load i32, i32* %var_4, align 4
  %28 = load i32, i32* %var_2, align 4
  %29 = icmp ne i32 %27, %28
  br i1 %29, label %if_t3, label %if_n3
if_t3:
  %var_5 = alloca i32, align 4
  %30 = load i32, i32* %var_5, align 4
  %31 = load i32*, i32** %A_0, align 4
  %32 = load i32, i32* %var_4, align 4
  %33 = getelementptr i32, i32* %31, i32 %32
  %34 = load i32, i32* %33, align 4
  store i32 %34, i32* %var_5, align 4
  %35 = load i32*, i32** %A_0, align 4
  %36 = load i32, i32* %var_4, align 4
  %37 = getelementptr i32, i32* %35, i32 %36
  %38 = load i32, i32* %37, align 4
  %39 = load i32*, i32** %A_0, align 4
  %40 = load i32, i32* %var_2, align 4
  %41 = getelementptr i32, i32* %39, i32 %40
  %42 = load i32, i32* %41, align 4
  store i32 %42, i32* %37, align 4
  %43 = load i32*, i32** %A_0, align 4
  %44 = load i32, i32* %var_2, align 4
  %45 = getelementptr i32, i32* %43, i32 %44
  %46 = load i32, i32* %45, align 4
  %47 = load i32, i32* %var_5, align 4
  store i32 %47, i32* %45, align 4
  br label %if_n3
if_n3:
  %48 = load i32, i32* %var_2, align 4
  %49 = load i32, i32* %var_2, align 4
  %50 = add i32 %49, 1
  store i32 %50, i32* %var_2, align 4
  br label %w_c0
w_n0:
  ret i32 0
}

define i32 @main() {
entry:
  %0 = load i32, i32* @n, align 4
  store i32 10, i32* @n, align 4
  %var_6 = alloca [10 x i32], align 4
  %1 = getelementptr [10 x i32], [10 x i32]* %var_6, i32 0, i32 0
  %2 = load i32, i32* %1, align 4
  store i32 4, i32* %1, align 4
  %3 = getelementptr [10 x i32], [10 x i32]* %var_6, i32 0, i32 1
  %4 = load i32, i32* %3, align 4
  store i32 3, i32* %3, align 4
  %5 = getelementptr [10 x i32], [10 x i32]* %var_6, i32 0, i32 2
  %6 = load i32, i32* %5, align 4
  store i32 9, i32* %5, align 4
  %7 = getelementptr [10 x i32], [10 x i32]* %var_6, i32 0, i32 3
  %8 = load i32, i32* %7, align 4
  store i32 2, i32* %7, align 4
  %9 = getelementptr [10 x i32], [10 x i32]* %var_6, i32 0, i32 4
  %10 = load i32, i32* %9, align 4
  store i32 0, i32* %9, align 4
  %11 = getelementptr [10 x i32], [10 x i32]* %var_6, i32 0, i32 5
  %12 = load i32, i32* %11, align 4
  store i32 1, i32* %11, align 4
  %13 = getelementptr [10 x i32], [10 x i32]* %var_6, i32 0, i32 6
  %14 = load i32, i32* %13, align 4
  store i32 6, i32* %13, align 4
  %15 = getelementptr [10 x i32], [10 x i32]* %var_6, i32 0, i32 7
  %16 = load i32, i32* %15, align 4
  store i32 5, i32* %15, align 4
  %17 = getelementptr [10 x i32], [10 x i32]* %var_6, i32 0, i32 8
  %18 = load i32, i32* %17, align 4
  store i32 7, i32* %17, align 4
  %19 = getelementptr [10 x i32], [10 x i32]* %var_6, i32 0, i32 9
  %20 = load i32, i32* %19, align 4
  store i32 8, i32* %19, align 4
  %var_7 = alloca i32, align 4
  %21 = load i32, i32* %var_7, align 4
  store i32 0, i32* %var_7, align 4
  %22 = load i32, i32* %var_7, align 4
  %23 = getelementptr [10 x i32], [10 x i32]* %var_6, i32 0, i32 0
  %24 = load i32, i32* @n, align 4
  %25 = call i32 @select_sort(i32* %23, i32 %24)
  store i32 %25, i32* %var_7, align 4
  br label %w_c0
w_c0:
  %26 = load i32, i32* %var_7, align 4
  %27 = load i32, i32* @n, align 4
  %28 = icmp slt i32 %26, %27
  br i1 %28, label %w_b0, label %w_n0
w_b0:
  %var_8 = alloca i32, align 4
  %29 = load i32, i32* %var_8, align 4
  %30 = load i32, i32* %var_7, align 4
  %31 = getelementptr [10 x i32], [10 x i32]* %var_6, i32 0, i32 %30
  %32 = load i32, i32* %31, align 4
  store i32 %32, i32* %var_8, align 4
  %33 = load i32, i32* %var_8, align 4
  call void @putint(i32 %33)
  %34 = load i32, i32* %var_8, align 4
  store i32 10, i32* %var_8, align 4
  %35 = load i32, i32* %var_8, align 4
  call void @putch(i32 %35)
  %36 = load i32, i32* %var_7, align 4
  %37 = load i32, i32* %var_7, align 4
  %38 = add i32 %37, 1
  store i32 %38, i32* %var_7, align 4
  br label %w_c0
w_n0:
  ret i32 0
}

declare void @putint(i32)

declare void @putch(i32)

