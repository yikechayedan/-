; ModuleID = 'module'
source_filename = "module"

@n = global i32 zeroinitializer, align 4

define i32 @QuickSort(i32* %arg0, i32 %arg1, i32 %arg2) {
entry:
  %arr_0 = alloca i32*, align 4
  store i32* %arg0, i32** %arr_0, align 4
  %low_1 = alloca i32, align 4
  store i32 %arg1, i32* %low_1, align 4
  %high_2 = alloca i32, align 4
  store i32 %arg2, i32* %high_2, align 4
  %0 = load i32, i32* %low_1, align 4
  %1 = load i32, i32* %high_2, align 4
  %2 = icmp slt i32 %0, %1
  br i1 %2, label %if_t0, label %if_n0
if_t0:
  %var_3 = alloca i32, align 4
  %3 = load i32, i32* %var_3, align 4
  %4 = load i32, i32* %low_1, align 4
  store i32 %4, i32* %var_3, align 4
  %var_4 = alloca i32, align 4
  %5 = load i32, i32* %var_4, align 4
  %6 = load i32, i32* %high_2, align 4
  store i32 %6, i32* %var_4, align 4
  %var_5 = alloca i32, align 4
  %7 = load i32, i32* %var_5, align 4
  %8 = load i32*, i32** %arr_0, align 4
  %9 = load i32, i32* %low_1, align 4
  %10 = getelementptr i32, i32* %8, i32 %9
  %11 = load i32, i32* %10, align 4
  store i32 %11, i32* %var_5, align 4
  br label %w_c1
w_c1:
  %12 = load i32, i32* %var_3, align 4
  %13 = load i32, i32* %var_4, align 4
  %14 = icmp slt i32 %12, %13
  br i1 %14, label %w_b1, label %w_n1
w_b1:
  br label %w_c2
w_c2:
  %15 = load i32, i32* %var_3, align 4
  %16 = load i32, i32* %var_4, align 4
  %17 = icmp slt i32 %15, %16
  br i1 %17, label %and_next_3, label %w_n2
and_next_3:
  %18 = load i32*, i32** %arr_0, align 4
  %19 = load i32, i32* %var_4, align 4
  %20 = getelementptr i32, i32* %18, i32 %19
  %21 = load i32, i32* %20, align 4
  %22 = load i32, i32* %var_5, align 4
  %23 = sub i32 %22, 1
  %24 = icmp sgt i32 %21, %23
  br i1 %24, label %w_b2, label %w_n2
w_b2:
  %25 = load i32, i32* %var_4, align 4
  %26 = load i32, i32* %var_4, align 4
  %27 = sub i32 %26, 1
  store i32 %27, i32* %var_4, align 4
  br label %w_c2
w_n2:
  %28 = load i32, i32* %var_3, align 4
  %29 = load i32, i32* %var_4, align 4
  %30 = icmp slt i32 %28, %29
  br i1 %30, label %if_t4, label %if_n4
if_t4:
  %31 = load i32*, i32** %arr_0, align 4
  %32 = load i32, i32* %var_3, align 4
  %33 = getelementptr i32, i32* %31, i32 %32
  %34 = load i32, i32* %33, align 4
  %35 = load i32*, i32** %arr_0, align 4
  %36 = load i32, i32* %var_4, align 4
  %37 = getelementptr i32, i32* %35, i32 %36
  %38 = load i32, i32* %37, align 4
  store i32 %38, i32* %33, align 4
  %39 = load i32, i32* %var_3, align 4
  %40 = load i32, i32* %var_3, align 4
  %41 = add i32 %40, 1
  store i32 %41, i32* %var_3, align 4
  br label %if_n4
if_n4:
  br label %w_c5
w_c5:
  %42 = load i32, i32* %var_3, align 4
  %43 = load i32, i32* %var_4, align 4
  %44 = icmp slt i32 %42, %43
  br i1 %44, label %and_next_6, label %w_n5
and_next_6:
  %45 = load i32*, i32** %arr_0, align 4
  %46 = load i32, i32* %var_3, align 4
  %47 = getelementptr i32, i32* %45, i32 %46
  %48 = load i32, i32* %47, align 4
  %49 = load i32, i32* %var_5, align 4
  %50 = icmp slt i32 %48, %49
  br i1 %50, label %w_b5, label %w_n5
w_b5:
  %51 = load i32, i32* %var_3, align 4
  %52 = load i32, i32* %var_3, align 4
  %53 = add i32 %52, 1
  store i32 %53, i32* %var_3, align 4
  br label %w_c5
w_n5:
  %54 = load i32, i32* %var_3, align 4
  %55 = load i32, i32* %var_4, align 4
  %56 = icmp slt i32 %54, %55
  br i1 %56, label %if_t7, label %if_n7
if_t7:
  %57 = load i32*, i32** %arr_0, align 4
  %58 = load i32, i32* %var_4, align 4
  %59 = getelementptr i32, i32* %57, i32 %58
  %60 = load i32, i32* %59, align 4
  %61 = load i32*, i32** %arr_0, align 4
  %62 = load i32, i32* %var_3, align 4
  %63 = getelementptr i32, i32* %61, i32 %62
  %64 = load i32, i32* %63, align 4
  store i32 %64, i32* %59, align 4
  %65 = load i32, i32* %var_4, align 4
  %66 = load i32, i32* %var_4, align 4
  %67 = sub i32 %66, 1
  store i32 %67, i32* %var_4, align 4
  br label %if_n7
if_n7:
  br label %w_c1
w_n1:
  %68 = load i32*, i32** %arr_0, align 4
  %69 = load i32, i32* %var_3, align 4
  %70 = getelementptr i32, i32* %68, i32 %69
  %71 = load i32, i32* %70, align 4
  %72 = load i32, i32* %var_5, align 4
  store i32 %72, i32* %70, align 4
  %var_6 = alloca i32, align 4
  %73 = load i32, i32* %var_6, align 4
  %74 = load i32, i32* %var_3, align 4
  %75 = sub i32 %74, 1
  store i32 %75, i32* %var_6, align 4
  %76 = load i32, i32* %var_6, align 4
  %77 = load i32*, i32** %arr_0, align 4
  %78 = load i32, i32* %low_1, align 4
  %79 = load i32, i32* %var_6, align 4
  %80 = call i32 @QuickSort(i32* %77, i32 %78, i32 %79)
  store i32 %80, i32* %var_6, align 4
  %81 = load i32, i32* %var_6, align 4
  %82 = load i32, i32* %var_3, align 4
  %83 = add i32 %82, 1
  store i32 %83, i32* %var_6, align 4
  %84 = load i32, i32* %var_6, align 4
  %85 = load i32*, i32** %arr_0, align 4
  %86 = load i32, i32* %var_6, align 4
  %87 = load i32, i32* %high_2, align 4
  %88 = call i32 @QuickSort(i32* %85, i32 %86, i32 %87)
  store i32 %88, i32* %var_6, align 4
  br label %if_n0
if_n0:
  ret i32 0
}

define i32 @main() {
entry:
  %0 = load i32, i32* @n, align 4
  store i32 10, i32* @n, align 4
  %var_7 = alloca [10 x i32], align 4
  %1 = getelementptr [10 x i32], [10 x i32]* %var_7, i32 0, i32 0
  %2 = load i32, i32* %1, align 4
  store i32 4, i32* %1, align 4
  %3 = getelementptr [10 x i32], [10 x i32]* %var_7, i32 0, i32 1
  %4 = load i32, i32* %3, align 4
  store i32 3, i32* %3, align 4
  %5 = getelementptr [10 x i32], [10 x i32]* %var_7, i32 0, i32 2
  %6 = load i32, i32* %5, align 4
  store i32 9, i32* %5, align 4
  %7 = getelementptr [10 x i32], [10 x i32]* %var_7, i32 0, i32 3
  %8 = load i32, i32* %7, align 4
  store i32 2, i32* %7, align 4
  %9 = getelementptr [10 x i32], [10 x i32]* %var_7, i32 0, i32 4
  %10 = load i32, i32* %9, align 4
  store i32 0, i32* %9, align 4
  %11 = getelementptr [10 x i32], [10 x i32]* %var_7, i32 0, i32 5
  %12 = load i32, i32* %11, align 4
  store i32 1, i32* %11, align 4
  %13 = getelementptr [10 x i32], [10 x i32]* %var_7, i32 0, i32 6
  %14 = load i32, i32* %13, align 4
  store i32 6, i32* %13, align 4
  %15 = getelementptr [10 x i32], [10 x i32]* %var_7, i32 0, i32 7
  %16 = load i32, i32* %15, align 4
  store i32 5, i32* %15, align 4
  %17 = getelementptr [10 x i32], [10 x i32]* %var_7, i32 0, i32 8
  %18 = load i32, i32* %17, align 4
  store i32 7, i32* %17, align 4
  %19 = getelementptr [10 x i32], [10 x i32]* %var_7, i32 0, i32 9
  %20 = load i32, i32* %19, align 4
  store i32 8, i32* %19, align 4
  %var_8 = alloca i32, align 4
  %21 = load i32, i32* %var_8, align 4
  store i32 0, i32* %var_8, align 4
  %var_9 = alloca i32, align 4
  %22 = load i32, i32* %var_9, align 4
  store i32 9, i32* %var_9, align 4
  %23 = load i32, i32* %var_8, align 4
  %24 = getelementptr [10 x i32], [10 x i32]* %var_7, i32 0, i32 0
  %25 = load i32, i32* %var_8, align 4
  %26 = load i32, i32* %var_9, align 4
  %27 = call i32 @QuickSort(i32* %24, i32 %25, i32 %26)
  store i32 %27, i32* %var_8, align 4
  br label %w_c0
w_c0:
  %28 = load i32, i32* %var_8, align 4
  %29 = load i32, i32* @n, align 4
  %30 = icmp slt i32 %28, %29
  br i1 %30, label %w_b0, label %w_n0
w_b0:
  %var_10 = alloca i32, align 4
  %31 = load i32, i32* %var_10, align 4
  %32 = load i32, i32* %var_8, align 4
  %33 = getelementptr [10 x i32], [10 x i32]* %var_7, i32 0, i32 %32
  %34 = load i32, i32* %33, align 4
  store i32 %34, i32* %var_10, align 4
  %35 = load i32, i32* %var_10, align 4
  call void @putint(i32 %35)
  %36 = load i32, i32* %var_10, align 4
  store i32 10, i32* %var_10, align 4
  %37 = load i32, i32* %var_10, align 4
  call void @putch(i32 %37)
  %38 = load i32, i32* %var_8, align 4
  %39 = load i32, i32* %var_8, align 4
  %40 = add i32 %39, 1
  store i32 %40, i32* %var_8, align 4
  br label %w_c0
w_n0:
  ret i32 0
}

declare void @putint(i32)

declare void @putch(i32)

