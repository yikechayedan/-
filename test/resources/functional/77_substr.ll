; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @MAX(i32 %arg0, i32 %arg1) {
entry:
  %a = alloca i32, align 4
  store i32 %arg0, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 %arg1, i32* %b, align 4
  %0 = load i32, i32* %a, align 4
  %1 = load i32, i32* %b, align 4
  %2 = icmp eq i32 %0, %1
  br i1 %2, label %if_t0, label %if_f0
if_t0:
  %3 = load i32, i32* %a, align 4
  ret i32 %3
if_f0:
  %4 = load i32, i32* %a, align 4
  %5 = load i32, i32* %b, align 4
  %6 = icmp sgt i32 %4, %5
  br i1 %6, label %if_t1, label %if_f1
if_t1:
  %7 = load i32, i32* %a, align 4
  ret i32 %7
if_f1:
  %8 = load i32, i32* %b, align 4
  ret i32 %8
if_n1:
  br label %if_n0
if_n0:
  ret i32 0
}

define i32 @max_sum_nonadjacent(i32* %arg0, i32 %arg1) {
entry:
  %arr = alloca i32*, align 4
  store i32* %arg0, i32** %arr, align 4
  %n = alloca i32, align 4
  store i32 %arg1, i32* %n, align 4
  %temp = alloca [16 x i32], align 4
  %0 = getelementptr [16 x i32], [16 x i32]* %temp, i32 0, i32 0
  store i32 0, i32* %0, align 4
  %1 = getelementptr [16 x i32], [16 x i32]* %temp, i32 0, i32 1
  store i32 0, i32* %1, align 4
  %2 = getelementptr [16 x i32], [16 x i32]* %temp, i32 0, i32 2
  store i32 0, i32* %2, align 4
  %3 = getelementptr [16 x i32], [16 x i32]* %temp, i32 0, i32 3
  store i32 0, i32* %3, align 4
  %4 = getelementptr [16 x i32], [16 x i32]* %temp, i32 0, i32 4
  store i32 0, i32* %4, align 4
  %5 = getelementptr [16 x i32], [16 x i32]* %temp, i32 0, i32 5
  store i32 0, i32* %5, align 4
  %6 = getelementptr [16 x i32], [16 x i32]* %temp, i32 0, i32 6
  store i32 0, i32* %6, align 4
  %7 = getelementptr [16 x i32], [16 x i32]* %temp, i32 0, i32 7
  store i32 0, i32* %7, align 4
  %8 = getelementptr [16 x i32], [16 x i32]* %temp, i32 0, i32 8
  store i32 0, i32* %8, align 4
  %9 = getelementptr [16 x i32], [16 x i32]* %temp, i32 0, i32 9
  store i32 0, i32* %9, align 4
  %10 = getelementptr [16 x i32], [16 x i32]* %temp, i32 0, i32 10
  store i32 0, i32* %10, align 4
  %11 = getelementptr [16 x i32], [16 x i32]* %temp, i32 0, i32 11
  store i32 0, i32* %11, align 4
  %12 = getelementptr [16 x i32], [16 x i32]* %temp, i32 0, i32 12
  store i32 0, i32* %12, align 4
  %13 = getelementptr [16 x i32], [16 x i32]* %temp, i32 0, i32 13
  store i32 0, i32* %13, align 4
  %14 = getelementptr [16 x i32], [16 x i32]* %temp, i32 0, i32 14
  store i32 0, i32* %14, align 4
  %15 = getelementptr [16 x i32], [16 x i32]* %temp, i32 0, i32 15
  store i32 0, i32* %15, align 4
  %16 = getelementptr [16 x i32], [16 x i32]* %temp, i32 0, i32 0
  %17 = getelementptr i32*, i32** %arr, i32 0
  %18 = load i32*, i32** %17, align 4
  store i32* %18, i32* %16, align 4
  %19 = getelementptr [16 x i32], [16 x i32]* %temp, i32 0, i32 1
  %20 = getelementptr i32*, i32** %arr, i32 0
  %21 = load i32*, i32** %20, align 4
  %22 = getelementptr i32*, i32** %arr, i32 1
  %23 = load i32*, i32** %22, align 4
  %24 = call i32 @MAX(i32* %21, i32* %23)
  store i32 %24, i32* %19, align 4
  %i = alloca i32, align 4
  store i32 2, i32* %i, align 4
  br label %w_c0
w_c0:
  %25 = load i32, i32* %i, align 4
  %26 = load i32, i32* %n, align 4
  %27 = icmp slt i32 %25, %26
  br i1 %27, label %w_b0, label %w_n0
w_b0:
  %28 = load i32, i32* %i, align 4
  %29 = getelementptr [16 x i32], [16 x i32]* %temp, i32 0, i32 %28
  %30 = load i32, i32* %i, align 4
  %31 = sub i32 %30, 2
  %32 = getelementptr [16 x i32], [16 x i32]* %temp, i32 0, i32 %31
  %33 = load i32, i32* %32, align 4
  %34 = load i32, i32* %i, align 4
  %35 = getelementptr i32*, i32** %arr, i32 %34
  %36 = load i32*, i32** %35, align 4
  %37 = add i32 %33, %36
  %38 = load i32, i32* %i, align 4
  %39 = sub i32 %38, 1
  %40 = getelementptr [16 x i32], [16 x i32]* %temp, i32 0, i32 %39
  %41 = load i32, i32* %40, align 4
  %42 = call i32 @MAX(i32 %37, i32 %41)
  store i32 %42, i32* %29, align 4
  %43 = load i32, i32* %i, align 4
  %44 = add i32 %43, 1
  store i32 %44, i32* %i, align 4
  br label %w_c0
w_n0:
  %45 = load i32, i32* %n, align 4
  %46 = sub i32 %45, 1
  %47 = getelementptr [16 x i32], [16 x i32]* %temp, i32 0, i32 %46
  %48 = load i32, i32* %47, align 4
  ret i32 %48
}

define i32 @longest_common_subseq(i32* %arg0, i32 %arg1, i32* %arg2, i32 %arg3) {
entry:
  %arr1 = alloca i32*, align 4
  store i32* %arg0, i32** %arr1, align 4
  %len1 = alloca i32, align 4
  store i32 %arg1, i32* %len1, align 4
  %arr2 = alloca i32*, align 4
  store i32* %arg2, i32** %arr2, align 4
  %len2 = alloca i32, align 4
  store i32 %arg3, i32* %len2, align 4
  %p = alloca [16 x [16 x i32]], align 4
  %0 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 0, i32 0
  store i32 0, i32* %0, align 4
  %1 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 0, i32 1
  store i32 0, i32* %1, align 4
  %2 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 0, i32 2
  store i32 0, i32* %2, align 4
  %3 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 0, i32 3
  store i32 0, i32* %3, align 4
  %4 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 0, i32 4
  store i32 0, i32* %4, align 4
  %5 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 0, i32 5
  store i32 0, i32* %5, align 4
  %6 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 0, i32 6
  store i32 0, i32* %6, align 4
  %7 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 0, i32 7
  store i32 0, i32* %7, align 4
  %8 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 0, i32 8
  store i32 0, i32* %8, align 4
  %9 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 0, i32 9
  store i32 0, i32* %9, align 4
  %10 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 0, i32 10
  store i32 0, i32* %10, align 4
  %11 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 0, i32 11
  store i32 0, i32* %11, align 4
  %12 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 0, i32 12
  store i32 0, i32* %12, align 4
  %13 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 0, i32 13
  store i32 0, i32* %13, align 4
  %14 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 0, i32 14
  store i32 0, i32* %14, align 4
  %15 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 0, i32 15
  store i32 0, i32* %15, align 4
  %16 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 1, i32 0
  store i32 0, i32* %16, align 4
  %17 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 1, i32 1
  store i32 0, i32* %17, align 4
  %18 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 1, i32 2
  store i32 0, i32* %18, align 4
  %19 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 1, i32 3
  store i32 0, i32* %19, align 4
  %20 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 1, i32 4
  store i32 0, i32* %20, align 4
  %21 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 1, i32 5
  store i32 0, i32* %21, align 4
  %22 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 1, i32 6
  store i32 0, i32* %22, align 4
  %23 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 1, i32 7
  store i32 0, i32* %23, align 4
  %24 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 1, i32 8
  store i32 0, i32* %24, align 4
  %25 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 1, i32 9
  store i32 0, i32* %25, align 4
  %26 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 1, i32 10
  store i32 0, i32* %26, align 4
  %27 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 1, i32 11
  store i32 0, i32* %27, align 4
  %28 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 1, i32 12
  store i32 0, i32* %28, align 4
  %29 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 1, i32 13
  store i32 0, i32* %29, align 4
  %30 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 1, i32 14
  store i32 0, i32* %30, align 4
  %31 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 1, i32 15
  store i32 0, i32* %31, align 4
  %32 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 2, i32 0
  store i32 0, i32* %32, align 4
  %33 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 2, i32 1
  store i32 0, i32* %33, align 4
  %34 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 2, i32 2
  store i32 0, i32* %34, align 4
  %35 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 2, i32 3
  store i32 0, i32* %35, align 4
  %36 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 2, i32 4
  store i32 0, i32* %36, align 4
  %37 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 2, i32 5
  store i32 0, i32* %37, align 4
  %38 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 2, i32 6
  store i32 0, i32* %38, align 4
  %39 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 2, i32 7
  store i32 0, i32* %39, align 4
  %40 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 2, i32 8
  store i32 0, i32* %40, align 4
  %41 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 2, i32 9
  store i32 0, i32* %41, align 4
  %42 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 2, i32 10
  store i32 0, i32* %42, align 4
  %43 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 2, i32 11
  store i32 0, i32* %43, align 4
  %44 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 2, i32 12
  store i32 0, i32* %44, align 4
  %45 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 2, i32 13
  store i32 0, i32* %45, align 4
  %46 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 2, i32 14
  store i32 0, i32* %46, align 4
  %47 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 2, i32 15
  store i32 0, i32* %47, align 4
  %48 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 3, i32 0
  store i32 0, i32* %48, align 4
  %49 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 3, i32 1
  store i32 0, i32* %49, align 4
  %50 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 3, i32 2
  store i32 0, i32* %50, align 4
  %51 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 3, i32 3
  store i32 0, i32* %51, align 4
  %52 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 3, i32 4
  store i32 0, i32* %52, align 4
  %53 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 3, i32 5
  store i32 0, i32* %53, align 4
  %54 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 3, i32 6
  store i32 0, i32* %54, align 4
  %55 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 3, i32 7
  store i32 0, i32* %55, align 4
  %56 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 3, i32 8
  store i32 0, i32* %56, align 4
  %57 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 3, i32 9
  store i32 0, i32* %57, align 4
  %58 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 3, i32 10
  store i32 0, i32* %58, align 4
  %59 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 3, i32 11
  store i32 0, i32* %59, align 4
  %60 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 3, i32 12
  store i32 0, i32* %60, align 4
  %61 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 3, i32 13
  store i32 0, i32* %61, align 4
  %62 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 3, i32 14
  store i32 0, i32* %62, align 4
  %63 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 3, i32 15
  store i32 0, i32* %63, align 4
  %64 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 4, i32 0
  store i32 0, i32* %64, align 4
  %65 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 4, i32 1
  store i32 0, i32* %65, align 4
  %66 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 4, i32 2
  store i32 0, i32* %66, align 4
  %67 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 4, i32 3
  store i32 0, i32* %67, align 4
  %68 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 4, i32 4
  store i32 0, i32* %68, align 4
  %69 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 4, i32 5
  store i32 0, i32* %69, align 4
  %70 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 4, i32 6
  store i32 0, i32* %70, align 4
  %71 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 4, i32 7
  store i32 0, i32* %71, align 4
  %72 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 4, i32 8
  store i32 0, i32* %72, align 4
  %73 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 4, i32 9
  store i32 0, i32* %73, align 4
  %74 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 4, i32 10
  store i32 0, i32* %74, align 4
  %75 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 4, i32 11
  store i32 0, i32* %75, align 4
  %76 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 4, i32 12
  store i32 0, i32* %76, align 4
  %77 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 4, i32 13
  store i32 0, i32* %77, align 4
  %78 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 4, i32 14
  store i32 0, i32* %78, align 4
  %79 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 4, i32 15
  store i32 0, i32* %79, align 4
  %80 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 5, i32 0
  store i32 0, i32* %80, align 4
  %81 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 5, i32 1
  store i32 0, i32* %81, align 4
  %82 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 5, i32 2
  store i32 0, i32* %82, align 4
  %83 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 5, i32 3
  store i32 0, i32* %83, align 4
  %84 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 5, i32 4
  store i32 0, i32* %84, align 4
  %85 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 5, i32 5
  store i32 0, i32* %85, align 4
  %86 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 5, i32 6
  store i32 0, i32* %86, align 4
  %87 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 5, i32 7
  store i32 0, i32* %87, align 4
  %88 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 5, i32 8
  store i32 0, i32* %88, align 4
  %89 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 5, i32 9
  store i32 0, i32* %89, align 4
  %90 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 5, i32 10
  store i32 0, i32* %90, align 4
  %91 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 5, i32 11
  store i32 0, i32* %91, align 4
  %92 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 5, i32 12
  store i32 0, i32* %92, align 4
  %93 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 5, i32 13
  store i32 0, i32* %93, align 4
  %94 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 5, i32 14
  store i32 0, i32* %94, align 4
  %95 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 5, i32 15
  store i32 0, i32* %95, align 4
  %96 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 6, i32 0
  store i32 0, i32* %96, align 4
  %97 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 6, i32 1
  store i32 0, i32* %97, align 4
  %98 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 6, i32 2
  store i32 0, i32* %98, align 4
  %99 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 6, i32 3
  store i32 0, i32* %99, align 4
  %100 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 6, i32 4
  store i32 0, i32* %100, align 4
  %101 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 6, i32 5
  store i32 0, i32* %101, align 4
  %102 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 6, i32 6
  store i32 0, i32* %102, align 4
  %103 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 6, i32 7
  store i32 0, i32* %103, align 4
  %104 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 6, i32 8
  store i32 0, i32* %104, align 4
  %105 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 6, i32 9
  store i32 0, i32* %105, align 4
  %106 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 6, i32 10
  store i32 0, i32* %106, align 4
  %107 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 6, i32 11
  store i32 0, i32* %107, align 4
  %108 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 6, i32 12
  store i32 0, i32* %108, align 4
  %109 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 6, i32 13
  store i32 0, i32* %109, align 4
  %110 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 6, i32 14
  store i32 0, i32* %110, align 4
  %111 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 6, i32 15
  store i32 0, i32* %111, align 4
  %112 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 7, i32 0
  store i32 0, i32* %112, align 4
  %113 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 7, i32 1
  store i32 0, i32* %113, align 4
  %114 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 7, i32 2
  store i32 0, i32* %114, align 4
  %115 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 7, i32 3
  store i32 0, i32* %115, align 4
  %116 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 7, i32 4
  store i32 0, i32* %116, align 4
  %117 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 7, i32 5
  store i32 0, i32* %117, align 4
  %118 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 7, i32 6
  store i32 0, i32* %118, align 4
  %119 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 7, i32 7
  store i32 0, i32* %119, align 4
  %120 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 7, i32 8
  store i32 0, i32* %120, align 4
  %121 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 7, i32 9
  store i32 0, i32* %121, align 4
  %122 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 7, i32 10
  store i32 0, i32* %122, align 4
  %123 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 7, i32 11
  store i32 0, i32* %123, align 4
  %124 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 7, i32 12
  store i32 0, i32* %124, align 4
  %125 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 7, i32 13
  store i32 0, i32* %125, align 4
  %126 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 7, i32 14
  store i32 0, i32* %126, align 4
  %127 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 7, i32 15
  store i32 0, i32* %127, align 4
  %128 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 8, i32 0
  store i32 0, i32* %128, align 4
  %129 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 8, i32 1
  store i32 0, i32* %129, align 4
  %130 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 8, i32 2
  store i32 0, i32* %130, align 4
  %131 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 8, i32 3
  store i32 0, i32* %131, align 4
  %132 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 8, i32 4
  store i32 0, i32* %132, align 4
  %133 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 8, i32 5
  store i32 0, i32* %133, align 4
  %134 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 8, i32 6
  store i32 0, i32* %134, align 4
  %135 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 8, i32 7
  store i32 0, i32* %135, align 4
  %136 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 8, i32 8
  store i32 0, i32* %136, align 4
  %137 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 8, i32 9
  store i32 0, i32* %137, align 4
  %138 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 8, i32 10
  store i32 0, i32* %138, align 4
  %139 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 8, i32 11
  store i32 0, i32* %139, align 4
  %140 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 8, i32 12
  store i32 0, i32* %140, align 4
  %141 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 8, i32 13
  store i32 0, i32* %141, align 4
  %142 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 8, i32 14
  store i32 0, i32* %142, align 4
  %143 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 8, i32 15
  store i32 0, i32* %143, align 4
  %144 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 9, i32 0
  store i32 0, i32* %144, align 4
  %145 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 9, i32 1
  store i32 0, i32* %145, align 4
  %146 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 9, i32 2
  store i32 0, i32* %146, align 4
  %147 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 9, i32 3
  store i32 0, i32* %147, align 4
  %148 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 9, i32 4
  store i32 0, i32* %148, align 4
  %149 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 9, i32 5
  store i32 0, i32* %149, align 4
  %150 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 9, i32 6
  store i32 0, i32* %150, align 4
  %151 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 9, i32 7
  store i32 0, i32* %151, align 4
  %152 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 9, i32 8
  store i32 0, i32* %152, align 4
  %153 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 9, i32 9
  store i32 0, i32* %153, align 4
  %154 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 9, i32 10
  store i32 0, i32* %154, align 4
  %155 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 9, i32 11
  store i32 0, i32* %155, align 4
  %156 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 9, i32 12
  store i32 0, i32* %156, align 4
  %157 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 9, i32 13
  store i32 0, i32* %157, align 4
  %158 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 9, i32 14
  store i32 0, i32* %158, align 4
  %159 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 9, i32 15
  store i32 0, i32* %159, align 4
  %160 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 10, i32 0
  store i32 0, i32* %160, align 4
  %161 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 10, i32 1
  store i32 0, i32* %161, align 4
  %162 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 10, i32 2
  store i32 0, i32* %162, align 4
  %163 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 10, i32 3
  store i32 0, i32* %163, align 4
  %164 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 10, i32 4
  store i32 0, i32* %164, align 4
  %165 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 10, i32 5
  store i32 0, i32* %165, align 4
  %166 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 10, i32 6
  store i32 0, i32* %166, align 4
  %167 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 10, i32 7
  store i32 0, i32* %167, align 4
  %168 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 10, i32 8
  store i32 0, i32* %168, align 4
  %169 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 10, i32 9
  store i32 0, i32* %169, align 4
  %170 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 10, i32 10
  store i32 0, i32* %170, align 4
  %171 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 10, i32 11
  store i32 0, i32* %171, align 4
  %172 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 10, i32 12
  store i32 0, i32* %172, align 4
  %173 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 10, i32 13
  store i32 0, i32* %173, align 4
  %174 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 10, i32 14
  store i32 0, i32* %174, align 4
  %175 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 10, i32 15
  store i32 0, i32* %175, align 4
  %176 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 11, i32 0
  store i32 0, i32* %176, align 4
  %177 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 11, i32 1
  store i32 0, i32* %177, align 4
  %178 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 11, i32 2
  store i32 0, i32* %178, align 4
  %179 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 11, i32 3
  store i32 0, i32* %179, align 4
  %180 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 11, i32 4
  store i32 0, i32* %180, align 4
  %181 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 11, i32 5
  store i32 0, i32* %181, align 4
  %182 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 11, i32 6
  store i32 0, i32* %182, align 4
  %183 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 11, i32 7
  store i32 0, i32* %183, align 4
  %184 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 11, i32 8
  store i32 0, i32* %184, align 4
  %185 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 11, i32 9
  store i32 0, i32* %185, align 4
  %186 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 11, i32 10
  store i32 0, i32* %186, align 4
  %187 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 11, i32 11
  store i32 0, i32* %187, align 4
  %188 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 11, i32 12
  store i32 0, i32* %188, align 4
  %189 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 11, i32 13
  store i32 0, i32* %189, align 4
  %190 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 11, i32 14
  store i32 0, i32* %190, align 4
  %191 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 11, i32 15
  store i32 0, i32* %191, align 4
  %192 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 12, i32 0
  store i32 0, i32* %192, align 4
  %193 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 12, i32 1
  store i32 0, i32* %193, align 4
  %194 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 12, i32 2
  store i32 0, i32* %194, align 4
  %195 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 12, i32 3
  store i32 0, i32* %195, align 4
  %196 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 12, i32 4
  store i32 0, i32* %196, align 4
  %197 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 12, i32 5
  store i32 0, i32* %197, align 4
  %198 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 12, i32 6
  store i32 0, i32* %198, align 4
  %199 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 12, i32 7
  store i32 0, i32* %199, align 4
  %200 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 12, i32 8
  store i32 0, i32* %200, align 4
  %201 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 12, i32 9
  store i32 0, i32* %201, align 4
  %202 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 12, i32 10
  store i32 0, i32* %202, align 4
  %203 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 12, i32 11
  store i32 0, i32* %203, align 4
  %204 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 12, i32 12
  store i32 0, i32* %204, align 4
  %205 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 12, i32 13
  store i32 0, i32* %205, align 4
  %206 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 12, i32 14
  store i32 0, i32* %206, align 4
  %207 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 12, i32 15
  store i32 0, i32* %207, align 4
  %208 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 13, i32 0
  store i32 0, i32* %208, align 4
  %209 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 13, i32 1
  store i32 0, i32* %209, align 4
  %210 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 13, i32 2
  store i32 0, i32* %210, align 4
  %211 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 13, i32 3
  store i32 0, i32* %211, align 4
  %212 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 13, i32 4
  store i32 0, i32* %212, align 4
  %213 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 13, i32 5
  store i32 0, i32* %213, align 4
  %214 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 13, i32 6
  store i32 0, i32* %214, align 4
  %215 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 13, i32 7
  store i32 0, i32* %215, align 4
  %216 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 13, i32 8
  store i32 0, i32* %216, align 4
  %217 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 13, i32 9
  store i32 0, i32* %217, align 4
  %218 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 13, i32 10
  store i32 0, i32* %218, align 4
  %219 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 13, i32 11
  store i32 0, i32* %219, align 4
  %220 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 13, i32 12
  store i32 0, i32* %220, align 4
  %221 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 13, i32 13
  store i32 0, i32* %221, align 4
  %222 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 13, i32 14
  store i32 0, i32* %222, align 4
  %223 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 13, i32 15
  store i32 0, i32* %223, align 4
  %224 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 14, i32 0
  store i32 0, i32* %224, align 4
  %225 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 14, i32 1
  store i32 0, i32* %225, align 4
  %226 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 14, i32 2
  store i32 0, i32* %226, align 4
  %227 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 14, i32 3
  store i32 0, i32* %227, align 4
  %228 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 14, i32 4
  store i32 0, i32* %228, align 4
  %229 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 14, i32 5
  store i32 0, i32* %229, align 4
  %230 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 14, i32 6
  store i32 0, i32* %230, align 4
  %231 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 14, i32 7
  store i32 0, i32* %231, align 4
  %232 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 14, i32 8
  store i32 0, i32* %232, align 4
  %233 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 14, i32 9
  store i32 0, i32* %233, align 4
  %234 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 14, i32 10
  store i32 0, i32* %234, align 4
  %235 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 14, i32 11
  store i32 0, i32* %235, align 4
  %236 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 14, i32 12
  store i32 0, i32* %236, align 4
  %237 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 14, i32 13
  store i32 0, i32* %237, align 4
  %238 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 14, i32 14
  store i32 0, i32* %238, align 4
  %239 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 14, i32 15
  store i32 0, i32* %239, align 4
  %240 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 15, i32 0
  store i32 0, i32* %240, align 4
  %241 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 15, i32 1
  store i32 0, i32* %241, align 4
  %242 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 15, i32 2
  store i32 0, i32* %242, align 4
  %243 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 15, i32 3
  store i32 0, i32* %243, align 4
  %244 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 15, i32 4
  store i32 0, i32* %244, align 4
  %245 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 15, i32 5
  store i32 0, i32* %245, align 4
  %246 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 15, i32 6
  store i32 0, i32* %246, align 4
  %247 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 15, i32 7
  store i32 0, i32* %247, align 4
  %248 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 15, i32 8
  store i32 0, i32* %248, align 4
  %249 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 15, i32 9
  store i32 0, i32* %249, align 4
  %250 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 15, i32 10
  store i32 0, i32* %250, align 4
  %251 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 15, i32 11
  store i32 0, i32* %251, align 4
  %252 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 15, i32 12
  store i32 0, i32* %252, align 4
  %253 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 15, i32 13
  store i32 0, i32* %253, align 4
  %254 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 15, i32 14
  store i32 0, i32* %254, align 4
  %255 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 15, i32 15
  store i32 0, i32* %255, align 4
  %i = alloca i32, align 4
  %j = alloca i32, align 4
  store i32 1, i32* %i, align 4
  br label %w_c0
w_c0:
  %256 = load i32, i32* %i, align 4
  %257 = load i32, i32* %len1, align 4
  %258 = icmp sle i32 %256, %257
  br i1 %258, label %w_b0, label %w_n0
w_b0:
  store i32 1, i32* %j, align 4
  br label %w_c1
w_c1:
  %259 = load i32, i32* %j, align 4
  %260 = load i32, i32* %len2, align 4
  %261 = icmp sle i32 %259, %260
  br i1 %261, label %w_b1, label %w_n1
w_b1:
  %262 = load i32, i32* %i, align 4
  %263 = sub i32 %262, 1
  %264 = getelementptr i32*, i32** %arr1, i32 %263
  %265 = load i32*, i32** %264, align 4
  %266 = load i32, i32* %j, align 4
  %267 = sub i32 %266, 1
  %268 = getelementptr i32*, i32** %arr2, i32 %267
  %269 = load i32*, i32** %268, align 4
  %270 = icmp eq i32* %265, %269
  br i1 %270, label %if_t2, label %if_f2
if_t2:
  %271 = load i32, i32* %i, align 4
  %272 = load i32, i32* %j, align 4
  %273 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 %271, i32 %272
  %274 = load i32, i32* %i, align 4
  %275 = sub i32 %274, 1
  %276 = load i32, i32* %j, align 4
  %277 = sub i32 %276, 1
  %278 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 %275, i32 %277
  %279 = load i32, i32* %278, align 4
  %280 = add i32 %279, 1
  store i32 %280, i32* %273, align 4
  br label %if_n2
if_f2:
  %281 = load i32, i32* %i, align 4
  %282 = load i32, i32* %j, align 4
  %283 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 %281, i32 %282
  %284 = load i32, i32* %i, align 4
  %285 = sub i32 %284, 1
  %286 = load i32, i32* %j, align 4
  %287 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 %285, i32 %286
  %288 = load i32, i32* %287, align 4
  %289 = load i32, i32* %i, align 4
  %290 = load i32, i32* %j, align 4
  %291 = sub i32 %290, 1
  %292 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 %289, i32 %291
  %293 = load i32, i32* %292, align 4
  %294 = call i32 @MAX(i32 %288, i32 %293)
  store i32 %294, i32* %283, align 4
  br label %if_n2
if_n2:
  %295 = load i32, i32* %j, align 4
  %296 = add i32 %295, 1
  store i32 %296, i32* %j, align 4
  br label %w_c1
w_n1:
  %297 = load i32, i32* %i, align 4
  %298 = add i32 %297, 1
  store i32 %298, i32* %i, align 4
  br label %w_c0
w_n0:
  %299 = load i32, i32* %len1, align 4
  %300 = load i32, i32* %len2, align 4
  %301 = getelementptr [16 x [16 x i32]], [16 x [16 x i32]]* %p, i32 0, i32 %299, i32 %300
  %302 = load i32, i32* %301, align 4
  ret i32 %302
}

define i32 @main() {
entry:
  %A = alloca [15 x i32], align 4
  %0 = getelementptr [15 x i32], [15 x i32]* %A, i32 0, i32 0
  store i32 8, i32* %0, align 4
  %1 = getelementptr [15 x i32], [15 x i32]* %A, i32 0, i32 1
  store i32 7, i32* %1, align 4
  %2 = getelementptr [15 x i32], [15 x i32]* %A, i32 0, i32 2
  store i32 4, i32* %2, align 4
  %3 = getelementptr [15 x i32], [15 x i32]* %A, i32 0, i32 3
  store i32 1, i32* %3, align 4
  %4 = getelementptr [15 x i32], [15 x i32]* %A, i32 0, i32 4
  store i32 2, i32* %4, align 4
  %5 = getelementptr [15 x i32], [15 x i32]* %A, i32 0, i32 5
  store i32 7, i32* %5, align 4
  %6 = getelementptr [15 x i32], [15 x i32]* %A, i32 0, i32 6
  store i32 0, i32* %6, align 4
  %7 = getelementptr [15 x i32], [15 x i32]* %A, i32 0, i32 7
  store i32 1, i32* %7, align 4
  %8 = getelementptr [15 x i32], [15 x i32]* %A, i32 0, i32 8
  store i32 9, i32* %8, align 4
  %9 = getelementptr [15 x i32], [15 x i32]* %A, i32 0, i32 9
  store i32 3, i32* %9, align 4
  %10 = getelementptr [15 x i32], [15 x i32]* %A, i32 0, i32 10
  store i32 4, i32* %10, align 4
  %11 = getelementptr [15 x i32], [15 x i32]* %A, i32 0, i32 11
  store i32 8, i32* %11, align 4
  %12 = getelementptr [15 x i32], [15 x i32]* %A, i32 0, i32 12
  store i32 3, i32* %12, align 4
  %13 = getelementptr [15 x i32], [15 x i32]* %A, i32 0, i32 13
  store i32 7, i32* %13, align 4
  %14 = getelementptr [15 x i32], [15 x i32]* %A, i32 0, i32 14
  store i32 0, i32* %14, align 4
  %B = alloca [13 x i32], align 4
  %15 = getelementptr [13 x i32], [13 x i32]* %B, i32 0, i32 0
  store i32 3, i32* %15, align 4
  %16 = getelementptr [13 x i32], [13 x i32]* %B, i32 0, i32 1
  store i32 9, i32* %16, align 4
  %17 = getelementptr [13 x i32], [13 x i32]* %B, i32 0, i32 2
  store i32 7, i32* %17, align 4
  %18 = getelementptr [13 x i32], [13 x i32]* %B, i32 0, i32 3
  store i32 1, i32* %18, align 4
  %19 = getelementptr [13 x i32], [13 x i32]* %B, i32 0, i32 4
  store i32 4, i32* %19, align 4
  %20 = getelementptr [13 x i32], [13 x i32]* %B, i32 0, i32 5
  store i32 2, i32* %20, align 4
  %21 = getelementptr [13 x i32], [13 x i32]* %B, i32 0, i32 6
  store i32 4, i32* %21, align 4
  %22 = getelementptr [13 x i32], [13 x i32]* %B, i32 0, i32 7
  store i32 3, i32* %22, align 4
  %23 = getelementptr [13 x i32], [13 x i32]* %B, i32 0, i32 8
  store i32 6, i32* %23, align 4
  %24 = getelementptr [13 x i32], [13 x i32]* %B, i32 0, i32 9
  store i32 8, i32* %24, align 4
  %25 = getelementptr [13 x i32], [13 x i32]* %B, i32 0, i32 10
  store i32 0, i32* %25, align 4
  %26 = getelementptr [13 x i32], [13 x i32]* %B, i32 0, i32 11
  store i32 1, i32* %26, align 4
  %27 = getelementptr [13 x i32], [13 x i32]* %B, i32 0, i32 12
  store i32 5, i32* %27, align 4
  %An = alloca i32, align 4
  %Bn = alloca i32, align 4
  %28 = getelementptr [15 x i32], [15 x i32]* %A, i32 0, i32 0
  %29 = call i32 @max_sum_nonadjacent(i32* %28, i32 15)
  call void @putint(i32 %29)
  call void @putch(i32 10)
  %32 = getelementptr [15 x i32], [15 x i32]* %A, i32 0, i32 0
  %33 = getelementptr [13 x i32], [13 x i32]* %B, i32 0, i32 0
  %34 = call i32 @longest_common_subseq(i32* %32, i32 15, i32* %33, i32 13)
  call void @putint(i32 %34)
  call void @putch(i32 10)
  ret i32 0
}

declare void @putint(i32)

declare void @putch(i32)

