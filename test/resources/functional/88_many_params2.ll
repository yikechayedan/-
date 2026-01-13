; ModuleID = 'module'
source_filename = "module"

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
  %var_9 = alloca i32, align 4
  store i32 0, i32* %var_9, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %var_9, align 4
  %1 = icmp slt i32 %0, 10
  br i1 %1, label %w_b0, label %w_n0
w_b0:
  %2 = load [59 x i32]*, [59 x i32]** %b_1, align 4
  %3 = load i32, i32* %a_0, align 4
  %4 = load i32, i32* %var_9, align 4
  %5 = getelementptr [59 x i32], [59 x i32]* %2, i32 %3, i32 %4
  %6 = load i32, i32* %5, align 4
  call void @putint(i32 %6)
  %7 = load i32, i32* %var_9, align 4
  %8 = load i32, i32* %var_9, align 4
  %9 = add i32 %8, 1
  store i32 %9, i32* %var_9, align 4
  br label %w_c0
w_n0:
  call void @putch(i32 10)
  %10 = load i32*, i32** %d_3, align 4
  %11 = load i32, i32* %c_2, align 4
  %12 = getelementptr i32, i32* %10, i32 %11
  %13 = load i32, i32* %12, align 4
  call void @putint(i32 %13)
  call void @putch(i32 10)
  br label %w_c1
w_c1:
  %14 = load i32, i32* %i_8, align 4
  %15 = icmp slt i32 %14, 10
  br i1 %15, label %w_b1, label %w_n1
w_b1:
  %16 = load i32*, i32** %g_6, align 4
  %17 = load i32, i32* %i_8, align 4
  %18 = getelementptr i32, i32* %16, i32 %17
  %19 = load i32, i32* %18, align 4
  %20 = load i32, i32* %h_7, align 4
  %21 = mul i32 %20, 128875
  %22 = srem i32 %21, 3724
  store i32 %22, i32* %18, align 4
  %23 = load i32, i32* %i_8, align 4
  %24 = load i32, i32* %i_8, align 4
  %25 = add i32 %24, 1
  store i32 %25, i32* %i_8, align 4
  %26 = load i32, i32* %h_7, align 4
  %27 = load i32, i32* %h_7, align 4
  %28 = add i32 %27, 7
  store i32 %28, i32* %h_7, align 4
  br label %w_c1
w_n1:
  %29 = load i32, i32* %e_4, align 4
  %30 = load i32, i32* %f_5, align 4
  %31 = add i32 %29, %30
  ret i32 %31
}

declare void @putint(i32)

declare void @putch(i32)

define i32 @main() {
entry:
  %var_10 = alloca [61 x [67 x i32]], align 4
  %init_i_11 = alloca i32, align 4
  store i32 0, i32* %init_i_11, align 4
  br label %init_cond_0
init_cond_0:
  %0 = load i32, i32* %init_i_11, align 4
  %1 = icmp slt i32 %0, 4087
  br i1 %1, label %init_body_0, label %init_end_0
init_body_0:
  %2 = load i32, i32* %init_i_11, align 4
  %3 = getelementptr [61 x [67 x i32]], [61 x [67 x i32]]* %var_10, i32 0, i32 0, i32 0
  %4 = getelementptr i32, i32* %3, i32 %2
  store i32 0, i32* %4, align 4
  %5 = add i32 %2, 1
  store i32 %5, i32* %init_i_11, align 4
  br label %init_cond_0
init_end_0:
  %var_12 = alloca [53 x [59 x i32]], align 4
  %init_i_13 = alloca i32, align 4
  store i32 0, i32* %init_i_13, align 4
  br label %init_cond_1
init_cond_1:
  %6 = load i32, i32* %init_i_13, align 4
  %7 = icmp slt i32 %6, 3127
  br i1 %7, label %init_body_1, label %init_end_1
init_body_1:
  %8 = load i32, i32* %init_i_13, align 4
  %9 = getelementptr [53 x [59 x i32]], [53 x [59 x i32]]* %var_12, i32 0, i32 0, i32 0
  %10 = getelementptr i32, i32* %9, i32 %8
  store i32 0, i32* %10, align 4
  %11 = add i32 %8, 1
  store i32 %11, i32* %init_i_13, align 4
  br label %init_cond_1
init_end_1:
  %12 = getelementptr [61 x [67 x i32]], [61 x [67 x i32]]* %var_10, i32 0, i32 17, i32 1
  %13 = load i32, i32* %12, align 4
  store i32 6, i32* %12, align 4
  %14 = getelementptr [61 x [67 x i32]], [61 x [67 x i32]]* %var_10, i32 0, i32 17, i32 3
  %15 = load i32, i32* %14, align 4
  store i32 7, i32* %14, align 4
  %16 = getelementptr [61 x [67 x i32]], [61 x [67 x i32]]* %var_10, i32 0, i32 17, i32 4
  %17 = load i32, i32* %16, align 4
  store i32 4, i32* %16, align 4
  %18 = getelementptr [61 x [67 x i32]], [61 x [67 x i32]]* %var_10, i32 0, i32 17, i32 7
  %19 = load i32, i32* %18, align 4
  store i32 9, i32* %18, align 4
  %20 = getelementptr [61 x [67 x i32]], [61 x [67 x i32]]* %var_10, i32 0, i32 17, i32 11
  %21 = load i32, i32* %20, align 4
  store i32 11, i32* %20, align 4
  %22 = getelementptr [53 x [59 x i32]], [53 x [59 x i32]]* %var_12, i32 0, i32 6, i32 1
  %23 = load i32, i32* %22, align 4
  store i32 1, i32* %22, align 4
  %24 = getelementptr [53 x [59 x i32]], [53 x [59 x i32]]* %var_12, i32 0, i32 6, i32 2
  %25 = load i32, i32* %24, align 4
  store i32 2, i32* %24, align 4
  %26 = getelementptr [53 x [59 x i32]], [53 x [59 x i32]]* %var_12, i32 0, i32 6, i32 3
  %27 = load i32, i32* %26, align 4
  store i32 3, i32* %26, align 4
  %28 = getelementptr [53 x [59 x i32]], [53 x [59 x i32]]* %var_12, i32 0, i32 6, i32 9
  %29 = load i32, i32* %28, align 4
  store i32 9, i32* %28, align 4
  %var_14 = alloca i32, align 4
  %30 = load i32, i32* %var_14, align 4
  %31 = getelementptr [61 x [67 x i32]], [61 x [67 x i32]]* %var_10, i32 0, i32 17, i32 1
  %32 = load i32, i32* %31, align 4
  %33 = getelementptr [53 x [59 x i32]], [53 x [59 x i32]]* %var_12, i32 0, i32 0
  %34 = getelementptr [61 x [67 x i32]], [61 x [67 x i32]]* %var_10, i32 0, i32 17, i32 3
  %35 = load i32, i32* %34, align 4
  %36 = getelementptr [61 x [67 x i32]], [61 x [67 x i32]]* %var_10, i32 0, i32 17
  %37 = getelementptr [67 x i32], [67 x i32]* %36, i32 0, i32 0
  %38 = getelementptr [53 x [59 x i32]], [53 x [59 x i32]]* %var_12, i32 0, i32 6, i32 3
  %39 = load i32, i32* %38, align 4
  %40 = getelementptr [53 x [59 x i32]], [53 x [59 x i32]]* %var_12, i32 0, i32 6, i32 0
  %41 = load i32, i32* %40, align 4
  %42 = getelementptr [53 x [59 x i32]], [53 x [59 x i32]]* %var_12, i32 0, i32 6
  %43 = getelementptr [59 x i32], [59 x i32]* %42, i32 0, i32 0
  %44 = getelementptr [53 x [59 x i32]], [53 x [59 x i32]]* %var_12, i32 0, i32 34, i32 4
  %45 = load i32, i32* %44, align 4
  %46 = getelementptr [53 x [59 x i32]], [53 x [59 x i32]]* %var_12, i32 0, i32 51, i32 18
  %47 = load i32, i32* %46, align 4
  %48 = call i32 @func(i32 %32, [59 x i32]* %33, i32 %35, i32* %37, i32 %39, i32 %41, i32* %43, i32 %45, i32 %47)
  %49 = mul i32 %48, 3
  store i32 %49, i32* %var_14, align 4
  br label %w_c2
w_c2:
  %50 = load i32, i32* %var_14, align 4
  %51 = icmp sge i32 %50, 0
  br i1 %51, label %w_b2, label %w_n2
w_b2:
  %52 = load i32, i32* %var_14, align 4
  %53 = getelementptr [53 x [59 x i32]], [53 x [59 x i32]]* %var_12, i32 0, i32 6, i32 %52
  %54 = load i32, i32* %53, align 4
  call void @putint(i32 %54)
  call void @putch(i32 32)
  %55 = load i32, i32* %var_14, align 4
  %56 = load i32, i32* %var_14, align 4
  %57 = sub i32 %56, 1
  store i32 %57, i32* %var_14, align 4
  br label %w_c2
w_n2:
  call void @putch(i32 10)
  ret i32 0
}

