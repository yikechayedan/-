; ModuleID = 'module'
source_filename = "module"

@arr1 = global [10 x [2 x [3 x [4 x [5 x [6 x [2 x i32]]]]]]] zeroinitializer, align 4
@arr2 = global [10 x [2 x [3 x [2 x [4 x [8 x [7 x i32]]]]]]] zeroinitializer, align 4

define void @loop1(i32 %arg0, i32 %arg1) {
entry:
  %x_0 = alloca i32, align 4
  store i32 %arg0, i32* %x_0, align 4
  %y_1 = alloca i32, align 4
  store i32 %arg1, i32* %y_1, align 4
  %var_2 = alloca i32, align 4
  %var_3 = alloca i32, align 4
  %var_4 = alloca i32, align 4
  %var_5 = alloca i32, align 4
  %var_6 = alloca i32, align 4
  %var_7 = alloca i32, align 4
  %var_8 = alloca i32, align 4
  %0 = load i32, i32* %var_2, align 4
  store i32 0, i32* %var_2, align 4
  br label %w_c0
w_c0:
  %1 = load i32, i32* %var_2, align 4
  %2 = load i32, i32* %x_0, align 4
  %3 = icmp slt i32 %1, %2
  br i1 %3, label %and_next_1, label %w_n0
and_next_1:
  %4 = load i32, i32* %var_2, align 4
  %5 = load i32, i32* %y_1, align 4
  %6 = icmp slt i32 %4, %5
  br i1 %6, label %w_b0, label %w_n0
w_b0:
  %7 = load i32, i32* %var_3, align 4
  store i32 0, i32* %var_3, align 4
  br label %w_c2
w_c2:
  %8 = load i32, i32* %var_3, align 4
  %9 = icmp slt i32 %8, 2
  br i1 %9, label %w_b2, label %w_n2
w_b2:
  %10 = load i32, i32* %var_4, align 4
  store i32 0, i32* %var_4, align 4
  br label %w_c3
w_c3:
  %11 = load i32, i32* %var_4, align 4
  %12 = icmp slt i32 %11, 3
  br i1 %12, label %w_b3, label %w_n3
w_b3:
  %13 = load i32, i32* %var_5, align 4
  store i32 0, i32* %var_5, align 4
  br label %w_c4
w_c4:
  %14 = load i32, i32* %var_5, align 4
  %15 = icmp slt i32 %14, 4
  br i1 %15, label %w_b4, label %w_n4
w_b4:
  %16 = load i32, i32* %var_6, align 4
  store i32 0, i32* %var_6, align 4
  br label %w_c5
w_c5:
  %17 = load i32, i32* %var_6, align 4
  %18 = icmp slt i32 %17, 5
  br i1 %18, label %w_b5, label %w_n5
w_b5:
  %19 = load i32, i32* %var_7, align 4
  store i32 0, i32* %var_7, align 4
  br label %w_c6
w_c6:
  %20 = load i32, i32* %var_7, align 4
  %21 = icmp slt i32 %20, 6
  br i1 %21, label %w_b6, label %w_n6
w_b6:
  %22 = load i32, i32* %var_8, align 4
  store i32 0, i32* %var_8, align 4
  br label %w_c7
w_c7:
  %23 = load i32, i32* %var_8, align 4
  %24 = icmp slt i32 %23, 2
  br i1 %24, label %w_b7, label %w_n7
w_b7:
  %25 = load i32, i32* %var_2, align 4
  %26 = load i32, i32* %var_3, align 4
  %27 = load i32, i32* %var_4, align 4
  %28 = load i32, i32* %var_5, align 4
  %29 = load i32, i32* %var_6, align 4
  %30 = load i32, i32* %var_7, align 4
  %31 = load i32, i32* %var_8, align 4
  %32 = getelementptr [10 x [2 x [3 x [4 x [5 x [6 x [2 x i32]]]]]]], [10 x [2 x [3 x [4 x [5 x [6 x [2 x i32]]]]]]]* @arr1, i32 0, i32 %25, i32 %26, i32 %27, i32 %28, i32 %29, i32 %30, i32 %31
  %33 = load i32, i32* %32, align 4
  %34 = load i32, i32* %var_2, align 4
  %35 = load i32, i32* %var_3, align 4
  %36 = add i32 %34, %35
  %37 = load i32, i32* %var_4, align 4
  %38 = add i32 %36, %37
  %39 = load i32, i32* %var_5, align 4
  %40 = add i32 %38, %39
  %41 = load i32, i32* %var_6, align 4
  %42 = add i32 %40, %41
  %43 = load i32, i32* %var_7, align 4
  %44 = add i32 %42, %43
  %45 = load i32, i32* %var_8, align 4
  %46 = add i32 %44, %45
  %47 = load i32, i32* %x_0, align 4
  %48 = add i32 %46, %47
  %49 = load i32, i32* %y_1, align 4
  %50 = add i32 %48, %49
  store i32 %50, i32* %32, align 4
  %51 = load i32, i32* %var_8, align 4
  %52 = load i32, i32* %var_8, align 4
  %53 = add i32 %52, 1
  store i32 %53, i32* %var_8, align 4
  br label %w_c7
w_n7:
  %54 = load i32, i32* %var_7, align 4
  %55 = load i32, i32* %var_7, align 4
  %56 = add i32 %55, 1
  store i32 %56, i32* %var_7, align 4
  br label %w_c6
w_n6:
  %57 = load i32, i32* %var_6, align 4
  %58 = load i32, i32* %var_6, align 4
  %59 = add i32 %58, 1
  store i32 %59, i32* %var_6, align 4
  br label %w_c5
w_n5:
  %60 = load i32, i32* %var_5, align 4
  %61 = load i32, i32* %var_5, align 4
  %62 = add i32 %61, 1
  store i32 %62, i32* %var_5, align 4
  br label %w_c4
w_n4:
  %63 = load i32, i32* %var_4, align 4
  %64 = load i32, i32* %var_4, align 4
  %65 = add i32 %64, 1
  store i32 %65, i32* %var_4, align 4
  br label %w_c3
w_n3:
  %66 = load i32, i32* %var_3, align 4
  %67 = load i32, i32* %var_3, align 4
  %68 = add i32 %67, 1
  store i32 %68, i32* %var_3, align 4
  br label %w_c2
w_n2:
  %69 = load i32, i32* %var_2, align 4
  %70 = load i32, i32* %var_2, align 4
  %71 = add i32 %70, 1
  store i32 %71, i32* %var_2, align 4
  br label %w_c0
w_n0:
  ret void
}

define void @loop2() {
entry:
  %var_9 = alloca i32, align 4
  %var_10 = alloca i32, align 4
  %var_11 = alloca i32, align 4
  %var_12 = alloca i32, align 4
  %var_13 = alloca i32, align 4
  %var_14 = alloca i32, align 4
  %var_15 = alloca i32, align 4
  %0 = load i32, i32* %var_9, align 4
  store i32 0, i32* %var_9, align 4
  br label %w_c0
w_c0:
  %1 = load i32, i32* %var_9, align 4
  %2 = icmp slt i32 %1, 10
  br i1 %2, label %w_b0, label %w_n0
w_b0:
  %3 = load i32, i32* %var_10, align 4
  store i32 0, i32* %var_10, align 4
  br label %w_c1
w_c1:
  %4 = load i32, i32* %var_10, align 4
  %5 = icmp slt i32 %4, 2
  br i1 %5, label %w_b1, label %w_n1
w_b1:
  %6 = load i32, i32* %var_11, align 4
  store i32 0, i32* %var_11, align 4
  br label %w_c2
w_c2:
  %7 = load i32, i32* %var_11, align 4
  %8 = icmp slt i32 %7, 3
  br i1 %8, label %w_b2, label %w_n2
w_b2:
  %9 = load i32, i32* %var_12, align 4
  store i32 0, i32* %var_12, align 4
  br label %w_c3
w_c3:
  %10 = load i32, i32* %var_12, align 4
  %11 = icmp slt i32 %10, 2
  br i1 %11, label %w_b3, label %w_n3
w_b3:
  %12 = load i32, i32* %var_13, align 4
  store i32 0, i32* %var_13, align 4
  br label %w_c4
w_c4:
  %13 = load i32, i32* %var_13, align 4
  %14 = icmp slt i32 %13, 4
  br i1 %14, label %w_b4, label %w_n4
w_b4:
  %15 = load i32, i32* %var_14, align 4
  store i32 0, i32* %var_14, align 4
  br label %w_c5
w_c5:
  %16 = load i32, i32* %var_14, align 4
  %17 = icmp slt i32 %16, 8
  br i1 %17, label %w_b5, label %w_n5
w_b5:
  %18 = load i32, i32* %var_15, align 4
  store i32 0, i32* %var_15, align 4
  br label %w_c6
w_c6:
  %19 = load i32, i32* %var_15, align 4
  %20 = icmp slt i32 %19, 7
  br i1 %20, label %w_b6, label %w_n6
w_b6:
  %21 = load i32, i32* %var_9, align 4
  %22 = load i32, i32* %var_10, align 4
  %23 = load i32, i32* %var_11, align 4
  %24 = load i32, i32* %var_12, align 4
  %25 = load i32, i32* %var_13, align 4
  %26 = load i32, i32* %var_14, align 4
  %27 = load i32, i32* %var_15, align 4
  %28 = getelementptr [10 x [2 x [3 x [2 x [4 x [8 x [7 x i32]]]]]]], [10 x [2 x [3 x [2 x [4 x [8 x [7 x i32]]]]]]]* @arr2, i32 0, i32 %21, i32 %22, i32 %23, i32 %24, i32 %25, i32 %26, i32 %27
  %29 = load i32, i32* %28, align 4
  %30 = load i32, i32* %var_9, align 4
  %31 = load i32, i32* %var_10, align 4
  %32 = add i32 %30, %31
  %33 = load i32, i32* %var_12, align 4
  %34 = add i32 %32, %33
  %35 = load i32, i32* %var_15, align 4
  %36 = add i32 %34, %35
  store i32 %36, i32* %28, align 4
  %37 = load i32, i32* %var_15, align 4
  %38 = load i32, i32* %var_15, align 4
  %39 = add i32 %38, 1
  store i32 %39, i32* %var_15, align 4
  br label %w_c6
w_n6:
  %40 = load i32, i32* %var_14, align 4
  %41 = load i32, i32* %var_14, align 4
  %42 = add i32 %41, 1
  store i32 %42, i32* %var_14, align 4
  br label %w_c5
w_n5:
  %43 = load i32, i32* %var_13, align 4
  %44 = load i32, i32* %var_13, align 4
  %45 = add i32 %44, 1
  store i32 %45, i32* %var_13, align 4
  br label %w_c4
w_n4:
  %46 = load i32, i32* %var_12, align 4
  %47 = load i32, i32* %var_12, align 4
  %48 = add i32 %47, 1
  store i32 %48, i32* %var_12, align 4
  br label %w_c3
w_n3:
  %49 = load i32, i32* %var_11, align 4
  %50 = load i32, i32* %var_11, align 4
  %51 = add i32 %50, 1
  store i32 %51, i32* %var_11, align 4
  br label %w_c2
w_n2:
  %52 = load i32, i32* %var_10, align 4
  %53 = load i32, i32* %var_10, align 4
  %54 = add i32 %53, 1
  store i32 %54, i32* %var_10, align 4
  br label %w_c1
w_n1:
  %55 = load i32, i32* %var_9, align 4
  %56 = load i32, i32* %var_9, align 4
  %57 = add i32 %56, 1
  store i32 %57, i32* %var_9, align 4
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
  %var_23 = alloca i32, align 4
  %var_24 = alloca i32, align 4
  %var_25 = alloca i32, align 4
  %var_26 = alloca i32, align 4
  %var_27 = alloca i32, align 4
  %var_28 = alloca i32, align 4
  %var_29 = alloca i32, align 4
  %var_30 = alloca i32, align 4
  store i32 0, i32* %var_30, align 4
  %0 = load i32, i32* %var_23, align 4
  store i32 0, i32* %var_23, align 4
  br label %w_c0
w_c0:
  %1 = load i32, i32* %var_23, align 4
  %2 = icmp slt i32 %1, 10
  br i1 %2, label %w_b0, label %w_n0
w_b0:
  %3 = load i32, i32* %var_24, align 4
  store i32 0, i32* %var_24, align 4
  br label %w_c1
w_c1:
  %4 = load i32, i32* %var_24, align 4
  %5 = icmp slt i32 %4, 100
  br i1 %5, label %w_b1, label %w_n1
w_b1:
  %6 = load i32, i32* %var_25, align 4
  store i32 0, i32* %var_25, align 4
  br label %w_c2
w_c2:
  %7 = load i32, i32* %var_25, align 4
  %8 = icmp slt i32 %7, 1000
  br i1 %8, label %w_b2, label %w_n2
w_b2:
  %9 = load i32, i32* %var_26, align 4
  store i32 0, i32* %var_26, align 4
  br label %w_c3
w_c3:
  %10 = load i32, i32* %var_26, align 4
  %11 = icmp slt i32 %10, 10000
  br i1 %11, label %w_b3, label %w_n3
w_b3:
  %12 = load i32, i32* %var_27, align 4
  store i32 0, i32* %var_27, align 4
  br label %w_c4
w_c4:
  %13 = load i32, i32* %var_27, align 4
  %14 = icmp slt i32 %13, 100000
  br i1 %14, label %w_b4, label %w_n4
w_b4:
  %15 = load i32, i32* %var_28, align 4
  store i32 0, i32* %var_28, align 4
  br label %w_c5
w_c5:
  %16 = load i32, i32* %var_28, align 4
  %17 = icmp slt i32 %16, 1000000
  br i1 %17, label %w_b5, label %w_n5
w_b5:
  %18 = load i32, i32* %var_29, align 4
  store i32 0, i32* %var_29, align 4
  br label %w_c6
w_c6:
  %19 = load i32, i32* %var_29, align 4
  %20 = icmp slt i32 %19, 10000000
  br i1 %20, label %w_b6, label %w_n6
w_b6:
  %21 = load i32, i32* %var_30, align 4
  %22 = load i32, i32* %var_30, align 4
  %23 = srem i32 %22, 817
  %24 = load i32, i32* %var_23, align 4
  %25 = load i32, i32* %var_24, align 4
  %26 = load i32, i32* %var_25, align 4
  %27 = load i32, i32* %var_26, align 4
  %28 = load i32, i32* %var_27, align 4
  %29 = load i32, i32* %var_28, align 4
  %30 = load i32, i32* %var_29, align 4
  %31 = getelementptr [10 x [2 x [3 x [4 x [5 x [6 x [2 x i32]]]]]]], [10 x [2 x [3 x [4 x [5 x [6 x [2 x i32]]]]]]]* @arr1, i32 0, i32 %24, i32 %25, i32 %26, i32 %27, i32 %28, i32 %29, i32 %30
  %32 = load i32, i32* %31, align 4
  %33 = add i32 %23, %32
  %34 = load i32, i32* %var_23, align 4
  %35 = load i32, i32* %var_24, align 4
  %36 = load i32, i32* %var_25, align 4
  %37 = load i32, i32* %var_26, align 4
  %38 = load i32, i32* %var_27, align 4
  %39 = load i32, i32* %var_28, align 4
  %40 = load i32, i32* %var_29, align 4
  %41 = getelementptr [10 x [2 x [3 x [2 x [4 x [8 x [7 x i32]]]]]]], [10 x [2 x [3 x [2 x [4 x [8 x [7 x i32]]]]]]]* @arr2, i32 0, i32 %34, i32 %35, i32 %36, i32 %37, i32 %38, i32 %39, i32 %40
  %42 = load i32, i32* %41, align 4
  %43 = add i32 %33, %42
  store i32 %43, i32* %var_30, align 4
  %44 = load i32, i32* %var_29, align 4
  %45 = load i32, i32* %var_29, align 4
  %46 = add i32 %45, 1
  store i32 %46, i32* %var_29, align 4
  %47 = load i32, i32* %var_29, align 4
  %48 = load i32, i32* %n_22, align 4
  %49 = icmp sge i32 %47, %48
  br i1 %49, label %if_t7, label %if_n7
if_t7:
  br label %w_n6
if_n7:
  br label %w_c6
w_n6:
  %50 = load i32, i32* %var_28, align 4
  %51 = load i32, i32* %var_28, align 4
  %52 = add i32 %51, 1
  store i32 %52, i32* %var_28, align 4
  %53 = load i32, i32* %var_28, align 4
  %54 = load i32, i32* %m_21, align 4
  %55 = icmp sge i32 %53, %54
  br i1 %55, label %if_t8, label %if_n8
if_t8:
  br label %w_n5
if_n8:
  br label %w_c5
w_n5:
  %56 = load i32, i32* %var_27, align 4
  %57 = load i32, i32* %var_27, align 4
  %58 = add i32 %57, 1
  store i32 %58, i32* %var_27, align 4
  %59 = load i32, i32* %var_27, align 4
  %60 = load i32, i32* %l_20, align 4
  %61 = icmp sge i32 %59, %60
  br i1 %61, label %if_t9, label %if_n9
if_t9:
  br label %w_n4
if_n9:
  br label %w_c4
w_n4:
  %62 = load i32, i32* %var_26, align 4
  %63 = load i32, i32* %var_26, align 4
  %64 = add i32 %63, 1
  store i32 %64, i32* %var_26, align 4
  %65 = load i32, i32* %var_26, align 4
  %66 = load i32, i32* %k_19, align 4
  %67 = icmp sge i32 %65, %66
  br i1 %67, label %if_t10, label %if_n10
if_t10:
  br label %w_n3
if_n10:
  br label %w_c3
w_n3:
  %68 = load i32, i32* %var_25, align 4
  %69 = load i32, i32* %var_25, align 4
  %70 = add i32 %69, 1
  store i32 %70, i32* %var_25, align 4
  %71 = load i32, i32* %var_25, align 4
  %72 = load i32, i32* %j_18, align 4
  %73 = icmp sge i32 %71, %72
  br i1 %73, label %if_t11, label %if_n11
if_t11:
  br label %w_n2
if_n11:
  br label %w_c2
w_n2:
  %74 = load i32, i32* %var_24, align 4
  %75 = load i32, i32* %var_24, align 4
  %76 = add i32 %75, 1
  store i32 %76, i32* %var_24, align 4
  %77 = load i32, i32* %var_24, align 4
  %78 = load i32, i32* %i_17, align 4
  %79 = icmp sge i32 %77, %78
  br i1 %79, label %if_t12, label %if_n12
if_t12:
  br label %w_n1
if_n12:
  br label %w_c1
w_n1:
  %80 = load i32, i32* %var_23, align 4
  %81 = load i32, i32* %var_23, align 4
  %82 = add i32 %81, 1
  store i32 %82, i32* %var_23, align 4
  %83 = load i32, i32* %var_23, align 4
  %84 = load i32, i32* %h_16, align 4
  %85 = icmp sge i32 %83, %84
  br i1 %85, label %if_t13, label %if_n13
if_t13:
  br label %w_n0
if_n13:
  br label %w_c0
w_n0:
  %86 = load i32, i32* %var_30, align 4
  ret i32 %86
}

define i32 @main() {
entry:
  %var_31 = alloca i32, align 4
  %0 = call i32 @getint()
  store i32 %0, i32* %var_31, align 4
  %var_32 = alloca i32, align 4
  %1 = call i32 @getint()
  store i32 %1, i32* %var_32, align 4
  %var_33 = alloca i32, align 4
  %2 = call i32 @getint()
  store i32 %2, i32* %var_33, align 4
  %var_34 = alloca i32, align 4
  %3 = call i32 @getint()
  store i32 %3, i32* %var_34, align 4
  %var_35 = alloca i32, align 4
  %4 = call i32 @getint()
  store i32 %4, i32* %var_35, align 4
  %var_36 = alloca i32, align 4
  %5 = call i32 @getint()
  store i32 %5, i32* %var_36, align 4
  %var_37 = alloca i32, align 4
  %6 = call i32 @getint()
  store i32 %6, i32* %var_37, align 4
  %var_38 = alloca i32, align 4
  %7 = call i32 @getint()
  store i32 %7, i32* %var_38, align 4
  %var_39 = alloca i32, align 4
  %8 = call i32 @getint()
  store i32 %8, i32* %var_39, align 4
  %9 = load i32, i32* %var_31, align 4
  %10 = load i32, i32* %var_32, align 4
  call void @loop1(i32 %9, i32 %10)
  call void @loop2()
  %11 = load i32, i32* %var_33, align 4
  %12 = load i32, i32* %var_34, align 4
  %13 = load i32, i32* %var_35, align 4
  %14 = load i32, i32* %var_36, align 4
  %15 = load i32, i32* %var_37, align 4
  %16 = load i32, i32* %var_38, align 4
  %17 = load i32, i32* %var_39, align 4
  %18 = call i32 @loop3(i32 %11, i32 %12, i32 %13, i32 %14, i32 %15, i32 %16, i32 %17)
  ret i32 %18
}

declare i32 @getint()

