; ModuleID = 'moudle'
source_filename = "moudle"

@INF = global i32 65535, align 4
@e = global [16 x [16 x i32]] zeroinitializer, align 4
@book = global [16 x i32] zeroinitializer, align 4
@dis = global [16 x i32] zeroinitializer, align 4
@n = global i32 zeroinitializer, align 4
@m = global i32 zeroinitializer, align 4
@v1 = global i32 zeroinitializer, align 4
@v2 = global i32 zeroinitializer, align 4
@w = global i32 zeroinitializer, align 4

define void @Dijkstra() {
entry:
  %i = alloca i32, align 4
  %j = alloca i32, align 4
  store i32 1, i32* %i, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %i, align 4
  %1 = load i32, i32* @n, align 4
  %2 = icmp sle i32 %0, %1
  br i1 %2, label %w_b0, label %w_n0
w_b0:
  %3 = load i32, i32* %i, align 4
  %4 = getelementptr [16 x i32], [16 x i32]* @dis, i32 0, i32 %3
  %5 = load i32, i32* %i, align 4
  %6 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* @e, i32 0, i32 1, i32 %5
  %7 = load i32, i32* %6, align 4
  store i32 %7, i32* %4, align 4
  %8 = load i32, i32* %i, align 4
  %9 = getelementptr [16 x i32], [16 x i32]* @book, i32 0, i32 %8
  store i32 0, i32* %9, align 4
  %10 = load i32, i32* %i, align 4
  %11 = add i32 %10, 1
  store i32 %11, i32* %i, align 4
  br label %w_c0
w_n0:
  %12 = getelementptr [16 x i32], [16 x i32]* @book, i32 0, i32 1
  store i32 1, i32* %12, align 4
  store i32 1, i32* %i, align 4
  br label %w_c1
w_c1:
  %13 = load i32, i32* %i, align 4
  %14 = load i32, i32* @n, align 4
  %15 = sub i32 %14, 1
  %16 = icmp sle i32 %13, %15
  br i1 %16, label %w_b1, label %w_n1
w_b1:
  %min_num = alloca i32, align 4
  %17 = load i32, i32* @INF, align 4
  store i32 %17, i32* %min_num, align 4
  %min_index = alloca i32, align 4
  store i32 0, i32* %min_index, align 4
  %k = alloca i32, align 4
  store i32 1, i32* %k, align 4
  br label %w_c2
w_c2:
  %18 = load i32, i32* %k, align 4
  %19 = load i32, i32* @n, align 4
  %20 = icmp sle i32 %18, %19
  br i1 %20, label %w_b2, label %w_n2
w_b2:
  %21 = load i32, i32* %min_num, align 4
  %22 = load i32, i32* %k, align 4
  %23 = getelementptr [16 x i32], [16 x i32]* @dis, i32 0, i32 %22
  %24 = load i32, i32* %23, align 4
  %25 = icmp sgt i32 %21, %24
  %26 = load i32, i32* %k, align 4
  %27 = getelementptr [16 x i32], [16 x i32]* @book, i32 0, i32 %26
  %28 = load i32, i32* %27, align 4
  %29 = icmp eq i32 %28, 0
  %30 = and i1 %25, %29
  br i1 %30, label %if_t3, label %if_n3
if_t3:
  %31 = load i32, i32* %k, align 4
  %32 = getelementptr [16 x i32], [16 x i32]* @dis, i32 0, i32 %31
  %33 = load i32, i32* %32, align 4
  store i32 %33, i32* %min_num, align 4
  %34 = load i32, i32* %k, align 4
  store i32 %34, i32* %min_index, align 4
  br label %if_n3
if_n3:
  %35 = load i32, i32* %k, align 4
  %36 = add i32 %35, 1
  store i32 %36, i32* %k, align 4
  br label %w_c2
w_n2:
  %37 = load i32, i32* %min_index, align 4
  %38 = getelementptr [16 x i32], [16 x i32]* @book, i32 0, i32 %37
  store i32 1, i32* %38, align 4
  %j = alloca i32, align 4
  store i32 1, i32* %j, align 4
  br label %w_c4
w_c4:
  %39 = load i32, i32* %j, align 4
  %40 = load i32, i32* @n, align 4
  %41 = icmp sle i32 %39, %40
  br i1 %41, label %w_b4, label %w_n4
w_b4:
  %42 = load i32, i32* %min_index, align 4
  %43 = load i32, i32* %j, align 4
  %44 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* @e, i32 0, i32 %42, i32 %43
  %45 = load i32, i32* %44, align 4
  %46 = load i32, i32* @INF, align 4
  %47 = icmp slt i32 %45, %46
  br i1 %47, label %if_t5, label %if_n5
if_t5:
  %48 = load i32, i32* %j, align 4
  %49 = getelementptr [16 x i32], [16 x i32]* @dis, i32 0, i32 %48
  %50 = load i32, i32* %49, align 4
  %51 = load i32, i32* %min_index, align 4
  %52 = getelementptr [16 x i32], [16 x i32]* @dis, i32 0, i32 %51
  %53 = load i32, i32* %52, align 4
  %54 = load i32, i32* %min_index, align 4
  %55 = load i32, i32* %j, align 4
  %56 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* @e, i32 0, i32 %54, i32 %55
  %57 = load i32, i32* %56, align 4
  %58 = add i32 %53, %57
  %59 = icmp sgt i32 %50, %58
  br i1 %59, label %if_t6, label %if_n6
if_t6:
  %60 = load i32, i32* %j, align 4
  %61 = getelementptr [16 x i32], [16 x i32]* @dis, i32 0, i32 %60
  %62 = load i32, i32* %min_index, align 4
  %63 = getelementptr [16 x i32], [16 x i32]* @dis, i32 0, i32 %62
  %64 = load i32, i32* %63, align 4
  %65 = load i32, i32* %min_index, align 4
  %66 = load i32, i32* %j, align 4
  %67 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* @e, i32 0, i32 %65, i32 %66
  %68 = load i32, i32* %67, align 4
  %69 = add i32 %64, %68
  store i32 %69, i32* %61, align 4
  br label %if_n6
if_n6:
  br label %if_n5
if_n5:
  %70 = load i32, i32* %j, align 4
  %71 = add i32 %70, 1
  store i32 %71, i32* %j, align 4
  br label %w_c4
w_n4:
  %72 = load i32, i32* %i, align 4
  %73 = add i32 %72, 1
  store i32 %73, i32* %i, align 4
  br label %w_c1
w_n1:
  ret void
}

define i32 @main() {
entry:
  %i = alloca i32, align 4
  %0 = call i32 @getint()
  store i32 %0, i32* @n, align 4
  %1 = call i32 @getint()
  store i32 %1, i32* @m, align 4
  store i32 1, i32* %i, align 4
  br label %w_c0
w_c0:
  %2 = load i32, i32* %i, align 4
  %3 = load i32, i32* @n, align 4
  %4 = icmp sle i32 %2, %3
  br i1 %4, label %w_b0, label %w_n0
w_b0:
  %j = alloca i32, align 4
  store i32 1, i32* %j, align 4
  br label %w_c1
w_c1:
  %5 = load i32, i32* %j, align 4
  %6 = load i32, i32* @n, align 4
  %7 = icmp sle i32 %5, %6
  br i1 %7, label %w_b1, label %w_n1
w_b1:
  %8 = load i32, i32* %i, align 4
  %9 = load i32, i32* %j, align 4
  %10 = icmp eq i32 %8, %9
  br i1 %10, label %if_t2, label %if_f2
if_t2:
  %11 = load i32, i32* %i, align 4
  %12 = load i32, i32* %j, align 4
  %13 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* @e, i32 0, i32 %11, i32 %12
  store i32 0, i32* %13, align 4
  br label %if_n2
if_f2:
  %14 = load i32, i32* %i, align 4
  %15 = load i32, i32* %j, align 4
  %16 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* @e, i32 0, i32 %14, i32 %15
  %17 = load i32, i32* @INF, align 4
  store i32 %17, i32* %16, align 4
  br label %if_n2
if_n2:
  %18 = load i32, i32* %j, align 4
  %19 = add i32 %18, 1
  store i32 %19, i32* %j, align 4
  br label %w_c1
w_n1:
  %20 = load i32, i32* %i, align 4
  %21 = add i32 %20, 1
  store i32 %21, i32* %i, align 4
  br label %w_c0
w_n0:
  store i32 1, i32* %i, align 4
  br label %w_c3
w_c3:
  %22 = load i32, i32* %i, align 4
  %23 = load i32, i32* @m, align 4
  %24 = icmp sle i32 %22, %23
  br i1 %24, label %w_b3, label %w_n3
w_b3:
  %u = alloca i32, align 4
  %25 = call i32 @getint()
  store i32 %25, i32* %u, align 4
  %v = alloca i32, align 4
  %26 = call i32 @getint()
  store i32 %26, i32* %v, align 4
  %27 = load i32, i32* %u, align 4
  %28 = load i32, i32* %v, align 4
  %29 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* @e, i32 0, i32 %27, i32 %28
  %30 = call i32 @getint()
  store i32 %30, i32* %29, align 4
  %31 = load i32, i32* %i, align 4
  %32 = add i32 %31, 1
  store i32 %32, i32* %i, align 4
  br label %w_c3
w_n3:
  call void @Dijkstra()
  store i32 1, i32* %i, align 4
  br label %w_c4
w_c4:
  %34 = load i32, i32* %i, align 4
  %35 = load i32, i32* @n, align 4
  %36 = icmp sle i32 %34, %35
  br i1 %36, label %w_b4, label %w_n4
w_b4:
  %37 = load i32, i32* %i, align 4
  %38 = getelementptr [16 x i32], [16 x i32]* @dis, i32 0, i32 %37
  %39 = load i32, i32* %38, align 4
  call void @putint(i32 %39)
  call void @putch(i32 32)
  %42 = load i32, i32* %i, align 4
  %43 = add i32 %42, 1
  store i32 %43, i32* %i, align 4
  br label %w_c4
w_n4:
  call void @putch(i32 10)
  ret i32 0
}

declare i32 @getint()

declare void @putint(i32)

declare void @putch(i32)

