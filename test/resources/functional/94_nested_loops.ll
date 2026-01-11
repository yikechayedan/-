; ModuleID = 'moudle'
source_filename = "moudle"

@arr1 = global [10 x [2 x [3 x [4 x [5 x [6 x [2 x i32]]]]]]] zeroinitializer, align 4
@arr2 = global [10 x [2 x [3 x [2 x [4 x [8 x [7 x i32]]]]]]] zeroinitializer, align 4

define void @loop1(i32 %arg0, i32 %arg1) {
entry:
  %x_0 = alloca i32, align 4
  store i32 %arg0, i32* %x_0, align 4
  %y_1 = alloca i32, align 4
  store i32 %arg1, i32* %y_1, align 4
  %a_2 = alloca i32, align 4
  %b_3 = alloca i32, align 4
  %c_4 = alloca i32, align 4
  %d_5 = alloca i32, align 4
  %e_6 = alloca i32, align 4
  %f_7 = alloca i32, align 4
  %g_8 = alloca i32, align 4
  store i32 0, i32* %a_2, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %a_2, align 4
  %1 = load i32, i32* %x_0, align 4
  %2 = icmp slt i32 %0, %1
  br i1 %2, label %and_next_1, label %w_n0
and_next_1:
  %3 = load i32, i32* %a_2, align 4
  %4 = load i32, i32* %y_1, align 4
  %5 = icmp slt i32 %3, %4
  br i1 %5, label %w_b0, label %w_n0
w_b0:
  store i32 0, i32* %b_3, align 4
  br label %w_c2
w_c2:
  %6 = load i32, i32* %b_3, align 4
  %7 = icmp slt i32 %6, 2
  br i1 %7, label %w_b2, label %w_n2
w_b2:
  store i32 0, i32* %c_4, align 4
  br label %w_c3
w_c3:
  %8 = load i32, i32* %c_4, align 4
  %9 = icmp slt i32 %8, 3
  br i1 %9, label %w_b3, label %w_n3
w_b3:
  store i32 0, i32* %d_5, align 4
  br label %w_c4
w_c4:
  %10 = load i32, i32* %d_5, align 4
  %11 = icmp slt i32 %10, 4
  br i1 %11, label %w_b4, label %w_n4
w_b4:
  store i32 0, i32* %e_6, align 4
  br label %w_c5
w_c5:
  %12 = load i32, i32* %e_6, align 4
  %13 = icmp slt i32 %12, 5
  br i1 %13, label %w_b5, label %w_n5
w_b5:
  store i32 0, i32* %f_7, align 4
  br label %w_c6
w_c6:
  %14 = load i32, i32* %f_7, align 4
  %15 = icmp slt i32 %14, 6
  br i1 %15, label %w_b6, label %w_n6
w_b6:
  store i32 0, i32* %g_8, align 4
  br label %w_c7
w_c7:
  %16 = load i32, i32* %g_8, align 4
  %17 = icmp slt i32 %16, 2
  br i1 %17, label %w_b7, label %w_n7
w_b7:
  %18 = load i32, i32* %a_2, align 4
  %19 = load i32, i32* %b_3, align 4
  %20 = load i32, i32* %c_4, align 4
  %21 = load i32, i32* %d_5, align 4
  %22 = load i32, i32* %e_6, align 4
  %23 = load i32, i32* %f_7, align 4
  %24 = load i32, i32* %g_8, align 4
  %25 = getelementptr [10 x [2 x [3 x [4 x [5 x [6 x [2 x i32]]]]]]], [10 x [2 x [3 x [4 x [5 x [6 x [2 x i32]]]]]]]* @arr1, i32 0, i32 %18, i32 %19, i32 %20, i32 %21, i32 %22, i32 %23, i32 %24
  %26 = load i32, i32* %a_2, align 4
  %27 = load i32, i32* %b_3, align 4
  %28 = add i32 %26, %27
  %29 = load i32, i32* %c_4, align 4
  %30 = add i32 %28, %29
  %31 = load i32, i32* %d_5, align 4
  %32 = add i32 %30, %31
  %33 = load i32, i32* %e_6, align 4
  %34 = add i32 %32, %33
  %35 = load i32, i32* %f_7, align 4
  %36 = add i32 %34, %35
  %37 = load i32, i32* %g_8, align 4
  %38 = add i32 %36, %37
  %39 = load i32, i32* %x_0, align 4
  %40 = add i32 %38, %39
  %41 = load i32, i32* %y_1, align 4
  %42 = add i32 %40, %41
  store i32 %42, i32* %25, align 4
  %43 = load i32, i32* %g_8, align 4
  %44 = add i32 %43, 1
  store i32 %44, i32* %g_8, align 4
  br label %w_c7
w_n7:
  %45 = load i32, i32* %f_7, align 4
  %46 = add i32 %45, 1
  store i32 %46, i32* %f_7, align 4
  br label %w_c6
w_n6:
  %47 = load i32, i32* %e_6, align 4
  %48 = add i32 %47, 1
  store i32 %48, i32* %e_6, align 4
  br label %w_c5
w_n5:
  %49 = load i32, i32* %d_5, align 4
  %50 = add i32 %49, 1
  store i32 %50, i32* %d_5, align 4
  br label %w_c4
w_n4:
  %51 = load i32, i32* %c_4, align 4
  %52 = add i32 %51, 1
  store i32 %52, i32* %c_4, align 4
  br label %w_c3
w_n3:
  %53 = load i32, i32* %b_3, align 4
  %54 = add i32 %53, 1
  store i32 %54, i32* %b_3, align 4
  br label %w_c2
w_n2:
  %55 = load i32, i32* %a_2, align 4
  %56 = add i32 %55, 1
  store i32 %56, i32* %a_2, align 4
  br label %w_c0
w_n0:
  ret void
}

define void @loop2() {
entry:
  %a_9 = alloca i32, align 4
  %b_10 = alloca i32, align 4
  %c_11 = alloca i32, align 4
  %d_12 = alloca i32, align 4
  %e_13 = alloca i32, align 4
  %f_14 = alloca i32, align 4
  %g_15 = alloca i32, align 4
  store i32 0, i32* %a_9, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %a_9, align 4
  %1 = icmp slt i32 %0, 10
  br i1 %1, label %w_b0, label %w_n0
w_b0:
  store i32 0, i32* %b_10, align 4
  br label %w_c1
w_c1:
  %2 = load i32, i32* %b_10, align 4
  %3 = icmp slt i32 %2, 2
  br i1 %3, label %w_b1, label %w_n1
w_b1:
  store i32 0, i32* %c_11, align 4
  br label %w_c2
w_c2:
  %4 = load i32, i32* %c_11, align 4
  %5 = icmp slt i32 %4, 3
  br i1 %5, label %w_b2, label %w_n2
w_b2:
  store i32 0, i32* %d_12, align 4
  br label %w_c3
w_c3:
  %6 = load i32, i32* %d_12, align 4
  %7 = icmp slt i32 %6, 2
  br i1 %7, label %w_b3, label %w_n3
w_b3:
  store i32 0, i32* %e_13, align 4
  br label %w_c4
w_c4:
  %8 = load i32, i32* %e_13, align 4
  %9 = icmp slt i32 %8, 4
  br i1 %9, label %w_b4, label %w_n4
w_b4:
  store i32 0, i32* %f_14, align 4
  br label %w_c5
w_c5:
  %10 = load i32, i32* %f_14, align 4
  %11 = icmp slt i32 %10, 8
  br i1 %11, label %w_b5, label %w_n5
w_b5:
  store i32 0, i32* %g_15, align 4
  br label %w_c6
w_c6:
  %12 = load i32, i32* %g_15, align 4
  %13 = icmp slt i32 %12, 7
  br i1 %13, label %w_b6, label %w_n6
w_b6:
  %14 = load i32, i32* %a_9, align 4
  %15 = load i32, i32* %b_10, align 4
  %16 = load i32, i32* %c_11, align 4
  %17 = load i32, i32* %d_12, align 4
  %18 = load i32, i32* %e_13, align 4
  %19 = load i32, i32* %f_14, align 4
  %20 = load i32, i32* %g_15, align 4
  %21 = getelementptr [10 x [2 x [3 x [2 x [4 x [8 x [7 x i32]]]]]]], [10 x [2 x [3 x [2 x [4 x [8 x [7 x i32]]]]]]]* @arr2, i32 0, i32 %14, i32 %15, i32 %16, i32 %17, i32 %18, i32 %19, i32 %20
  %22 = load i32, i32* %a_9, align 4
  %23 = load i32, i32* %b_10, align 4
  %24 = add i32 %22, %23
  %25 = load i32, i32* %d_12, align 4
  %26 = add i32 %24, %25
  %27 = load i32, i32* %g_15, align 4
  %28 = add i32 %26, %27
  store i32 %28, i32* %21, align 4
  %29 = load i32, i32* %g_15, align 4
  %30 = add i32 %29, 1
  store i32 %30, i32* %g_15, align 4
  br label %w_c6
w_n6:
  %31 = load i32, i32* %f_14, align 4
  %32 = add i32 %31, 1
  store i32 %32, i32* %f_14, align 4
  br label %w_c5
w_n5:
  %33 = load i32, i32* %e_13, align 4
  %34 = add i32 %33, 1
  store i32 %34, i32* %e_13, align 4
  br label %w_c4
w_n4:
  %35 = load i32, i32* %d_12, align 4
  %36 = add i32 %35, 1
  store i32 %36, i32* %d_12, align 4
  br label %w_c3
w_n3:
  %37 = load i32, i32* %c_11, align 4
  %38 = add i32 %37, 1
  store i32 %38, i32* %c_11, align 4
  br label %w_c2
w_n2:
  %39 = load i32, i32* %b_10, align 4
  %40 = add i32 %39, 1
  store i32 %40, i32* %b_10, align 4
  br label %w_c1
w_n1:
  %41 = load i32, i32* %a_9, align 4
  %42 = add i32 %41, 1
  store i32 %42, i32* %a_9, align 4
  br label %w_c0
w_n0:
  ret void
}

define i32 @loop3(i32 %arg0, i32 %arg1, i32 %arg2, i32 %arg3, i32 %arg4, i32 %arg5, i32 %arg6) {
entry:
  %h_16 = alloca i32, align 4
  store i32 %arg0, i32* %h_16, align 4
  %i_17 = alloca i32, align 4
  store i32 %arg1, i32* %i_17, align 4
  %j_18 = alloca i32, align 4
  store i32 %arg2, i32* %j_18, align 4
  %k_19 = alloca i32, align 4
  store i32 %arg3, i32* %k_19, align 4
  %l_20 = alloca i32, align 4
  store i32 %arg4, i32* %l_20, align 4
  %m_21 = alloca i32, align 4
  store i32 %arg5, i32* %m_21, align 4
  %n_22 = alloca i32, align 4
  store i32 %arg6, i32* %n_22, align 4
  %a_23 = alloca i32, align 4
  %b_24 = alloca i32, align 4
  %c_25 = alloca i32, align 4
  %d_26 = alloca i32, align 4
  %e_27 = alloca i32, align 4
  %f_28 = alloca i32, align 4
  %g_29 = alloca i32, align 4
  %ans_30 = alloca i32, align 4
  store i32 0, i32* %ans_30, align 4
  store i32 0, i32* %a_23, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %a_23, align 4
  %1 = icmp slt i32 %0, 10
  br i1 %1, label %w_b0, label %w_n0
w_b0:
  store i32 0, i32* %b_24, align 4
  br label %w_c1
w_c1:
  %2 = load i32, i32* %b_24, align 4
  %3 = icmp slt i32 %2, 100
  br i1 %3, label %w_b1, label %w_n1
w_b1:
  store i32 0, i32* %c_25, align 4
  br label %w_c2
w_c2:
  %4 = load i32, i32* %c_25, align 4
  %5 = icmp slt i32 %4, 1000
  br i1 %5, label %w_b2, label %w_n2
w_b2:
  store i32 0, i32* %d_26, align 4
  br label %w_c3
w_c3:
  %6 = load i32, i32* %d_26, align 4
  %7 = icmp slt i32 %6, 10000
  br i1 %7, label %w_b3, label %w_n3
w_b3:
  store i32 0, i32* %e_27, align 4
  br label %w_c4
w_c4:
  %8 = load i32, i32* %e_27, align 4
  %9 = icmp slt i32 %8, 100000
  br i1 %9, label %w_b4, label %w_n4
w_b4:
  store i32 0, i32* %f_28, align 4
  br label %w_c5
w_c5:
  %10 = load i32, i32* %f_28, align 4
  %11 = icmp slt i32 %10, 1000000
  br i1 %11, label %w_b5, label %w_n5
w_b5:
  store i32 0, i32* %g_29, align 4
  br label %w_c6
w_c6:
  %12 = load i32, i32* %g_29, align 4
  %13 = icmp slt i32 %12, 10000000
  br i1 %13, label %w_b6, label %w_n6
w_b6:
  %14 = load i32, i32* %ans_30, align 4
  %15 = srem i32 %14, 817
  %16 = load i32, i32* %a_23, align 4
  %17 = load i32, i32* %b_24, align 4
  %18 = load i32, i32* %c_25, align 4
  %19 = load i32, i32* %d_26, align 4
  %20 = load i32, i32* %e_27, align 4
  %21 = load i32, i32* %f_28, align 4
  %22 = load i32, i32* %g_29, align 4
  %23 = getelementptr [10 x [2 x [3 x [4 x [5 x [6 x [2 x i32]]]]]]], [10 x [2 x [3 x [4 x [5 x [6 x [2 x i32]]]]]]]* @arr1, i32 0, i32 %16, i32 %17, i32 %18, i32 %19, i32 %20, i32 %21, i32 %22
  %24 = load i32, i32* %23, align 4
  %25 = add i32 %15, %24
  %26 = load i32, i32* %a_23, align 4
  %27 = load i32, i32* %b_24, align 4
  %28 = load i32, i32* %c_25, align 4
  %29 = load i32, i32* %d_26, align 4
  %30 = load i32, i32* %e_27, align 4
  %31 = load i32, i32* %f_28, align 4
  %32 = load i32, i32* %g_29, align 4
  %33 = getelementptr [10 x [2 x [3 x [2 x [4 x [8 x [7 x i32]]]]]]], [10 x [2 x [3 x [2 x [4 x [8 x [7 x i32]]]]]]]* @arr2, i32 0, i32 %26, i32 %27, i32 %28, i32 %29, i32 %30, i32 %31, i32 %32
  %34 = load i32, i32* %33, align 4
  %35 = add i32 %25, %34
  store i32 %35, i32* %ans_30, align 4
  %36 = load i32, i32* %g_29, align 4
  %37 = add i32 %36, 1
  store i32 %37, i32* %g_29, align 4
  %38 = load i32, i32* %g_29, align 4
  %39 = load i32, i32* %n_22, align 4
  %40 = icmp sge i32 %38, %39
  br i1 %40, label %if_t7, label %if_n7
if_t7:
  br label %w_n6
if_n7:
  br label %w_c6
w_n6:
  %41 = load i32, i32* %f_28, align 4
  %42 = add i32 %41, 1
  store i32 %42, i32* %f_28, align 4
  %43 = load i32, i32* %f_28, align 4
  %44 = load i32, i32* %m_21, align 4
  %45 = icmp sge i32 %43, %44
  br i1 %45, label %if_t8, label %if_n8
if_t8:
  br label %w_n5
if_n8:
  br label %w_c5
w_n5:
  %46 = load i32, i32* %e_27, align 4
  %47 = add i32 %46, 1
  store i32 %47, i32* %e_27, align 4
  %48 = load i32, i32* %e_27, align 4
  %49 = load i32, i32* %l_20, align 4
  %50 = icmp sge i32 %48, %49
  br i1 %50, label %if_t9, label %if_n9
if_t9:
  br label %w_n4
if_n9:
  br label %w_c4
w_n4:
  %51 = load i32, i32* %d_26, align 4
  %52 = add i32 %51, 1
  store i32 %52, i32* %d_26, align 4
  %53 = load i32, i32* %d_26, align 4
  %54 = load i32, i32* %k_19, align 4
  %55 = icmp sge i32 %53, %54
  br i1 %55, label %if_t10, label %if_n10
if_t10:
  br label %w_n3
if_n10:
  br label %w_c3
w_n3:
  %56 = load i32, i32* %c_25, align 4
  %57 = add i32 %56, 1
  store i32 %57, i32* %c_25, align 4
  %58 = load i32, i32* %c_25, align 4
  %59 = load i32, i32* %j_18, align 4
  %60 = icmp sge i32 %58, %59
  br i1 %60, label %if_t11, label %if_n11
if_t11:
  br label %w_n2
if_n11:
  br label %w_c2
w_n2:
  %61 = load i32, i32* %b_24, align 4
  %62 = add i32 %61, 1
  store i32 %62, i32* %b_24, align 4
  %63 = load i32, i32* %b_24, align 4
  %64 = load i32, i32* %i_17, align 4
  %65 = icmp sge i32 %63, %64
  br i1 %65, label %if_t12, label %if_n12
if_t12:
  br label %w_n1
if_n12:
  br label %w_c1
w_n1:
  %66 = load i32, i32* %a_23, align 4
  %67 = add i32 %66, 1
  store i32 %67, i32* %a_23, align 4
  %68 = load i32, i32* %a_23, align 4
  %69 = load i32, i32* %h_16, align 4
  %70 = icmp sge i32 %68, %69
  br i1 %70, label %if_t13, label %if_n13
if_t13:
  br label %w_n0
if_n13:
  br label %w_c0
w_n0:
  %71 = load i32, i32* %ans_30, align 4
  ret i32 %71
}

define i32 @main() {
entry:
  %x_31 = alloca i32, align 4
  %0 = call i32 @getint()
  store i32 %0, i32* %x_31, align 4
  %y_32 = alloca i32, align 4
  %1 = call i32 @getint()
  store i32 %1, i32* %y_32, align 4
  %h_33 = alloca i32, align 4
  %2 = call i32 @getint()
  store i32 %2, i32* %h_33, align 4
  %i_34 = alloca i32, align 4
  %3 = call i32 @getint()
  store i32 %3, i32* %i_34, align 4
  %j_35 = alloca i32, align 4
  %4 = call i32 @getint()
  store i32 %4, i32* %j_35, align 4
  %k_36 = alloca i32, align 4
  %5 = call i32 @getint()
  store i32 %5, i32* %k_36, align 4
  %l_37 = alloca i32, align 4
  %6 = call i32 @getint()
  store i32 %6, i32* %l_37, align 4
  %m_38 = alloca i32, align 4
  %7 = call i32 @getint()
  store i32 %7, i32* %m_38, align 4
  %n_39 = alloca i32, align 4
  %8 = call i32 @getint()
  store i32 %8, i32* %n_39, align 4
  %9 = load i32, i32* %x_31, align 4
  %10 = load i32, i32* %y_32, align 4
  call void @loop1(i32 %9, i32 %10)
  call void @loop2()
  %11 = load i32, i32* %h_33, align 4
  %12 = load i32, i32* %i_34, align 4
  %13 = load i32, i32* %j_35, align 4
  %14 = load i32, i32* %k_36, align 4
  %15 = load i32, i32* %l_37, align 4
  %16 = load i32, i32* %m_38, align 4
  %17 = load i32, i32* %n_39, align 4
  %18 = call i32 @loop3(i32 %11, i32 %12, i32 %13, i32 %14, i32 %15, i32 %16, i32 %17)
  ret i32 %18
}

declare i32 @getint()

