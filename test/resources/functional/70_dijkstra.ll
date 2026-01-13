; ModuleID = 'module'
source_filename = "module"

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
  %var_0 = alloca i32, align 4
  %var_1 = alloca i32, align 4
  %0 = load i32, i32* %var_0, align 4
  store i32 1, i32* %var_0, align 4
  br label %w_c0
w_c0:
  %1 = load i32, i32* %var_0, align 4
  %2 = load i32, i32* @n, align 4
  %3 = icmp sle i32 %1, %2
  br i1 %3, label %w_b0, label %w_n0
w_b0:
  %4 = load i32, i32* %var_0, align 4
  %5 = getelementptr [16 x i32], [16 x i32]* @dis, i32 0, i32 %4
  %6 = load i32, i32* %5, align 4
  %7 = load i32, i32* %var_0, align 4
  %8 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* @e, i32 0, i32 1, i32 %7
  %9 = load i32, i32* %8, align 4
  store i32 %9, i32* %5, align 4
  %10 = load i32, i32* %var_0, align 4
  %11 = getelementptr [16 x i32], [16 x i32]* @book, i32 0, i32 %10
  %12 = load i32, i32* %11, align 4
  store i32 0, i32* %11, align 4
  %13 = load i32, i32* %var_0, align 4
  %14 = load i32, i32* %var_0, align 4
  %15 = add i32 %14, 1
  store i32 %15, i32* %var_0, align 4
  br label %w_c0
w_n0:
  %16 = getelementptr [16 x i32], [16 x i32]* @book, i32 0, i32 1
  %17 = load i32, i32* %16, align 4
  store i32 1, i32* %16, align 4
  %18 = load i32, i32* %var_0, align 4
  store i32 1, i32* %var_0, align 4
  br label %w_c1
w_c1:
  %19 = load i32, i32* %var_0, align 4
  %20 = load i32, i32* @n, align 4
  %21 = sub i32 %20, 1
  %22 = icmp sle i32 %19, %21
  br i1 %22, label %w_b1, label %w_n1
w_b1:
  %var_2 = alloca i32, align 4
  %23 = load i32, i32* @INF, align 4
  store i32 %23, i32* %var_2, align 4
  %var_3 = alloca i32, align 4
  store i32 0, i32* %var_3, align 4
  %var_4 = alloca i32, align 4
  store i32 1, i32* %var_4, align 4
  br label %w_c2
w_c2:
  %24 = load i32, i32* %var_4, align 4
  %25 = load i32, i32* @n, align 4
  %26 = icmp sle i32 %24, %25
  br i1 %26, label %w_b2, label %w_n2
w_b2:
  %27 = load i32, i32* %var_2, align 4
  %28 = load i32, i32* %var_4, align 4
  %29 = getelementptr [16 x i32], [16 x i32]* @dis, i32 0, i32 %28
  %30 = load i32, i32* %29, align 4
  %31 = icmp sgt i32 %27, %30
  br i1 %31, label %and_next_4, label %if_n3
and_next_4:
  %32 = load i32, i32* %var_4, align 4
  %33 = getelementptr [16 x i32], [16 x i32]* @book, i32 0, i32 %32
  %34 = load i32, i32* %33, align 4
  %35 = icmp eq i32 %34, 0
  br i1 %35, label %if_t3, label %if_n3
if_t3:
  %36 = load i32, i32* %var_2, align 4
  %37 = load i32, i32* %var_4, align 4
  %38 = getelementptr [16 x i32], [16 x i32]* @dis, i32 0, i32 %37
  %39 = load i32, i32* %38, align 4
  store i32 %39, i32* %var_2, align 4
  %40 = load i32, i32* %var_3, align 4
  %41 = load i32, i32* %var_4, align 4
  store i32 %41, i32* %var_3, align 4
  br label %if_n3
if_n3:
  %42 = load i32, i32* %var_4, align 4
  %43 = load i32, i32* %var_4, align 4
  %44 = add i32 %43, 1
  store i32 %44, i32* %var_4, align 4
  br label %w_c2
w_n2:
  %45 = load i32, i32* %var_3, align 4
  %46 = getelementptr [16 x i32], [16 x i32]* @book, i32 0, i32 %45
  %47 = load i32, i32* %46, align 4
  store i32 1, i32* %46, align 4
  %var_5 = alloca i32, align 4
  store i32 1, i32* %var_5, align 4
  br label %w_c5
w_c5:
  %48 = load i32, i32* %var_5, align 4
  %49 = load i32, i32* @n, align 4
  %50 = icmp sle i32 %48, %49
  br i1 %50, label %w_b5, label %w_n5
w_b5:
  %51 = load i32, i32* %var_3, align 4
  %52 = load i32, i32* %var_5, align 4
  %53 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* @e, i32 0, i32 %51, i32 %52
  %54 = load i32, i32* %53, align 4
  %55 = load i32, i32* @INF, align 4
  %56 = icmp slt i32 %54, %55
  br i1 %56, label %if_t6, label %if_n6
if_t6:
  %57 = load i32, i32* %var_5, align 4
  %58 = getelementptr [16 x i32], [16 x i32]* @dis, i32 0, i32 %57
  %59 = load i32, i32* %58, align 4
  %60 = load i32, i32* %var_3, align 4
  %61 = getelementptr [16 x i32], [16 x i32]* @dis, i32 0, i32 %60
  %62 = load i32, i32* %61, align 4
  %63 = load i32, i32* %var_3, align 4
  %64 = load i32, i32* %var_5, align 4
  %65 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* @e, i32 0, i32 %63, i32 %64
  %66 = load i32, i32* %65, align 4
  %67 = add i32 %62, %66
  %68 = icmp sgt i32 %59, %67
  br i1 %68, label %if_t7, label %if_n7
if_t7:
  %69 = load i32, i32* %var_5, align 4
  %70 = getelementptr [16 x i32], [16 x i32]* @dis, i32 0, i32 %69
  %71 = load i32, i32* %70, align 4
  %72 = load i32, i32* %var_3, align 4
  %73 = getelementptr [16 x i32], [16 x i32]* @dis, i32 0, i32 %72
  %74 = load i32, i32* %73, align 4
  %75 = load i32, i32* %var_3, align 4
  %76 = load i32, i32* %var_5, align 4
  %77 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* @e, i32 0, i32 %75, i32 %76
  %78 = load i32, i32* %77, align 4
  %79 = add i32 %74, %78
  store i32 %79, i32* %70, align 4
  br label %if_n7
if_n7:
  br label %if_n6
if_n6:
  %80 = load i32, i32* %var_5, align 4
  %81 = load i32, i32* %var_5, align 4
  %82 = add i32 %81, 1
  store i32 %82, i32* %var_5, align 4
  br label %w_c5
w_n5:
  %83 = load i32, i32* %var_0, align 4
  %84 = load i32, i32* %var_0, align 4
  %85 = add i32 %84, 1
  store i32 %85, i32* %var_0, align 4
  br label %w_c1
w_n1:
  ret void
}

define i32 @main() {
entry:
  %var_6 = alloca i32, align 4
  %0 = load i32, i32* @n, align 4
  %1 = call i32 @getint()
  store i32 %1, i32* @n, align 4
  %2 = load i32, i32* @m, align 4
  %3 = call i32 @getint()
  store i32 %3, i32* @m, align 4
  %4 = load i32, i32* %var_6, align 4
  store i32 1, i32* %var_6, align 4
  br label %w_c0
w_c0:
  %5 = load i32, i32* %var_6, align 4
  %6 = load i32, i32* @n, align 4
  %7 = icmp sle i32 %5, %6
  br i1 %7, label %w_b0, label %w_n0
w_b0:
  %var_7 = alloca i32, align 4
  store i32 1, i32* %var_7, align 4
  br label %w_c1
w_c1:
  %8 = load i32, i32* %var_7, align 4
  %9 = load i32, i32* @n, align 4
  %10 = icmp sle i32 %8, %9
  br i1 %10, label %w_b1, label %w_n1
w_b1:
  %11 = load i32, i32* %var_6, align 4
  %12 = load i32, i32* %var_7, align 4
  %13 = icmp eq i32 %11, %12
  br i1 %13, label %if_t2, label %if_f2
if_t2:
  %14 = load i32, i32* %var_6, align 4
  %15 = load i32, i32* %var_7, align 4
  %16 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* @e, i32 0, i32 %14, i32 %15
  %17 = load i32, i32* %16, align 4
  store i32 0, i32* %16, align 4
  br label %if_n2
if_f2:
  %18 = load i32, i32* %var_6, align 4
  %19 = load i32, i32* %var_7, align 4
  %20 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* @e, i32 0, i32 %18, i32 %19
  %21 = load i32, i32* %20, align 4
  %22 = load i32, i32* @INF, align 4
  store i32 %22, i32* %20, align 4
  br label %if_n2
if_n2:
  %23 = load i32, i32* %var_7, align 4
  %24 = load i32, i32* %var_7, align 4
  %25 = add i32 %24, 1
  store i32 %25, i32* %var_7, align 4
  br label %w_c1
w_n1:
  %26 = load i32, i32* %var_6, align 4
  %27 = load i32, i32* %var_6, align 4
  %28 = add i32 %27, 1
  store i32 %28, i32* %var_6, align 4
  br label %w_c0
w_n0:
  %29 = load i32, i32* %var_6, align 4
  store i32 1, i32* %var_6, align 4
  br label %w_c3
w_c3:
  %30 = load i32, i32* %var_6, align 4
  %31 = load i32, i32* @m, align 4
  %32 = icmp sle i32 %30, %31
  br i1 %32, label %w_b3, label %w_n3
w_b3:
  %var_8 = alloca i32, align 4
  %33 = call i32 @getint()
  store i32 %33, i32* %var_8, align 4
  %var_9 = alloca i32, align 4
  %34 = call i32 @getint()
  store i32 %34, i32* %var_9, align 4
  %35 = load i32, i32* %var_8, align 4
  %36 = load i32, i32* %var_9, align 4
  %37 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* @e, i32 0, i32 %35, i32 %36
  %38 = load i32, i32* %37, align 4
  %39 = call i32 @getint()
  store i32 %39, i32* %37, align 4
  %40 = load i32, i32* %var_6, align 4
  %41 = load i32, i32* %var_6, align 4
  %42 = add i32 %41, 1
  store i32 %42, i32* %var_6, align 4
  br label %w_c3
w_n3:
  call void @Dijkstra()
  %43 = load i32, i32* %var_6, align 4
  store i32 1, i32* %var_6, align 4
  br label %w_c4
w_c4:
  %44 = load i32, i32* %var_6, align 4
  %45 = load i32, i32* @n, align 4
  %46 = icmp sle i32 %44, %45
  br i1 %46, label %w_b4, label %w_n4
w_b4:
  %47 = load i32, i32* %var_6, align 4
  %48 = getelementptr [16 x i32], [16 x i32]* @dis, i32 0, i32 %47
  %49 = load i32, i32* %48, align 4
  call void @putint(i32 %49)
  call void @putch(i32 32)
  %50 = load i32, i32* %var_6, align 4
  %51 = load i32, i32* %var_6, align 4
  %52 = add i32 %51, 1
  store i32 %52, i32* %var_6, align 4
  br label %w_c4
w_n4:
  call void @putch(i32 10)
  ret i32 0
}

declare i32 @getint()

declare void @putint(i32)

declare void @putch(i32)

