; ModuleID = 'module'
source_filename = "module"

@n = global i32 zeroinitializer, align 4

define i32 @counting_sort(i32* %arg0, i32* %arg1, i32 %arg2) {
entry:
  %ini_arr_0 = alloca i32*, align 4
  store i32* %arg0, i32** %ini_arr_0, align 4
  %sorted_arr_1 = alloca i32*, align 4
  store i32* %arg1, i32** %sorted_arr_1, align 4
  %n_2 = alloca i32, align 4
  store i32 %arg2, i32* %n_2, align 4
  %var_3 = alloca [10 x i32], align 4
  %var_4 = alloca i32, align 4
  %var_5 = alloca i32, align 4
  %var_6 = alloca i32, align 4
  %0 = load i32, i32* %var_6, align 4
  store i32 0, i32* %var_6, align 4
  %1 = load i32, i32* %var_4, align 4
  store i32 0, i32* %var_4, align 4
  %2 = load i32, i32* %var_5, align 4
  store i32 0, i32* %var_5, align 4
  br label %w_c0
w_c0:
  %3 = load i32, i32* %var_6, align 4
  %4 = icmp slt i32 %3, 10
  br i1 %4, label %w_b0, label %w_n0
w_b0:
  %5 = load i32, i32* %var_6, align 4
  %6 = getelementptr [10 x i32], [10 x i32]* %var_3, i32 0, i32 %5
  %7 = load i32, i32* %6, align 4
  store i32 0, i32* %6, align 4
  %8 = load i32, i32* %var_6, align 4
  %9 = load i32, i32* %var_6, align 4
  %10 = add i32 %9, 1
  store i32 %10, i32* %var_6, align 4
  br label %w_c0
w_n0:
  br label %w_c1
w_c1:
  %11 = load i32, i32* %var_4, align 4
  %12 = load i32, i32* %n_2, align 4
  %13 = icmp slt i32 %11, %12
  br i1 %13, label %w_b1, label %w_n1
w_b1:
  %14 = load i32*, i32** %ini_arr_0, align 4
  %15 = load i32, i32* %var_4, align 4
  %16 = getelementptr i32, i32* %14, i32 %15
  %17 = load i32, i32* %16, align 4
  %18 = getelementptr [10 x i32], [10 x i32]* %var_3, i32 0, i32 %17
  %19 = load i32, i32* %18, align 4
  %20 = load i32*, i32** %ini_arr_0, align 4
  %21 = load i32, i32* %var_4, align 4
  %22 = getelementptr i32, i32* %20, i32 %21
  %23 = load i32, i32* %22, align 4
  %24 = getelementptr [10 x i32], [10 x i32]* %var_3, i32 0, i32 %23
  %25 = load i32, i32* %24, align 4
  %26 = add i32 %25, 1
  store i32 %26, i32* %18, align 4
  %27 = load i32, i32* %var_4, align 4
  %28 = load i32, i32* %var_4, align 4
  %29 = add i32 %28, 1
  store i32 %29, i32* %var_4, align 4
  br label %w_c1
w_n1:
  %30 = load i32, i32* %var_6, align 4
  store i32 1, i32* %var_6, align 4
  br label %w_c2
w_c2:
  %31 = load i32, i32* %var_6, align 4
  %32 = icmp slt i32 %31, 10
  br i1 %32, label %w_b2, label %w_n2
w_b2:
  %33 = load i32, i32* %var_6, align 4
  %34 = getelementptr [10 x i32], [10 x i32]* %var_3, i32 0, i32 %33
  %35 = load i32, i32* %34, align 4
  %36 = load i32, i32* %var_6, align 4
  %37 = getelementptr [10 x i32], [10 x i32]* %var_3, i32 0, i32 %36
  %38 = load i32, i32* %37, align 4
  %39 = load i32, i32* %var_6, align 4
  %40 = sub i32 %39, 1
  %41 = getelementptr [10 x i32], [10 x i32]* %var_3, i32 0, i32 %40
  %42 = load i32, i32* %41, align 4
  %43 = add i32 %38, %42
  store i32 %43, i32* %34, align 4
  %44 = load i32, i32* %var_6, align 4
  %45 = load i32, i32* %var_6, align 4
  %46 = add i32 %45, 1
  store i32 %46, i32* %var_6, align 4
  br label %w_c2
w_n2:
  %47 = load i32, i32* %var_5, align 4
  %48 = load i32, i32* %n_2, align 4
  store i32 %48, i32* %var_5, align 4
  br label %w_c3
w_c3:
  %49 = load i32, i32* %var_5, align 4
  %50 = icmp sgt i32 %49, 0
  br i1 %50, label %w_b3, label %w_n3
w_b3:
  %51 = load i32*, i32** %ini_arr_0, align 4
  %52 = load i32, i32* %var_5, align 4
  %53 = sub i32 %52, 1
  %54 = getelementptr i32, i32* %51, i32 %53
  %55 = load i32, i32* %54, align 4
  %56 = getelementptr [10 x i32], [10 x i32]* %var_3, i32 0, i32 %55
  %57 = load i32, i32* %56, align 4
  %58 = load i32*, i32** %ini_arr_0, align 4
  %59 = load i32, i32* %var_5, align 4
  %60 = sub i32 %59, 1
  %61 = getelementptr i32, i32* %58, i32 %60
  %62 = load i32, i32* %61, align 4
  %63 = getelementptr [10 x i32], [10 x i32]* %var_3, i32 0, i32 %62
  %64 = load i32, i32* %63, align 4
  %65 = sub i32 %64, 1
  store i32 %65, i32* %56, align 4
  %66 = load i32*, i32** %sorted_arr_1, align 4
  %67 = load i32*, i32** %ini_arr_0, align 4
  %68 = load i32, i32* %var_5, align 4
  %69 = sub i32 %68, 1
  %70 = getelementptr i32, i32* %67, i32 %69
  %71 = load i32, i32* %70, align 4
  %72 = getelementptr [10 x i32], [10 x i32]* %var_3, i32 0, i32 %71
  %73 = load i32, i32* %72, align 4
  %74 = getelementptr i32, i32* %66, i32 %73
  %75 = load i32, i32* %74, align 4
  %76 = load i32*, i32** %ini_arr_0, align 4
  %77 = load i32, i32* %var_5, align 4
  %78 = sub i32 %77, 1
  %79 = getelementptr i32, i32* %76, i32 %78
  %80 = load i32, i32* %79, align 4
  store i32 %80, i32* %74, align 4
  %81 = load i32, i32* %var_5, align 4
  %82 = load i32, i32* %var_5, align 4
  %83 = sub i32 %82, 1
  store i32 %83, i32* %var_5, align 4
  br label %w_c3
w_n3:
  ret i32 0
}

define i32 @main() {
entry:
  %0 = load i32, i32* @n, align 4
  store i32 10, i32* @n, align 4
  %var_7 = alloca [10 x i32], align 4
  %1 = getelementptr [10 x i32], [10 x i32]* %var_7, i32 0, i32 0
  %2 = load i32, i32* %1, align 4
  store i32 4, i32* %1, align 4
  %3 = getelementptr [10 x i32], [10 x i32]* %var_7, i32 0, i32 1
  %4 = load i32, i32* %3, align 4
  store i32 3, i32* %3, align 4
  %5 = getelementptr [10 x i32], [10 x i32]* %var_7, i32 0, i32 2
  %6 = load i32, i32* %5, align 4
  store i32 9, i32* %5, align 4
  %7 = getelementptr [10 x i32], [10 x i32]* %var_7, i32 0, i32 3
  %8 = load i32, i32* %7, align 4
  store i32 2, i32* %7, align 4
  %9 = getelementptr [10 x i32], [10 x i32]* %var_7, i32 0, i32 4
  %10 = load i32, i32* %9, align 4
  store i32 0, i32* %9, align 4
  %11 = getelementptr [10 x i32], [10 x i32]* %var_7, i32 0, i32 5
  %12 = load i32, i32* %11, align 4
  store i32 1, i32* %11, align 4
  %13 = getelementptr [10 x i32], [10 x i32]* %var_7, i32 0, i32 6
  %14 = load i32, i32* %13, align 4
  store i32 6, i32* %13, align 4
  %15 = getelementptr [10 x i32], [10 x i32]* %var_7, i32 0, i32 7
  %16 = load i32, i32* %15, align 4
  store i32 5, i32* %15, align 4
  %17 = getelementptr [10 x i32], [10 x i32]* %var_7, i32 0, i32 8
  %18 = load i32, i32* %17, align 4
  store i32 7, i32* %17, align 4
  %19 = getelementptr [10 x i32], [10 x i32]* %var_7, i32 0, i32 9
  %20 = load i32, i32* %19, align 4
  store i32 8, i32* %19, align 4
  %var_8 = alloca i32, align 4
  %21 = load i32, i32* %var_8, align 4
  store i32 0, i32* %var_8, align 4
  %var_9 = alloca [10 x i32], align 4
  %22 = load i32, i32* %var_8, align 4
  %23 = getelementptr [10 x i32], [10 x i32]* %var_7, i32 0, i32 0
  %24 = getelementptr [10 x i32], [10 x i32]* %var_9, i32 0, i32 0
  %25 = load i32, i32* @n, align 4
  %26 = call i32 @counting_sort(i32* %23, i32* %24, i32 %25)
  store i32 %26, i32* %var_8, align 4
  br label %w_c0
w_c0:
  %27 = load i32, i32* %var_8, align 4
  %28 = load i32, i32* @n, align 4
  %29 = icmp slt i32 %27, %28
  br i1 %29, label %w_b0, label %w_n0
w_b0:
  %var_10 = alloca i32, align 4
  %30 = load i32, i32* %var_10, align 4
  %31 = load i32, i32* %var_8, align 4
  %32 = getelementptr [10 x i32], [10 x i32]* %var_9, i32 0, i32 %31
  %33 = load i32, i32* %32, align 4
  store i32 %33, i32* %var_10, align 4
  %34 = load i32, i32* %var_10, align 4
  call void @putint(i32 %34)
  %35 = load i32, i32* %var_10, align 4
  store i32 10, i32* %var_10, align 4
  %36 = load i32, i32* %var_10, align 4
  call void @putch(i32 %36)
  %37 = load i32, i32* %var_8, align 4
  %38 = load i32, i32* %var_8, align 4
  %39 = add i32 %38, 1
  store i32 %39, i32* %var_8, align 4
  br label %w_c0
w_n0:
  ret i32 0
}

declare void @putint(i32)

declare void @putch(i32)

