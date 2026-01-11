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
  %i_0 = alloca i32, align 4
  %j_1 = alloca i32, align 4
  store i32 1, i32* %i_0, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %i_0, align 4
  %1 = load i32, i32* @n, align 4
  %2 = icmp sle i32 %0, %1
  br i1 %2, label %w_b0, label %w_n0
w_b0:
  %3 = load i32, i32* %i_0, align 4
  %4 = getelementptr [16 x i32], [16 x i32]* @dis, i32 0, i32 %3
  %5 = load i32, i32* %i_0, align 4
  %6 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* @e, i32 0, i32 1, i32 %5
  %7 = load i32, i32* %6, align 4
  store i32 %7, i32* %4, align 4
  %8 = load i32, i32* %i_0, align 4
  %9 = getelementptr [16 x i32], [16 x i32]* @book, i32 0, i32 %8
  store i32 0, i32* %9, align 4
  %10 = load i32, i32* %i_0, align 4
  %11 = add i32 %10, 1
  store i32 %11, i32* %i_0, align 4
  br label %w_c0
w_n0:
  %12 = getelementptr [16 x i32], [16 x i32]* @book, i32 0, i32 1
  store i32 1, i32* %12, align 4
  store i32 1, i32* %i_0, align 4
  br label %w_c1
w_c1:
  %13 = load i32, i32* %i_0, align 4
  %14 = load i32, i32* @n, align 4
  %15 = sub i32 %14, 1
  %16 = icmp sle i32 %13, %15
  br i1 %16, label %w_b1, label %w_n1
w_b1:
  %min_num_2 = alloca i32, align 4
  %17 = load i32, i32* @INF, align 4
  store i32 %17, i32* %min_num_2, align 4
  %min_index_3 = alloca i32, align 4
  store i32 0, i32* %min_index_3, align 4
  %k_4 = alloca i32, align 4
  store i32 1, i32* %k_4, align 4
  br label %w_c2
w_c2:
  %18 = load i32, i32* %k_4, align 4
  %19 = load i32, i32* @n, align 4
  %20 = icmp sle i32 %18, %19
  br i1 %20, label %w_b2, label %w_n2
w_b2:
  %21 = load i32, i32* %min_num_2, align 4
  %22 = load i32, i32* %k_4, align 4
  %23 = getelementptr [16 x i32], [16 x i32]* @dis, i32 0, i32 %22
  %24 = load i32, i32* %23, align 4
  %25 = icmp sgt i32 %21, %24
  br i1 %25, label %and_next_4, label %if_n3
and_next_4:
  %26 = load i32, i32* %k_4, align 4
  %27 = getelementptr [16 x i32], [16 x i32]* @book, i32 0, i32 %26
  %28 = load i32, i32* %27, align 4
  %29 = icmp eq i32 %28, 0
  br i1 %29, label %if_t3, label %if_n3
if_t3:
  %30 = load i32, i32* %k_4, align 4
  %31 = getelementptr [16 x i32], [16 x i32]* @dis, i32 0, i32 %30
  %32 = load i32, i32* %31, align 4
  store i32 %32, i32* %min_num_2, align 4
  %33 = load i32, i32* %k_4, align 4
  store i32 %33, i32* %min_index_3, align 4
  br label %if_n3
if_n3:
  %34 = load i32, i32* %k_4, align 4
  %35 = add i32 %34, 1
  store i32 %35, i32* %k_4, align 4
  br label %w_c2
w_n2:
  %36 = load i32, i32* %min_index_3, align 4
  %37 = getelementptr [16 x i32], [16 x i32]* @book, i32 0, i32 %36
  store i32 1, i32* %37, align 4
  %j_5 = alloca i32, align 4
  store i32 1, i32* %j_5, align 4
  br label %w_c5
w_c5:
  %38 = load i32, i32* %j_5, align 4
  %39 = load i32, i32* @n, align 4
  %40 = icmp sle i32 %38, %39
  br i1 %40, label %w_b5, label %w_n5
w_b5:
  %41 = load i32, i32* %min_index_3, align 4
  %42 = load i32, i32* %j_5, align 4
  %43 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* @e, i32 0, i32 %41, i32 %42
  %44 = load i32, i32* %43, align 4
  %45 = load i32, i32* @INF, align 4
  %46 = icmp slt i32 %44, %45
  br i1 %46, label %if_t6, label %if_n6
if_t6:
  %47 = load i32, i32* %j_5, align 4
  %48 = getelementptr [16 x i32], [16 x i32]* @dis, i32 0, i32 %47
  %49 = load i32, i32* %48, align 4
  %50 = load i32, i32* %min_index_3, align 4
  %51 = getelementptr [16 x i32], [16 x i32]* @dis, i32 0, i32 %50
  %52 = load i32, i32* %51, align 4
  %53 = load i32, i32* %min_index_3, align 4
  %54 = load i32, i32* %j_5, align 4
  %55 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* @e, i32 0, i32 %53, i32 %54
  %56 = load i32, i32* %55, align 4
  %57 = add i32 %52, %56
  %58 = icmp sgt i32 %49, %57
  br i1 %58, label %if_t7, label %if_n7
if_t7:
  %59 = load i32, i32* %j_5, align 4
  %60 = getelementptr [16 x i32], [16 x i32]* @dis, i32 0, i32 %59
  %61 = load i32, i32* %min_index_3, align 4
  %62 = getelementptr [16 x i32], [16 x i32]* @dis, i32 0, i32 %61
  %63 = load i32, i32* %62, align 4
  %64 = load i32, i32* %min_index_3, align 4
  %65 = load i32, i32* %j_5, align 4
  %66 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* @e, i32 0, i32 %64, i32 %65
  %67 = load i32, i32* %66, align 4
  %68 = add i32 %63, %67
  store i32 %68, i32* %60, align 4
  br label %if_n7
if_n7:
  br label %if_n6
if_n6:
  %69 = load i32, i32* %j_5, align 4
  %70 = add i32 %69, 1
  store i32 %70, i32* %j_5, align 4
  br label %w_c5
w_n5:
  %71 = load i32, i32* %i_0, align 4
  %72 = add i32 %71, 1
  store i32 %72, i32* %i_0, align 4
  br label %w_c1
w_n1:
  ret void
}

define i32 @main() {
entry:
  %i_6 = alloca i32, align 4
  %0 = call i32 @getint()
  store i32 %0, i32* @n, align 4
  %1 = call i32 @getint()
  store i32 %1, i32* @m, align 4
  store i32 1, i32* %i_6, align 4
  br label %w_c0
w_c0:
  %2 = load i32, i32* %i_6, align 4
  %3 = load i32, i32* @n, align 4
  %4 = icmp sle i32 %2, %3
  br i1 %4, label %w_b0, label %w_n0
w_b0:
  %j_7 = alloca i32, align 4
  store i32 1, i32* %j_7, align 4
  br label %w_c1
w_c1:
  %5 = load i32, i32* %j_7, align 4
  %6 = load i32, i32* @n, align 4
  %7 = icmp sle i32 %5, %6
  br i1 %7, label %w_b1, label %w_n1
w_b1:
  %8 = load i32, i32* %i_6, align 4
  %9 = load i32, i32* %j_7, align 4
  %10 = icmp eq i32 %8, %9
  br i1 %10, label %if_t2, label %if_f2
if_t2:
  %11 = load i32, i32* %i_6, align 4
  %12 = load i32, i32* %j_7, align 4
  %13 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* @e, i32 0, i32 %11, i32 %12
  store i32 0, i32* %13, align 4
  br label %if_n2
if_f2:
  %14 = load i32, i32* %i_6, align 4
  %15 = load i32, i32* %j_7, align 4
  %16 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* @e, i32 0, i32 %14, i32 %15
  %17 = load i32, i32* @INF, align 4
  store i32 %17, i32* %16, align 4
  br label %if_n2
if_n2:
  %18 = load i32, i32* %j_7, align 4
  %19 = add i32 %18, 1
  store i32 %19, i32* %j_7, align 4
  br label %w_c1
w_n1:
  %20 = load i32, i32* %i_6, align 4
  %21 = add i32 %20, 1
  store i32 %21, i32* %i_6, align 4
  br label %w_c0
w_n0:
  store i32 1, i32* %i_6, align 4
  br label %w_c3
w_c3:
  %22 = load i32, i32* %i_6, align 4
  %23 = load i32, i32* @m, align 4
  %24 = icmp sle i32 %22, %23
  br i1 %24, label %w_b3, label %w_n3
w_b3:
  %u_8 = alloca i32, align 4
  %25 = call i32 @getint()
  store i32 %25, i32* %u_8, align 4
  %v_9 = alloca i32, align 4
  %26 = call i32 @getint()
  store i32 %26, i32* %v_9, align 4
  %27 = load i32, i32* %u_8, align 4
  %28 = load i32, i32* %v_9, align 4
  %29 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* @e, i32 0, i32 %27, i32 %28
  %30 = call i32 @getint()
  store i32 %30, i32* %29, align 4
  %31 = load i32, i32* %i_6, align 4
  %32 = add i32 %31, 1
  store i32 %32, i32* %i_6, align 4
  br label %w_c3
w_n3:
  call void @Dijkstra()
  store i32 1, i32* %i_6, align 4
  br label %w_c4
w_c4:
  %33 = load i32, i32* %i_6, align 4
  %34 = load i32, i32* @n, align 4
  %35 = icmp sle i32 %33, %34
  br i1 %35, label %w_b4, label %w_n4
w_b4:
  %36 = load i32, i32* %i_6, align 4
  %37 = getelementptr [16 x i32], [16 x i32]* @dis, i32 0, i32 %36
  %38 = load i32, i32* %37, align 4
  call void @putint(i32 %38)
  call void @putch(i32 32)
  %39 = load i32, i32* %i_6, align 4
  %40 = add i32 %39, 1
  store i32 %40, i32* %i_6, align 4
  br label %w_c4
w_n4:
  call void @putch(i32 10)
  ret i32 0
}

declare i32 @getint()

declare void @putint(i32)

declare void @putch(i32)

