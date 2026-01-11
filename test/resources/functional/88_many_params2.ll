; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @func(i32 %arg0, [59 x i32]* %arg1, i32 %arg2, i32* %arg3, i32 %arg4, i32 %arg5, i32* %arg6, i32 %arg7, i32 %arg8) {
entry:
  %a_0 = alloca i32, align 4
  store i32 %arg0, i32* %a_0, align 4
  %b_1 = alloca [59 x i32]*, align 4
  store [59 x i32]* %arg1, [59 x i32]** %b_1, align 4
  %c_2 = alloca i32, align 4
  store i32 %arg2, i32* %c_2, align 4
  %d_3 = alloca i32*, align 4
  store i32* %arg3, i32** %d_3, align 4
  %e_4 = alloca i32, align 4
  store i32 %arg4, i32* %e_4, align 4
  %f_5 = alloca i32, align 4
  store i32 %arg5, i32* %f_5, align 4
  %g_6 = alloca i32*, align 4
  store i32* %arg6, i32** %g_6, align 4
  %h_7 = alloca i32, align 4
  store i32 %arg7, i32* %h_7, align 4
  %i_8 = alloca i32, align 4
  store i32 %arg8, i32* %i_8, align 4
  %index_9 = alloca i32, align 4
  store i32 0, i32* %index_9, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %index_9, align 4
  %1 = icmp slt i32 %0, 10
  br i1 %1, label %w_b0, label %w_n0
w_b0:
  %2 = load [59 x i32]*, [59 x i32]** %b_1, align 4
  %3 = load i32, i32* %a_0, align 4
  %4 = load i32, i32* %index_9, align 4
  %5 = getelementptr [59 x i32], [59 x i32]* %2, i32 %3, i32 %4
  %6 = load i32, i32* %5, align 4
  call void @putint(i32 %6)
  %7 = load i32, i32* %index_9, align 4
  %8 = add i32 %7, 1
  store i32 %8, i32* %index_9, align 4
  br label %w_c0
w_n0:
  call void @putch(i32 10)
  %9 = load i32*, i32** %d_3, align 4
  %10 = load i32, i32* %c_2, align 4
  %11 = getelementptr i32, i32* %9, i32 %10
  %12 = load i32, i32* %11, align 4
  call void @putint(i32 %12)
  call void @putch(i32 10)
  br label %w_c1
w_c1:
  %13 = load i32, i32* %i_8, align 4
  %14 = icmp slt i32 %13, 10
  br i1 %14, label %w_b1, label %w_n1
w_b1:
  %15 = load i32*, i32** %g_6, align 4
  %16 = load i32, i32* %i_8, align 4
  %17 = getelementptr i32, i32* %15, i32 %16
  %18 = load i32, i32* %h_7, align 4
  %19 = mul i32 %18, 128875
  %20 = srem i32 %19, 3724
  store i32 %20, i32* %17, align 4
  %21 = load i32, i32* %i_8, align 4
  %22 = add i32 %21, 1
  store i32 %22, i32* %i_8, align 4
  %23 = load i32, i32* %h_7, align 4
  %24 = add i32 %23, 7
  store i32 %24, i32* %h_7, align 4
  br label %w_c1
w_n1:
  %25 = load i32, i32* %e_4, align 4
  %26 = load i32, i32* %f_5, align 4
  %27 = add i32 %25, %26
  ret i32 %27
}

declare void @putint(i32)

declare void @putch(i32)

define i32 @main() {
entry:
  %a_10 = alloca [61 x [67 x i32]], align 4
  %init_i_11 = alloca i32, align 4
  store i32 0, i32* %init_i_11, align 4
  br label %init_cond_0
init_cond_0:
  %0 = load i32, i32* %init_i_11, align 4
  %1 = icmp slt i32 %0, 4087
  br i1 %1, label %init_body_0, label %init_end_0
init_body_0:
  %2 = load i32, i32* %init_i_11, align 4
  %3 = getelementptr [61 x [67 x i32]], [61 x [67 x i32]]* %a_10, i32 0, i32 0, i32 0
  %4 = getelementptr i32, i32* %3, i32 %2
  store i32 0, i32* %4, align 4
  %5 = add i32 %2, 1
  store i32 %5, i32* %init_i_11, align 4
  br label %init_cond_0
init_end_0:
  %b_12 = alloca [53 x [59 x i32]], align 4
  %init_i_13 = alloca i32, align 4
  store i32 0, i32* %init_i_13, align 4
  br label %init_cond_1
init_cond_1:
  %6 = load i32, i32* %init_i_13, align 4
  %7 = icmp slt i32 %6, 3127
  br i1 %7, label %init_body_1, label %init_end_1
init_body_1:
  %8 = load i32, i32* %init_i_13, align 4
  %9 = getelementptr [53 x [59 x i32]], [53 x [59 x i32]]* %b_12, i32 0, i32 0, i32 0
  %10 = getelementptr i32, i32* %9, i32 %8
  store i32 0, i32* %10, align 4
  %11 = add i32 %8, 1
  store i32 %11, i32* %init_i_13, align 4
  br label %init_cond_1
init_end_1:
  %12 = getelementptr [61 x [67 x i32]], [61 x [67 x i32]]* %a_10, i32 0, i32 17, i32 1
  store i32 6, i32* %12, align 4
  %13 = getelementptr [61 x [67 x i32]], [61 x [67 x i32]]* %a_10, i32 0, i32 17, i32 3
  store i32 7, i32* %13, align 4
  %14 = getelementptr [61 x [67 x i32]], [61 x [67 x i32]]* %a_10, i32 0, i32 17, i32 4
  store i32 4, i32* %14, align 4
  %15 = getelementptr [61 x [67 x i32]], [61 x [67 x i32]]* %a_10, i32 0, i32 17, i32 7
  store i32 9, i32* %15, align 4
  %16 = getelementptr [61 x [67 x i32]], [61 x [67 x i32]]* %a_10, i32 0, i32 17, i32 11
  store i32 11, i32* %16, align 4
  %17 = getelementptr [53 x [59 x i32]], [53 x [59 x i32]]* %b_12, i32 0, i32 6, i32 1
  store i32 1, i32* %17, align 4
  %18 = getelementptr [53 x [59 x i32]], [53 x [59 x i32]]* %b_12, i32 0, i32 6, i32 2
  store i32 2, i32* %18, align 4
  %19 = getelementptr [53 x [59 x i32]], [53 x [59 x i32]]* %b_12, i32 0, i32 6, i32 3
  store i32 3, i32* %19, align 4
  %20 = getelementptr [53 x [59 x i32]], [53 x [59 x i32]]* %b_12, i32 0, i32 6, i32 9
  store i32 9, i32* %20, align 4
  %ret_14 = alloca i32, align 4
  %21 = getelementptr [61 x [67 x i32]], [61 x [67 x i32]]* %a_10, i32 0, i32 17, i32 1
  %22 = load i32, i32* %21, align 4
  %23 = getelementptr [53 x [59 x i32]], [53 x [59 x i32]]* %b_12, i32 0, i32 0
  %24 = getelementptr [61 x [67 x i32]], [61 x [67 x i32]]* %a_10, i32 0, i32 17, i32 3
  %25 = load i32, i32* %24, align 4
  %26 = getelementptr [61 x [67 x i32]], [61 x [67 x i32]]* %a_10, i32 0, i32 17
  %27 = getelementptr [67 x i32], [67 x i32]* %26, i32 0, i32 0
  %28 = getelementptr [53 x [59 x i32]], [53 x [59 x i32]]* %b_12, i32 0, i32 6, i32 3
  %29 = load i32, i32* %28, align 4
  %30 = getelementptr [53 x [59 x i32]], [53 x [59 x i32]]* %b_12, i32 0, i32 6, i32 0
  %31 = load i32, i32* %30, align 4
  %32 = getelementptr [53 x [59 x i32]], [53 x [59 x i32]]* %b_12, i32 0, i32 6
  %33 = getelementptr [59 x i32], [59 x i32]* %32, i32 0, i32 0
  %34 = getelementptr [53 x [59 x i32]], [53 x [59 x i32]]* %b_12, i32 0, i32 34, i32 4
  %35 = load i32, i32* %34, align 4
  %36 = getelementptr [53 x [59 x i32]], [53 x [59 x i32]]* %b_12, i32 0, i32 51, i32 18
  %37 = load i32, i32* %36, align 4
  %38 = call i32 @func(i32 %22, [59 x i32]* %23, i32 %25, i32* %27, i32 %29, i32 %31, i32* %33, i32 %35, i32 %37)
  %39 = mul i32 %38, 3
  store i32 %39, i32* %ret_14, align 4
  br label %w_c2
w_c2:
  %40 = load i32, i32* %ret_14, align 4
  %41 = icmp sge i32 %40, 0
  br i1 %41, label %w_b2, label %w_n2
w_b2:
  %42 = load i32, i32* %ret_14, align 4
  %43 = getelementptr [53 x [59 x i32]], [53 x [59 x i32]]* %b_12, i32 0, i32 6, i32 %42
  %44 = load i32, i32* %43, align 4
  call void @putint(i32 %44)
  call void @putch(i32 32)
  %45 = load i32, i32* %ret_14, align 4
  %46 = sub i32 %45, 1
  store i32 %46, i32* %ret_14, align 4
  br label %w_c2
w_n2:
  call void @putch(i32 10)
  ret i32 0
}

