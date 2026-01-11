; ModuleID = 'moudle'
source_filename = "moudle"

@INF = global i32 1879048192, align 4
@size = global [10 x i32] zeroinitializer, align 4
@to = global [10 x [10 x i32]] zeroinitializer, align 4
@cap = global [10 x [10 x i32]] zeroinitializer, align 4
@rev = global [10 x [10 x i32]] zeroinitializer, align 4
@used = global [10 x i32] zeroinitializer, align 4

define void @my_memset(i32* %arg0, i32 %arg1, i32 %arg2) {
entry:
  %arr = alloca i32*, align 4
  store i32* %arg0, i32** %arr, align 4
  %val = alloca i32, align 4
  store i32 %arg1, i32* %val, align 4
  %n = alloca i32, align 4
  store i32 %arg2, i32* %n, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %i, align 4
  %1 = load i32, i32* %n, align 4
  %2 = icmp slt i32 %0, %1
  br i1 %2, label %w_b0, label %w_n0
w_b0:
  %3 = load i32, i32* %i, align 4
  %4 = getelementptr i32*, i32** %arr, i32 %3
  %5 = load i32, i32* %val, align 4
  store i32 %5, i32** %4, align 4
  %6 = load i32, i32* %i, align 4
  %7 = add i32 %6, 1
  store i32 %7, i32* %i, align 4
  br label %w_c0
w_n0:
  ret void
}

define void @add_node(i32 %arg0, i32 %arg1, i32 %arg2) {
entry:
  %u = alloca i32, align 4
  store i32 %arg0, i32* %u, align 4
  %v = alloca i32, align 4
  store i32 %arg1, i32* %v, align 4
  %c = alloca i32, align 4
  store i32 %arg2, i32* %c, align 4
  %0 = load i32, i32* %u, align 4
  %1 = load i32, i32* %u, align 4
  %2 = getelementptr [10 x i32], [10 x i32]* @size, i32 0, i32 %1
  %3 = load i32, i32* %2, align 4
  %4 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @to, i32 0, i32 %0, i32 %3
  %5 = load i32, i32* %v, align 4
  store i32 %5, i32* %4, align 4
  %6 = load i32, i32* %u, align 4
  %7 = load i32, i32* %u, align 4
  %8 = getelementptr [10 x i32], [10 x i32]* @size, i32 0, i32 %7
  %9 = load i32, i32* %8, align 4
  %10 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @cap, i32 0, i32 %6, i32 %9
  %11 = load i32, i32* %c, align 4
  store i32 %11, i32* %10, align 4
  %12 = load i32, i32* %u, align 4
  %13 = load i32, i32* %u, align 4
  %14 = getelementptr [10 x i32], [10 x i32]* @size, i32 0, i32 %13
  %15 = load i32, i32* %14, align 4
  %16 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @rev, i32 0, i32 %12, i32 %15
  %17 = load i32, i32* %v, align 4
  %18 = getelementptr [10 x i32], [10 x i32]* @size, i32 0, i32 %17
  %19 = load i32, i32* %18, align 4
  store i32 %19, i32* %16, align 4
  %20 = load i32, i32* %v, align 4
  %21 = load i32, i32* %v, align 4
  %22 = getelementptr [10 x i32], [10 x i32]* @size, i32 0, i32 %21
  %23 = load i32, i32* %22, align 4
  %24 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @to, i32 0, i32 %20, i32 %23
  %25 = load i32, i32* %u, align 4
  store i32 %25, i32* %24, align 4
  %26 = load i32, i32* %v, align 4
  %27 = load i32, i32* %v, align 4
  %28 = getelementptr [10 x i32], [10 x i32]* @size, i32 0, i32 %27
  %29 = load i32, i32* %28, align 4
  %30 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @cap, i32 0, i32 %26, i32 %29
  store i32 0, i32* %30, align 4
  %31 = load i32, i32* %v, align 4
  %32 = load i32, i32* %v, align 4
  %33 = getelementptr [10 x i32], [10 x i32]* @size, i32 0, i32 %32
  %34 = load i32, i32* %33, align 4
  %35 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @rev, i32 0, i32 %31, i32 %34
  %36 = load i32, i32* %u, align 4
  %37 = getelementptr [10 x i32], [10 x i32]* @size, i32 0, i32 %36
  %38 = load i32, i32* %37, align 4
  store i32 %38, i32* %35, align 4
  %39 = load i32, i32* %u, align 4
  %40 = getelementptr [10 x i32], [10 x i32]* @size, i32 0, i32 %39
  %41 = load i32, i32* %u, align 4
  %42 = getelementptr [10 x i32], [10 x i32]* @size, i32 0, i32 %41
  %43 = load i32, i32* %42, align 4
  %44 = add i32 %43, 1
  store i32 %44, i32* %40, align 4
  %45 = load i32, i32* %v, align 4
  %46 = getelementptr [10 x i32], [10 x i32]* @size, i32 0, i32 %45
  %47 = load i32, i32* %v, align 4
  %48 = getelementptr [10 x i32], [10 x i32]* @size, i32 0, i32 %47
  %49 = load i32, i32* %48, align 4
  %50 = add i32 %49, 1
  store i32 %50, i32* %46, align 4
  ret void
}

define i32 @dfs(i32 %arg0, i32 %arg1, i32 %arg2) {
entry:
  %s = alloca i32, align 4
  store i32 %arg0, i32* %s, align 4
  %t = alloca i32, align 4
  store i32 %arg1, i32* %t, align 4
  %f = alloca i32, align 4
  store i32 %arg2, i32* %f, align 4
  %0 = load i32, i32* %s, align 4
  %1 = load i32, i32* %t, align 4
  %2 = icmp eq i32 %0, %1
  br i1 %2, label %if_t0, label %if_n0
if_t0:
  %3 = load i32, i32* %f, align 4
  ret i32 %3
if_n0:
  %4 = load i32, i32* %s, align 4
  %5 = getelementptr [10 x i32], [10 x i32]* @used, i32 0, i32 %4
  store i32 1, i32* %5, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %w_c1
w_c1:
  %6 = load i32, i32* %i, align 4
  %7 = load i32, i32* %s, align 4
  %8 = getelementptr [10 x i32], [10 x i32]* @size, i32 0, i32 %7
  %9 = load i32, i32* %8, align 4
  %10 = icmp slt i32 %6, %9
  br i1 %10, label %w_b1, label %w_n1
w_b1:
  %11 = load i32, i32* %s, align 4
  %12 = load i32, i32* %i, align 4
  %13 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @to, i32 0, i32 %11, i32 %12
  %14 = load i32, i32* %13, align 4
  %15 = getelementptr [10 x i32], [10 x i32]* @used, i32 0, i32 %14
  %16 = load i32, i32* %15, align 4
  %17 = icmp ne i32 %16, 0
  br i1 %17, label %if_t2, label %if_n2
if_t2:
  %18 = load i32, i32* %i, align 4
  %19 = add i32 %18, 1
  store i32 %19, i32* %i, align 4
  br label %w_c1
if_n2:
  %20 = load i32, i32* %s, align 4
  %21 = load i32, i32* %i, align 4
  %22 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @cap, i32 0, i32 %20, i32 %21
  %23 = load i32, i32* %22, align 4
  %24 = icmp sle i32 %23, 0
  br i1 %24, label %if_t3, label %if_n3
if_t3:
  %25 = load i32, i32* %i, align 4
  %26 = add i32 %25, 1
  store i32 %26, i32* %i, align 4
  br label %w_c1
if_n3:
  %min_f = alloca i32, align 4
  %27 = load i32, i32* %f, align 4
  %28 = load i32, i32* %s, align 4
  %29 = load i32, i32* %i, align 4
  %30 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @cap, i32 0, i32 %28, i32 %29
  %31 = load i32, i32* %30, align 4
  %32 = icmp slt i32 %27, %31
  br i1 %32, label %if_t4, label %if_f4
if_t4:
  %33 = load i32, i32* %f, align 4
  store i32 %33, i32* %min_f, align 4
  br label %if_n4
if_f4:
  %34 = load i32, i32* %s, align 4
  %35 = load i32, i32* %i, align 4
  %36 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @cap, i32 0, i32 %34, i32 %35
  %37 = load i32, i32* %36, align 4
  store i32 %37, i32* %min_f, align 4
  br label %if_n4
if_n4:
  %d = alloca i32, align 4
  %38 = load i32, i32* %s, align 4
  %39 = load i32, i32* %i, align 4
  %40 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @to, i32 0, i32 %38, i32 %39
  %41 = load i32, i32* %40, align 4
  %42 = load i32, i32* %t, align 4
  %43 = load i32, i32* %min_f, align 4
  %44 = call i32 @dfs(i32 %41, i32 %42, i32 %43)
  store i32 %44, i32* %d, align 4
  %45 = load i32, i32* %d, align 4
  %46 = icmp sgt i32 %45, 0
  br i1 %46, label %if_t5, label %if_n5
if_t5:
  %47 = load i32, i32* %s, align 4
  %48 = load i32, i32* %i, align 4
  %49 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @cap, i32 0, i32 %47, i32 %48
  %50 = load i32, i32* %s, align 4
  %51 = load i32, i32* %i, align 4
  %52 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @cap, i32 0, i32 %50, i32 %51
  %53 = load i32, i32* %52, align 4
  %54 = load i32, i32* %d, align 4
  %55 = sub i32 %53, %54
  store i32 %55, i32* %49, align 4
  %56 = load i32, i32* %s, align 4
  %57 = load i32, i32* %i, align 4
  %58 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @to, i32 0, i32 %56, i32 %57
  %59 = load i32, i32* %58, align 4
  %60 = load i32, i32* %s, align 4
  %61 = load i32, i32* %i, align 4
  %62 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @rev, i32 0, i32 %60, i32 %61
  %63 = load i32, i32* %62, align 4
  %64 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @cap, i32 0, i32 %59, i32 %63
  %65 = load i32, i32* %s, align 4
  %66 = load i32, i32* %i, align 4
  %67 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @to, i32 0, i32 %65, i32 %66
  %68 = load i32, i32* %67, align 4
  %69 = load i32, i32* %s, align 4
  %70 = load i32, i32* %i, align 4
  %71 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @rev, i32 0, i32 %69, i32 %70
  %72 = load i32, i32* %71, align 4
  %73 = getelementptr [10 x [10 x i32]], [10 x [10 x i32]]* @cap, i32 0, i32 %68, i32 %72
  %74 = load i32, i32* %73, align 4
  %75 = load i32, i32* %d, align 4
  %76 = add i32 %74, %75
  store i32 %76, i32* %64, align 4
  %77 = load i32, i32* %d, align 4
  ret i32 %77
if_n5:
  %78 = load i32, i32* %i, align 4
  %79 = add i32 %78, 1
  store i32 %79, i32* %i, align 4
  br label %w_c1
w_n1:
  ret i32 0
}

define i32 @max_flow(i32 %arg0, i32 %arg1) {
entry:
  %s = alloca i32, align 4
  store i32 %arg0, i32* %s, align 4
  %t = alloca i32, align 4
  store i32 %arg1, i32* %t, align 4
  %flow = alloca i32, align 4
  store i32 0, i32* %flow, align 4
  br label %w_c0
w_c0:
  %0 = icmp ne i32 1, 0
  br i1 %0, label %w_b0, label %w_n0
w_b0:
  %1 = getelementptr [10 x i32], [10 x i32]* @used, i32 0, i32 0
  call void @my_memset(i32* %1, i32 0, i32 10)
  %f = alloca i32, align 4
  %3 = load i32, i32* %s, align 4
  %4 = load i32, i32* %t, align 4
  %5 = load i32, i32* @INF, align 4
  %6 = call i32 @dfs(i32 %3, i32 %4, i32 %5)
  store i32 %6, i32* %f, align 4
  %7 = load i32, i32* %f, align 4
  %8 = icmp eq i32 %7, 0
  br i1 %8, label %if_t1, label %if_n1
if_t1:
  %9 = load i32, i32* %flow, align 4
  ret i32 %9
if_n1:
  %10 = load i32, i32* %flow, align 4
  %11 = load i32, i32* %f, align 4
  %12 = add i32 %10, %11
  store i32 %12, i32* %flow, align 4
  br label %w_c0
w_n0:
  ret i32 0
}

define i32 @main() {
entry:
  %V = alloca i32, align 4
  %E = alloca i32, align 4
  %0 = call i32 @getint()
  store i32 %0, i32* %V, align 4
  %1 = call i32 @getint()
  store i32 %1, i32* %E, align 4
  %2 = getelementptr [10 x i32], [10 x i32]* @size, i32 0, i32 0
  call void @my_memset(i32* %2, i32 0, i32 10)
  br label %w_c0
w_c0:
  %4 = load i32, i32* %E, align 4
  %5 = icmp sgt i32 %4, 0
  br i1 %5, label %w_b0, label %w_n0
w_b0:
  %u = alloca i32, align 4
  %v = alloca i32, align 4
  %6 = call i32 @getint()
  store i32 %6, i32* %u, align 4
  %7 = call i32 @getint()
  store i32 %7, i32* %v, align 4
  %c = alloca i32, align 4
  %8 = call i32 @getint()
  store i32 %8, i32* %c, align 4
  %9 = load i32, i32* %u, align 4
  %10 = load i32, i32* %v, align 4
  %11 = load i32, i32* %c, align 4
  call void @add_node(i32 %9, i32 %10, i32 %11)
  %13 = load i32, i32* %E, align 4
  %14 = sub i32 %13, 1
  store i32 %14, i32* %E, align 4
  br label %w_c0
w_n0:
  %15 = load i32, i32* %V, align 4
  %16 = call i32 @max_flow(i32 1, i32 %15)
  call void @putint(i32 %16)
  call void @putch(i32 10)
  ret i32 0
}

declare i32 @getint()

declare void @putint(i32)

declare void @putch(i32)

