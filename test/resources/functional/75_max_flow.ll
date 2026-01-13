; ModuleID = 'module'
source_filename = "module"

@INF = global i32 1879048192, align 4
@size = global [10 x i32] zeroinitializer, align 4
@to = global [10 x [10 x i32]] zeroinitializer, align 4
@cap = global [10 x [10 x i32]] zeroinitializer, align 4
@rev = global [10 x [10 x i32]] zeroinitializer, align 4
@used = global [10 x i32] zeroinitializer, align 4

define void @my_memset(i32* %arg0, i32 %arg1, i32 %arg2) {
entry:
  %arr_0 = alloca i32*, align 4
  store i32* %arg0, i32** %arr_0, align 4
  %val_1 = alloca i32, align 4
  store i32 %arg1, i32* %val_1, align 4
  %n_2 = alloca i32, align 4
  store i32 %arg2, i32* %n_2, align 4
  %var_3 = alloca i32, align 4
  store i32 0, i32* %var_3, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %var_3, align 4
  %1 = load i32, i32* %n_2, align 4
  %2 = icmp slt i32 %0, %1
  br i1 %2, label %w_b0, label %w_n0
w_b0:
  %3 = load i32*, i32** %arr_0, align 4
  %4 = load i32, i32* %var_3, align 4
  %5 = getelementptr i32, i32* %3, i32 %4
  %6 = load i32, i32* %5, align 4
  %7 = load i32, i32* %val_1, align 4
  store i32 %7, i32* %5, align 4
  %8 = load i32, i32* %var_3, align 4
  %9 = load i32, i32* %var_3, align 4
  %10 = add i32 %9, 1
  store i32 %10, i32* %var_3, align 4
  br label %w_c0
w_n0:
  ret void
}

define void @add_node(i32 %arg0, i32 %arg1, i32 %arg2) {
entry:
  %u_4 = alloca i32, align 4
  store i32 %arg0, i32* %u_4, align 4
  %v_5 = alloca i32, align 4
  store i32 %arg1, i32* %v_5, align 4
  %c_6 = alloca i32, align 4
  store i32 %arg2, i32* %c_6, align 4
  %0 = load i32, i32* %u_4, align 4
  %1 = load i32, i32* %u_4, align 4
  %2 = getelementptr [10 x i32], [10 x i32]* @size, i32 0, i32 %1
  %3 = load i32, i32* %2, align 4
  %4 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @to, i32 0, i32 %0, i32 %3
  %5 = load i32, i32* %4, align 4
  %6 = load i32, i32* %v_5, align 4
  store i32 %6, i32* %4, align 4
  %7 = load i32, i32* %u_4, align 4
  %8 = load i32, i32* %u_4, align 4
  %9 = getelementptr [10 x i32], [10 x i32]* @size, i32 0, i32 %8
  %10 = load i32, i32* %9, align 4
  %11 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @cap, i32 0, i32 %7, i32 %10
  %12 = load i32, i32* %11, align 4
  %13 = load i32, i32* %c_6, align 4
  store i32 %13, i32* %11, align 4
  %14 = load i32, i32* %u_4, align 4
  %15 = load i32, i32* %u_4, align 4
  %16 = getelementptr [10 x i32], [10 x i32]* @size, i32 0, i32 %15
  %17 = load i32, i32* %16, align 4
  %18 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @rev, i32 0, i32 %14, i32 %17
  %19 = load i32, i32* %18, align 4
  %20 = load i32, i32* %v_5, align 4
  %21 = getelementptr [10 x i32], [10 x i32]* @size, i32 0, i32 %20
  %22 = load i32, i32* %21, align 4
  store i32 %22, i32* %18, align 4
  %23 = load i32, i32* %v_5, align 4
  %24 = load i32, i32* %v_5, align 4
  %25 = getelementptr [10 x i32], [10 x i32]* @size, i32 0, i32 %24
  %26 = load i32, i32* %25, align 4
  %27 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @to, i32 0, i32 %23, i32 %26
  %28 = load i32, i32* %27, align 4
  %29 = load i32, i32* %u_4, align 4
  store i32 %29, i32* %27, align 4
  %30 = load i32, i32* %v_5, align 4
  %31 = load i32, i32* %v_5, align 4
  %32 = getelementptr [10 x i32], [10 x i32]* @size, i32 0, i32 %31
  %33 = load i32, i32* %32, align 4
  %34 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @cap, i32 0, i32 %30, i32 %33
  %35 = load i32, i32* %34, align 4
  store i32 0, i32* %34, align 4
  %36 = load i32, i32* %v_5, align 4
  %37 = load i32, i32* %v_5, align 4
  %38 = getelementptr [10 x i32], [10 x i32]* @size, i32 0, i32 %37
  %39 = load i32, i32* %38, align 4
  %40 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @rev, i32 0, i32 %36, i32 %39
  %41 = load i32, i32* %40, align 4
  %42 = load i32, i32* %u_4, align 4
  %43 = getelementptr [10 x i32], [10 x i32]* @size, i32 0, i32 %42
  %44 = load i32, i32* %43, align 4
  store i32 %44, i32* %40, align 4
  %45 = load i32, i32* %u_4, align 4
  %46 = getelementptr [10 x i32], [10 x i32]* @size, i32 0, i32 %45
  %47 = load i32, i32* %46, align 4
  %48 = load i32, i32* %u_4, align 4
  %49 = getelementptr [10 x i32], [10 x i32]* @size, i32 0, i32 %48
  %50 = load i32, i32* %49, align 4
  %51 = add i32 %50, 1
  store i32 %51, i32* %46, align 4
  %52 = load i32, i32* %v_5, align 4
  %53 = getelementptr [10 x i32], [10 x i32]* @size, i32 0, i32 %52
  %54 = load i32, i32* %53, align 4
  %55 = load i32, i32* %v_5, align 4
  %56 = getelementptr [10 x i32], [10 x i32]* @size, i32 0, i32 %55
  %57 = load i32, i32* %56, align 4
  %58 = add i32 %57, 1
  store i32 %58, i32* %53, align 4
  ret void
}

define i32 @dfs(i32 %arg0, i32 %arg1, i32 %arg2) {
entry:
  %s_7 = alloca i32, align 4
  store i32 %arg0, i32* %s_7, align 4
  %t_8 = alloca i32, align 4
  store i32 %arg1, i32* %t_8, align 4
  %f_9 = alloca i32, align 4
  store i32 %arg2, i32* %f_9, align 4
  %0 = load i32, i32* %s_7, align 4
  %1 = load i32, i32* %t_8, align 4
  %2 = icmp eq i32 %0, %1
  br i1 %2, label %if_t0, label %if_n0
if_t0:
  %3 = load i32, i32* %f_9, align 4
  ret i32 %3
if_n0:
  %4 = load i32, i32* %s_7, align 4
  %5 = getelementptr [10 x i32], [10 x i32]* @used, i32 0, i32 %4
  %6 = load i32, i32* %5, align 4
  store i32 1, i32* %5, align 4
  %var_10 = alloca i32, align 4
  store i32 0, i32* %var_10, align 4
  br label %w_c1
w_c1:
  %7 = load i32, i32* %var_10, align 4
  %8 = load i32, i32* %s_7, align 4
  %9 = getelementptr [10 x i32], [10 x i32]* @size, i32 0, i32 %8
  %10 = load i32, i32* %9, align 4
  %11 = icmp slt i32 %7, %10
  br i1 %11, label %w_b1, label %w_n1
w_b1:
  %12 = load i32, i32* %s_7, align 4
  %13 = load i32, i32* %var_10, align 4
  %14 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @to, i32 0, i32 %12, i32 %13
  %15 = load i32, i32* %14, align 4
  %16 = getelementptr [10 x i32], [10 x i32]* @used, i32 0, i32 %15
  %17 = load i32, i32* %16, align 4
  %18 = icmp ne i32 %17, 0
  br i1 %18, label %if_t2, label %if_n2
if_t2:
  %19 = load i32, i32* %var_10, align 4
  %20 = load i32, i32* %var_10, align 4
  %21 = add i32 %20, 1
  store i32 %21, i32* %var_10, align 4
  br label %w_c1
if_n2:
  %22 = load i32, i32* %s_7, align 4
  %23 = load i32, i32* %var_10, align 4
  %24 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @cap, i32 0, i32 %22, i32 %23
  %25 = load i32, i32* %24, align 4
  %26 = icmp sle i32 %25, 0
  br i1 %26, label %if_t3, label %if_n3
if_t3:
  %27 = load i32, i32* %var_10, align 4
  %28 = load i32, i32* %var_10, align 4
  %29 = add i32 %28, 1
  store i32 %29, i32* %var_10, align 4
  br label %w_c1
if_n3:
  %var_11 = alloca i32, align 4
  %30 = load i32, i32* %f_9, align 4
  %31 = load i32, i32* %s_7, align 4
  %32 = load i32, i32* %var_10, align 4
  %33 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @cap, i32 0, i32 %31, i32 %32
  %34 = load i32, i32* %33, align 4
  %35 = icmp slt i32 %30, %34
  br i1 %35, label %if_t4, label %if_f4
if_t4:
  %36 = load i32, i32* %var_11, align 4
  %37 = load i32, i32* %f_9, align 4
  store i32 %37, i32* %var_11, align 4
  br label %if_n4
if_f4:
  %38 = load i32, i32* %var_11, align 4
  %39 = load i32, i32* %s_7, align 4
  %40 = load i32, i32* %var_10, align 4
  %41 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @cap, i32 0, i32 %39, i32 %40
  %42 = load i32, i32* %41, align 4
  store i32 %42, i32* %var_11, align 4
  br label %if_n4
if_n4:
  %var_12 = alloca i32, align 4
  %43 = load i32, i32* %s_7, align 4
  %44 = load i32, i32* %var_10, align 4
  %45 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @to, i32 0, i32 %43, i32 %44
  %46 = load i32, i32* %45, align 4
  %47 = load i32, i32* %t_8, align 4
  %48 = load i32, i32* %var_11, align 4
  %49 = call i32 @dfs(i32 %46, i32 %47, i32 %48)
  store i32 %49, i32* %var_12, align 4
  %50 = load i32, i32* %var_12, align 4
  %51 = icmp sgt i32 %50, 0
  br i1 %51, label %if_t5, label %if_n5
if_t5:
  %52 = load i32, i32* %s_7, align 4
  %53 = load i32, i32* %var_10, align 4
  %54 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @cap, i32 0, i32 %52, i32 %53
  %55 = load i32, i32* %54, align 4
  %56 = load i32, i32* %s_7, align 4
  %57 = load i32, i32* %var_10, align 4
  %58 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @cap, i32 0, i32 %56, i32 %57
  %59 = load i32, i32* %58, align 4
  %60 = load i32, i32* %var_12, align 4
  %61 = sub i32 %59, %60
  store i32 %61, i32* %54, align 4
  %62 = load i32, i32* %s_7, align 4
  %63 = load i32, i32* %var_10, align 4
  %64 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @to, i32 0, i32 %62, i32 %63
  %65 = load i32, i32* %64, align 4
  %66 = load i32, i32* %s_7, align 4
  %67 = load i32, i32* %var_10, align 4
  %68 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @rev, i32 0, i32 %66, i32 %67
  %69 = load i32, i32* %68, align 4
  %70 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @cap, i32 0, i32 %65, i32 %69
  %71 = load i32, i32* %70, align 4
  %72 = load i32, i32* %s_7, align 4
  %73 = load i32, i32* %var_10, align 4
  %74 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @to, i32 0, i32 %72, i32 %73
  %75 = load i32, i32* %74, align 4
  %76 = load i32, i32* %s_7, align 4
  %77 = load i32, i32* %var_10, align 4
  %78 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @rev, i32 0, i32 %76, i32 %77
  %79 = load i32, i32* %78, align 4
  %80 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @cap, i32 0, i32 %75, i32 %79
  %81 = load i32, i32* %80, align 4
  %82 = load i32, i32* %var_12, align 4
  %83 = add i32 %81, %82
  store i32 %83, i32* %70, align 4
  %84 = load i32, i32* %var_12, align 4
  ret i32 %84
if_n5:
  %85 = load i32, i32* %var_10, align 4
  %86 = load i32, i32* %var_10, align 4
  %87 = add i32 %86, 1
  store i32 %87, i32* %var_10, align 4
  br label %w_c1
w_n1:
  ret i32 0
}

define i32 @max_flow(i32 %arg0, i32 %arg1) {
entry:
  %s_13 = alloca i32, align 4
  store i32 %arg0, i32* %s_13, align 4
  %t_14 = alloca i32, align 4
  store i32 %arg1, i32* %t_14, align 4
  %var_15 = alloca i32, align 4
  store i32 0, i32* %var_15, align 4
  br label %w_c0
w_c0:
  %0 = icmp ne i32 1, 0
  br i1 %0, label %w_b0, label %w_n0
w_b0:
  %1 = getelementptr [10 x i32], [10 x i32]* @used, i32 0, i32 0
  call void @my_memset(i32* %1, i32 0, i32 10)
  %var_16 = alloca i32, align 4
  %2 = load i32, i32* %s_13, align 4
  %3 = load i32, i32* %t_14, align 4
  %4 = load i32, i32* @INF, align 4
  %5 = call i32 @dfs(i32 %2, i32 %3, i32 %4)
  store i32 %5, i32* %var_16, align 4
  %6 = load i32, i32* %var_16, align 4
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %if_t1, label %if_n1
if_t1:
  %8 = load i32, i32* %var_15, align 4
  ret i32 %8
if_n1:
  %9 = load i32, i32* %var_15, align 4
  %10 = load i32, i32* %var_15, align 4
  %11 = load i32, i32* %var_16, align 4
  %12 = add i32 %10, %11
  store i32 %12, i32* %var_15, align 4
  br label %w_c0
w_n0:
  ret i32 0
}

define i32 @main() {
entry:
  %var_17 = alloca i32, align 4
  %var_18 = alloca i32, align 4
  %0 = load i32, i32* %var_17, align 4
  %1 = call i32 @getint()
  store i32 %1, i32* %var_17, align 4
  %2 = load i32, i32* %var_18, align 4
  %3 = call i32 @getint()
  store i32 %3, i32* %var_18, align 4
  %4 = getelementptr [10 x i32], [10 x i32]* @size, i32 0, i32 0
  call void @my_memset(i32* %4, i32 0, i32 10)
  br label %w_c0
w_c0:
  %5 = load i32, i32* %var_18, align 4
  %6 = icmp sgt i32 %5, 0
  br i1 %6, label %w_b0, label %w_n0
w_b0:
  %var_19 = alloca i32, align 4
  %var_20 = alloca i32, align 4
  %7 = load i32, i32* %var_19, align 4
  %8 = call i32 @getint()
  store i32 %8, i32* %var_19, align 4
  %9 = load i32, i32* %var_20, align 4
  %10 = call i32 @getint()
  store i32 %10, i32* %var_20, align 4
  %var_21 = alloca i32, align 4
  %11 = call i32 @getint()
  store i32 %11, i32* %var_21, align 4
  %12 = load i32, i32* %var_19, align 4
  %13 = load i32, i32* %var_20, align 4
  %14 = load i32, i32* %var_21, align 4
  call void @add_node(i32 %12, i32 %13, i32 %14)
  %15 = load i32, i32* %var_18, align 4
  %16 = load i32, i32* %var_18, align 4
  %17 = sub i32 %16, 1
  store i32 %17, i32* %var_18, align 4
  br label %w_c0
w_n0:
  %18 = load i32, i32* %var_17, align 4
  %19 = call i32 @max_flow(i32 1, i32 %18)
  call void @putint(i32 %19)
  call void @putch(i32 10)
  ret i32 0
}

declare i32 @getint()

declare void @putint(i32)

declare void @putch(i32)

