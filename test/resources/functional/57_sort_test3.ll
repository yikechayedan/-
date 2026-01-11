; ModuleID = 'moudle'
source_filename = "moudle"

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
  %i_3 = alloca i32, align 4
  %3 = load i32, i32* %low_1, align 4
  store i32 %3, i32* %i_3, align 4
  %j_4 = alloca i32, align 4
  %4 = load i32, i32* %high_2, align 4
  store i32 %4, i32* %j_4, align 4
  %k_5 = alloca i32, align 4
  %5 = load i32*, i32** %arr_0, align 4
  %6 = load i32, i32* %low_1, align 4
  %7 = getelementptr i32, i32* %5, i32 %6
  %8 = load i32, i32* %7, align 4
  store i32 %8, i32* %k_5, align 4
  br label %w_c1
w_c1:
  %9 = load i32, i32* %i_3, align 4
  %10 = load i32, i32* %j_4, align 4
  %11 = icmp slt i32 %9, %10
  br i1 %11, label %w_b1, label %w_n1
w_b1:
  br label %w_c2
w_c2:
  %12 = load i32, i32* %i_3, align 4
  %13 = load i32, i32* %j_4, align 4
  %14 = icmp slt i32 %12, %13
  br i1 %14, label %and_next_3, label %w_n2
and_next_3:
  %15 = load i32*, i32** %arr_0, align 4
  %16 = load i32, i32* %j_4, align 4
  %17 = getelementptr i32, i32* %15, i32 %16
  %18 = load i32, i32* %17, align 4
  %19 = load i32, i32* %k_5, align 4
  %20 = sub i32 %19, 1
  %21 = icmp sgt i32 %18, %20
  br i1 %21, label %w_b2, label %w_n2
w_b2:
  %22 = load i32, i32* %j_4, align 4
  %23 = sub i32 %22, 1
  store i32 %23, i32* %j_4, align 4
  br label %w_c2
w_n2:
  %24 = load i32, i32* %i_3, align 4
  %25 = load i32, i32* %j_4, align 4
  %26 = icmp slt i32 %24, %25
  br i1 %26, label %if_t4, label %if_n4
if_t4:
  %27 = load i32*, i32** %arr_0, align 4
  %28 = load i32, i32* %i_3, align 4
  %29 = getelementptr i32, i32* %27, i32 %28
  %30 = load i32*, i32** %arr_0, align 4
  %31 = load i32, i32* %j_4, align 4
  %32 = getelementptr i32, i32* %30, i32 %31
  %33 = load i32, i32* %32, align 4
  store i32 %33, i32* %29, align 4
  %34 = load i32, i32* %i_3, align 4
  %35 = add i32 %34, 1
  store i32 %35, i32* %i_3, align 4
  br label %if_n4
if_n4:
  br label %w_c5
w_c5:
  %36 = load i32, i32* %i_3, align 4
  %37 = load i32, i32* %j_4, align 4
  %38 = icmp slt i32 %36, %37
  br i1 %38, label %and_next_6, label %w_n5
and_next_6:
  %39 = load i32*, i32** %arr_0, align 4
  %40 = load i32, i32* %i_3, align 4
  %41 = getelementptr i32, i32* %39, i32 %40
  %42 = load i32, i32* %41, align 4
  %43 = load i32, i32* %k_5, align 4
  %44 = icmp slt i32 %42, %43
  br i1 %44, label %w_b5, label %w_n5
w_b5:
  %45 = load i32, i32* %i_3, align 4
  %46 = add i32 %45, 1
  store i32 %46, i32* %i_3, align 4
  br label %w_c5
w_n5:
  %47 = load i32, i32* %i_3, align 4
  %48 = load i32, i32* %j_4, align 4
  %49 = icmp slt i32 %47, %48
  br i1 %49, label %if_t7, label %if_n7
if_t7:
  %50 = load i32*, i32** %arr_0, align 4
  %51 = load i32, i32* %j_4, align 4
  %52 = getelementptr i32, i32* %50, i32 %51
  %53 = load i32*, i32** %arr_0, align 4
  %54 = load i32, i32* %i_3, align 4
  %55 = getelementptr i32, i32* %53, i32 %54
  %56 = load i32, i32* %55, align 4
  store i32 %56, i32* %52, align 4
  %57 = load i32, i32* %j_4, align 4
  %58 = sub i32 %57, 1
  store i32 %58, i32* %j_4, align 4
  br label %if_n7
if_n7:
  br label %w_c1
w_n1:
  %59 = load i32*, i32** %arr_0, align 4
  %60 = load i32, i32* %i_3, align 4
  %61 = getelementptr i32, i32* %59, i32 %60
  %62 = load i32, i32* %k_5, align 4
  store i32 %62, i32* %61, align 4
  %tmp_6 = alloca i32, align 4
  %63 = load i32, i32* %i_3, align 4
  %64 = sub i32 %63, 1
  store i32 %64, i32* %tmp_6, align 4
  %65 = load i32*, i32** %arr_0, align 4
  %66 = load i32, i32* %low_1, align 4
  %67 = load i32, i32* %tmp_6, align 4
  %68 = call i32 @QuickSort(i32* %65, i32 %66, i32 %67)
  store i32 %68, i32* %tmp_6, align 4
  %69 = load i32, i32* %i_3, align 4
  %70 = add i32 %69, 1
  store i32 %70, i32* %tmp_6, align 4
  %71 = load i32*, i32** %arr_0, align 4
  %72 = load i32, i32* %tmp_6, align 4
  %73 = load i32, i32* %high_2, align 4
  %74 = call i32 @QuickSort(i32* %71, i32 %72, i32 %73)
  store i32 %74, i32* %tmp_6, align 4
  br label %if_n0
if_n0:
  ret i32 0
}

define i32 @main() {
entry:
  store i32 10, i32* @n, align 4
  %a_7 = alloca [10 x i32], align 4
  %0 = getelementptr [10 x i32], [10 x i32]* %a_7, i32 0, i32 0
  store i32 4, i32* %0, align 4
  %1 = getelementptr [10 x i32], [10 x i32]* %a_7, i32 0, i32 1
  store i32 3, i32* %1, align 4
  %2 = getelementptr [10 x i32], [10 x i32]* %a_7, i32 0, i32 2
  store i32 9, i32* %2, align 4
  %3 = getelementptr [10 x i32], [10 x i32]* %a_7, i32 0, i32 3
  store i32 2, i32* %3, align 4
  %4 = getelementptr [10 x i32], [10 x i32]* %a_7, i32 0, i32 4
  store i32 0, i32* %4, align 4
  %5 = getelementptr [10 x i32], [10 x i32]* %a_7, i32 0, i32 5
  store i32 1, i32* %5, align 4
  %6 = getelementptr [10 x i32], [10 x i32]* %a_7, i32 0, i32 6
  store i32 6, i32* %6, align 4
  %7 = getelementptr [10 x i32], [10 x i32]* %a_7, i32 0, i32 7
  store i32 5, i32* %7, align 4
  %8 = getelementptr [10 x i32], [10 x i32]* %a_7, i32 0, i32 8
  store i32 7, i32* %8, align 4
  %9 = getelementptr [10 x i32], [10 x i32]* %a_7, i32 0, i32 9
  store i32 8, i32* %9, align 4
  %i_8 = alloca i32, align 4
  store i32 0, i32* %i_8, align 4
  %tmp_9 = alloca i32, align 4
  store i32 9, i32* %tmp_9, align 4
  %10 = getelementptr [10 x i32], [10 x i32]* %a_7, i32 0, i32 0
  %11 = load i32, i32* %i_8, align 4
  %12 = load i32, i32* %tmp_9, align 4
  %13 = call i32 @QuickSort(i32* %10, i32 %11, i32 %12)
  store i32 %13, i32* %i_8, align 4
  br label %w_c0
w_c0:
  %14 = load i32, i32* %i_8, align 4
  %15 = load i32, i32* @n, align 4
  %16 = icmp slt i32 %14, %15
  br i1 %16, label %w_b0, label %w_n0
w_b0:
  %tmp_10 = alloca i32, align 4
  %17 = load i32, i32* %i_8, align 4
  %18 = getelementptr [10 x i32], [10 x i32]* %a_7, i32 0, i32 %17
  %19 = load i32, i32* %18, align 4
  store i32 %19, i32* %tmp_10, align 4
  %20 = load i32, i32* %tmp_10, align 4
  call void @putint(i32 %20)
  store i32 10, i32* %tmp_10, align 4
  %21 = load i32, i32* %tmp_10, align 4
  call void @putch(i32 %21)
  %22 = load i32, i32* %i_8, align 4
  %23 = add i32 %22, 1
  store i32 %23, i32* %i_8, align 4
  br label %w_c0
w_n0:
  ret i32 0
}

declare void @putint(i32)

declare void @putch(i32)

