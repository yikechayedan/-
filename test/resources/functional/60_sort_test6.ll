; ModuleID = 'moudle'
source_filename = "moudle"

@n = global i32 zeroinitializer, align 4

define i32 @counting_sort(i32* %arg0, i32* %arg1, i32 %arg2) {
entry:
  %ini_arr_0 = alloca i32*, align 4
  store i32* %arg0, i32** %ini_arr_0, align 4
  %sorted_arr_1 = alloca i32*, align 4
  store i32* %arg1, i32** %sorted_arr_1, align 4
  %n_2 = alloca i32, align 4
  store i32 %arg2, i32* %n_2, align 4
  %count_arr_3 = alloca [10 x i32], align 4
  %i_4 = alloca i32, align 4
  %j_5 = alloca i32, align 4
  %k_6 = alloca i32, align 4
  store i32 0, i32* %k_6, align 4
  store i32 0, i32* %i_4, align 4
  store i32 0, i32* %j_5, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %k_6, align 4
  %1 = icmp slt i32 %0, 10
  br i1 %1, label %w_b0, label %w_n0
w_b0:
  %2 = load i32, i32* %k_6, align 4
  %3 = getelementptr [10 x i32], [10 x i32]* %count_arr_3, i32 0, i32 %2
  store i32 0, i32* %3, align 4
  %4 = load i32, i32* %k_6, align 4
  %5 = add i32 %4, 1
  store i32 %5, i32* %k_6, align 4
  br label %w_c0
w_n0:
  br label %w_c1
w_c1:
  %6 = load i32, i32* %i_4, align 4
  %7 = load i32, i32* %n_2, align 4
  %8 = icmp slt i32 %6, %7
  br i1 %8, label %w_b1, label %w_n1
w_b1:
  %9 = load i32*, i32** %ini_arr_0, align 4
  %10 = load i32, i32* %i_4, align 4
  %11 = getelementptr i32, i32* %9, i32 %10
  %12 = load i32, i32* %11, align 4
  %13 = getelementptr [10 x i32], [10 x i32]* %count_arr_3, i32 0, i32 %12
  %14 = load i32*, i32** %ini_arr_0, align 4
  %15 = load i32, i32* %i_4, align 4
  %16 = getelementptr i32, i32* %14, i32 %15
  %17 = load i32, i32* %16, align 4
  %18 = getelementptr [10 x i32], [10 x i32]* %count_arr_3, i32 0, i32 %17
  %19 = load i32, i32* %18, align 4
  %20 = add i32 %19, 1
  store i32 %20, i32* %13, align 4
  %21 = load i32, i32* %i_4, align 4
  %22 = add i32 %21, 1
  store i32 %22, i32* %i_4, align 4
  br label %w_c1
w_n1:
  store i32 1, i32* %k_6, align 4
  br label %w_c2
w_c2:
  %23 = load i32, i32* %k_6, align 4
  %24 = icmp slt i32 %23, 10
  br i1 %24, label %w_b2, label %w_n2
w_b2:
  %25 = load i32, i32* %k_6, align 4
  %26 = getelementptr [10 x i32], [10 x i32]* %count_arr_3, i32 0, i32 %25
  %27 = load i32, i32* %k_6, align 4
  %28 = getelementptr [10 x i32], [10 x i32]* %count_arr_3, i32 0, i32 %27
  %29 = load i32, i32* %28, align 4
  %30 = load i32, i32* %k_6, align 4
  %31 = sub i32 %30, 1
  %32 = getelementptr [10 x i32], [10 x i32]* %count_arr_3, i32 0, i32 %31
  %33 = load i32, i32* %32, align 4
  %34 = add i32 %29, %33
  store i32 %34, i32* %26, align 4
  %35 = load i32, i32* %k_6, align 4
  %36 = add i32 %35, 1
  store i32 %36, i32* %k_6, align 4
  br label %w_c2
w_n2:
  %37 = load i32, i32* %n_2, align 4
  store i32 %37, i32* %j_5, align 4
  br label %w_c3
w_c3:
  %38 = load i32, i32* %j_5, align 4
  %39 = icmp sgt i32 %38, 0
  br i1 %39, label %w_b3, label %w_n3
w_b3:
  %40 = load i32*, i32** %ini_arr_0, align 4
  %41 = load i32, i32* %j_5, align 4
  %42 = sub i32 %41, 1
  %43 = getelementptr i32, i32* %40, i32 %42
  %44 = load i32, i32* %43, align 4
  %45 = getelementptr [10 x i32], [10 x i32]* %count_arr_3, i32 0, i32 %44
  %46 = load i32*, i32** %ini_arr_0, align 4
  %47 = load i32, i32* %j_5, align 4
  %48 = sub i32 %47, 1
  %49 = getelementptr i32, i32* %46, i32 %48
  %50 = load i32, i32* %49, align 4
  %51 = getelementptr [10 x i32], [10 x i32]* %count_arr_3, i32 0, i32 %50
  %52 = load i32, i32* %51, align 4
  %53 = sub i32 %52, 1
  store i32 %53, i32* %45, align 4
  %54 = load i32*, i32** %sorted_arr_1, align 4
  %55 = load i32*, i32** %ini_arr_0, align 4
  %56 = load i32, i32* %j_5, align 4
  %57 = sub i32 %56, 1
  %58 = getelementptr i32, i32* %55, i32 %57
  %59 = load i32, i32* %58, align 4
  %60 = getelementptr [10 x i32], [10 x i32]* %count_arr_3, i32 0, i32 %59
  %61 = load i32, i32* %60, align 4
  %62 = getelementptr i32, i32* %54, i32 %61
  %63 = load i32*, i32** %ini_arr_0, align 4
  %64 = load i32, i32* %j_5, align 4
  %65 = sub i32 %64, 1
  %66 = getelementptr i32, i32* %63, i32 %65
  %67 = load i32, i32* %66, align 4
  store i32 %67, i32* %62, align 4
  %68 = load i32, i32* %j_5, align 4
  %69 = sub i32 %68, 1
  store i32 %69, i32* %j_5, align 4
  br label %w_c3
w_n3:
  ret i32 0
}

define i32 @main() {
entry:
  store i32 10, i32* @n, align 4
  %a_7 = alloca [10 x i32], align 4
  %0 = getelementptr [10 x i32], [10 x i32]* %a_7, i32 0, i32 0
  store i32 4, i32* %0, align 4
  %1 = getelementptr [10 x i32], [10 x i32]* %a_7, i32 0, i32 1
  store i32 3, i32* %1, align 4
  %2 = getelementptr [10 x i32], [10 x i32]* %a_7, i32 0, i32 2
  store i32 9, i32* %2, align 4
  %3 = getelementptr [10 x i32], [10 x i32]* %a_7, i32 0, i32 3
  store i32 2, i32* %3, align 4
  %4 = getelementptr [10 x i32], [10 x i32]* %a_7, i32 0, i32 4
  store i32 0, i32* %4, align 4
  %5 = getelementptr [10 x i32], [10 x i32]* %a_7, i32 0, i32 5
  store i32 1, i32* %5, align 4
  %6 = getelementptr [10 x i32], [10 x i32]* %a_7, i32 0, i32 6
  store i32 6, i32* %6, align 4
  %7 = getelementptr [10 x i32], [10 x i32]* %a_7, i32 0, i32 7
  store i32 5, i32* %7, align 4
  %8 = getelementptr [10 x i32], [10 x i32]* %a_7, i32 0, i32 8
  store i32 7, i32* %8, align 4
  %9 = getelementptr [10 x i32], [10 x i32]* %a_7, i32 0, i32 9
  store i32 8, i32* %9, align 4
  %i_8 = alloca i32, align 4
  store i32 0, i32* %i_8, align 4
  %b_9 = alloca [10 x i32], align 4
  %10 = getelementptr [10 x i32], [10 x i32]* %a_7, i32 0, i32 0
  %11 = getelementptr [10 x i32], [10 x i32]* %b_9, i32 0, i32 0
  %12 = load i32, i32* @n, align 4
  %13 = call i32 @counting_sort(i32* %10, i32* %11, i32 %12)
  store i32 %13, i32* %i_8, align 4
  br label %w_c0
w_c0:
  %14 = load i32, i32* %i_8, align 4
  %15 = load i32, i32* @n, align 4
  %16 = icmp slt i32 %14, %15
  br i1 %16, label %w_b0, label %w_n0
w_b0:
  %tmp_10 = alloca i32, align 4
  %17 = load i32, i32* %i_8, align 4
  %18 = getelementptr [10 x i32], [10 x i32]* %b_9, i32 0, i32 %17
  %19 = load i32, i32* %18, align 4
  store i32 %19, i32* %tmp_10, align 4
  %20 = load i32, i32* %tmp_10, align 4
  call void @putint(i32 %20)
  store i32 10, i32* %tmp_10, align 4
  %21 = load i32, i32* %tmp_10, align 4
  call void @putch(i32 %21)
  %22 = load i32, i32* %i_8, align 4
  %23 = add i32 %22, 1
  store i32 %23, i32* %i_8, align 4
  br label %w_c0
w_n0:
  ret i32 0
}

declare void @putint(i32)

declare void @putch(i32)

