; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @foo() {
entry:
  %arr_0 = alloca [16 x i32], align 4
  %0 = getelementptr [16 x i32], [16 x i32]* %arr_0, i32 0, i32 0
  store i32 0, i32* %0, align 4
  %1 = getelementptr [16 x i32], [16 x i32]* %arr_0, i32 0, i32 1
  store i32 1, i32* %1, align 4
  %2 = getelementptr [16 x i32], [16 x i32]* %arr_0, i32 0, i32 2
  store i32 2, i32* %2, align 4
  %3 = getelementptr [16 x i32], [16 x i32]* %arr_0, i32 0, i32 3
  store i32 3, i32* %3, align 4
  %4 = getelementptr [16 x i32], [16 x i32]* %arr_0, i32 0, i32 4
  store i32 0, i32* %4, align 4
  %5 = getelementptr [16 x i32], [16 x i32]* %arr_0, i32 0, i32 5
  store i32 1, i32* %5, align 4
  %6 = getelementptr [16 x i32], [16 x i32]* %arr_0, i32 0, i32 6
  store i32 2, i32* %6, align 4
  %7 = getelementptr [16 x i32], [16 x i32]* %arr_0, i32 0, i32 7
  store i32 3, i32* %7, align 4
  %8 = getelementptr [16 x i32], [16 x i32]* %arr_0, i32 0, i32 8
  store i32 0, i32* %8, align 4
  %9 = getelementptr [16 x i32], [16 x i32]* %arr_0, i32 0, i32 9
  store i32 1, i32* %9, align 4
  %10 = getelementptr [16 x i32], [16 x i32]* %arr_0, i32 0, i32 10
  store i32 2, i32* %10, align 4
  %11 = getelementptr [16 x i32], [16 x i32]* %arr_0, i32 0, i32 11
  store i32 3, i32* %11, align 4
  %12 = getelementptr [16 x i32], [16 x i32]* %arr_0, i32 0, i32 12
  store i32 0, i32* %12, align 4
  %13 = getelementptr [16 x i32], [16 x i32]* %arr_0, i32 0, i32 13
  store i32 1, i32* %13, align 4
  %14 = getelementptr [16 x i32], [16 x i32]* %arr_0, i32 0, i32 14
  store i32 2, i32* %14, align 4
  %15 = getelementptr [16 x i32], [16 x i32]* %arr_0, i32 0, i32 15
  store i32 3, i32* %15, align 4
  %a_1 = alloca i32, align 4
  store i32 3, i32* %a_1, align 4
  %b_2 = alloca i32, align 4
  store i32 7, i32* %b_2, align 4
  %c_3 = alloca i32, align 4
  store i32 5, i32* %c_3, align 4
  %d_4 = alloca i32, align 4
  store i32 6, i32* %d_4, align 4
  %e_5 = alloca i32, align 4
  store i32 1, i32* %e_5, align 4
  %f_6 = alloca i32, align 4
  store i32 0, i32* %f_6, align 4
  %g_7 = alloca i32, align 4
  store i32 3, i32* %g_7, align 4
  %h_8 = alloca i32, align 4
  store i32 5, i32* %h_8, align 4
  %i_9 = alloca i32, align 4
  store i32 4, i32* %i_9, align 4
  %j_10 = alloca i32, align 4
  store i32 2, i32* %j_10, align 4
  %k_11 = alloca i32, align 4
  store i32 7, i32* %k_11, align 4
  %l_12 = alloca i32, align 4
  store i32 9, i32* %l_12, align 4
  %m_13 = alloca i32, align 4
  store i32 8, i32* %m_13, align 4
  %n_14 = alloca i32, align 4
  store i32 1, i32* %n_14, align 4
  %o_15 = alloca i32, align 4
  store i32 4, i32* %o_15, align 4
  %p_16 = alloca i32, align 4
  store i32 6, i32* %p_16, align 4
  %sum1_17 = alloca i32, align 4
  %16 = load i32, i32* %a_1, align 4
  %17 = load i32, i32* %b_2, align 4
  %18 = add i32 %16, %17
  %19 = load i32, i32* %c_3, align 4
  %20 = add i32 %18, %19
  %21 = load i32, i32* %d_4, align 4
  %22 = add i32 %20, %21
  %23 = load i32, i32* %e_5, align 4
  %24 = add i32 %22, %23
  %25 = load i32, i32* %f_6, align 4
  %26 = add i32 %24, %25
  %27 = load i32, i32* %g_7, align 4
  %28 = add i32 %26, %27
  %29 = load i32, i32* %h_8, align 4
  %30 = add i32 %28, %29
  store i32 %30, i32* %sum1_17, align 4
  %sum2_18 = alloca i32, align 4
  %31 = load i32, i32* %i_9, align 4
  %32 = load i32, i32* %j_10, align 4
  %33 = add i32 %31, %32
  %34 = load i32, i32* %k_11, align 4
  %35 = add i32 %33, %34
  %36 = load i32, i32* %l_12, align 4
  %37 = add i32 %35, %36
  %38 = load i32, i32* %m_13, align 4
  %39 = add i32 %37, %38
  %40 = load i32, i32* %n_14, align 4
  %41 = add i32 %39, %40
  %42 = load i32, i32* %o_15, align 4
  %43 = add i32 %41, %42
  %44 = load i32, i32* %p_16, align 4
  %45 = add i32 %43, %44
  store i32 %45, i32* %sum2_18, align 4
  %46 = load i32, i32* %sum1_17, align 4
  %47 = load i32, i32* %sum2_18, align 4
  %48 = add i32 %46, %47
  %49 = load i32, i32* %a_1, align 4
  %50 = getelementptr [16 x i32], [16 x i32]* %arr_0, i32 0, i32 %49
  %51 = load i32, i32* %50, align 4
  %52 = add i32 %48, %51
  ret i32 %52
}

define i32 @main() {
entry:
  %a_19 = alloca i32, align 4
  store i32 3, i32* %a_19, align 4
  %b_20 = alloca i32, align 4
  store i32 7, i32* %b_20, align 4
  %c_21 = alloca i32, align 4
  store i32 5, i32* %c_21, align 4
  %d_22 = alloca i32, align 4
  store i32 6, i32* %d_22, align 4
  %e_23 = alloca i32, align 4
  store i32 1, i32* %e_23, align 4
  %f_24 = alloca i32, align 4
  store i32 0, i32* %f_24, align 4
  %g_25 = alloca i32, align 4
  store i32 3, i32* %g_25, align 4
  %h_26 = alloca i32, align 4
  store i32 5, i32* %h_26, align 4
  %i_27 = alloca i32, align 4
  store i32 4, i32* %i_27, align 4
  %j_28 = alloca i32, align 4
  store i32 2, i32* %j_28, align 4
  %k_29 = alloca i32, align 4
  store i32 7, i32* %k_29, align 4
  %l_30 = alloca i32, align 4
  store i32 9, i32* %l_30, align 4
  %m_31 = alloca i32, align 4
  store i32 8, i32* %m_31, align 4
  %n_32 = alloca i32, align 4
  store i32 1, i32* %n_32, align 4
  %o_33 = alloca i32, align 4
  store i32 4, i32* %o_33, align 4
  %p_34 = alloca i32, align 4
  store i32 6, i32* %p_34, align 4
  %sum1_35 = alloca i32, align 4
  %0 = load i32, i32* %a_19, align 4
  %1 = load i32, i32* %b_20, align 4
  %2 = add i32 %0, %1
  %3 = load i32, i32* %c_21, align 4
  %4 = add i32 %2, %3
  %5 = load i32, i32* %d_22, align 4
  %6 = add i32 %4, %5
  %7 = load i32, i32* %e_23, align 4
  %8 = add i32 %6, %7
  %9 = load i32, i32* %f_24, align 4
  %10 = add i32 %8, %9
  %11 = load i32, i32* %g_25, align 4
  %12 = add i32 %10, %11
  %13 = load i32, i32* %h_26, align 4
  %14 = add i32 %12, %13
  store i32 %14, i32* %sum1_35, align 4
  %sum2_36 = alloca i32, align 4
  %15 = load i32, i32* %i_27, align 4
  %16 = load i32, i32* %j_28, align 4
  %17 = add i32 %15, %16
  %18 = load i32, i32* %k_29, align 4
  %19 = add i32 %17, %18
  %20 = load i32, i32* %l_30, align 4
  %21 = add i32 %19, %20
  %22 = load i32, i32* %m_31, align 4
  %23 = add i32 %21, %22
  %24 = load i32, i32* %n_32, align 4
  %25 = add i32 %23, %24
  %26 = load i32, i32* %o_33, align 4
  %27 = add i32 %25, %26
  %28 = load i32, i32* %p_34, align 4
  %29 = add i32 %27, %28
  store i32 %29, i32* %sum2_36, align 4
  %30 = load i32, i32* %sum1_35, align 4
  %31 = call i32 @foo()
  %32 = add i32 %30, %31
  store i32 %32, i32* %sum1_35, align 4
  %q_37 = alloca i32, align 4
  store i32 4, i32* %q_37, align 4
  %r_38 = alloca i32, align 4
  store i32 7, i32* %r_38, align 4
  %s_39 = alloca i32, align 4
  store i32 2, i32* %s_39, align 4
  %t_40 = alloca i32, align 4
  store i32 5, i32* %t_40, align 4
  %u_41 = alloca i32, align 4
  store i32 8, i32* %u_41, align 4
  %v_42 = alloca i32, align 4
  store i32 0, i32* %v_42, align 4
  %w_43 = alloca i32, align 4
  store i32 6, i32* %w_43, align 4
  %x_44 = alloca i32, align 4
  store i32 3, i32* %x_44, align 4
  %33 = load i32, i32* %sum2_36, align 4
  %34 = call i32 @foo()
  %35 = add i32 %33, %34
  store i32 %35, i32* %sum2_36, align 4
  %36 = load i32, i32* %i_27, align 4
  store i32 %36, i32* %a_19, align 4
  %37 = load i32, i32* %j_28, align 4
  store i32 %37, i32* %b_20, align 4
  %38 = load i32, i32* %k_29, align 4
  store i32 %38, i32* %c_21, align 4
  %39 = load i32, i32* %l_30, align 4
  store i32 %39, i32* %d_22, align 4
  %40 = load i32, i32* %m_31, align 4
  store i32 %40, i32* %e_23, align 4
  %41 = load i32, i32* %n_32, align 4
  store i32 %41, i32* %f_24, align 4
  %42 = load i32, i32* %o_33, align 4
  store i32 %42, i32* %g_25, align 4
  %43 = load i32, i32* %p_34, align 4
  store i32 %43, i32* %h_26, align 4
  %sum3_45 = alloca i32, align 4
  %44 = load i32, i32* %q_37, align 4
  %45 = load i32, i32* %r_38, align 4
  %46 = add i32 %44, %45
  %47 = load i32, i32* %s_39, align 4
  %48 = add i32 %46, %47
  %49 = load i32, i32* %t_40, align 4
  %50 = add i32 %48, %49
  %51 = load i32, i32* %u_41, align 4
  %52 = add i32 %50, %51
  %53 = load i32, i32* %v_42, align 4
  %54 = add i32 %52, %53
  %55 = load i32, i32* %w_43, align 4
  %56 = add i32 %54, %55
  %57 = load i32, i32* %x_44, align 4
  %58 = add i32 %56, %57
  store i32 %58, i32* %sum3_45, align 4
  %sum_46 = alloca i32, align 4
  %59 = load i32, i32* %sum1_35, align 4
  %60 = load i32, i32* %sum2_36, align 4
  %61 = add i32 %59, %60
  %62 = load i32, i32* %sum3_45, align 4
  %63 = add i32 %61, %62
  store i32 %63, i32* %sum_46, align 4
  %64 = load i32, i32* %sum_46, align 4
  call void @putint(i32 %64)
  call void @putch(i32 10)
  ret i32 0
}

declare void @putint(i32)

declare void @putch(i32)

