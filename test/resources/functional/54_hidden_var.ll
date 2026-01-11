; ModuleID = 'moudle'
source_filename = "moudle"

@b = global i32 5, align 4
@c = global [4 x i32] [i32 6, i32 7, i32 8, i32 9], align 4

define i32 @main() {
entry:
  %a_0 = alloca i32, align 4
  store i32 1, i32* %a_0, align 4
  %a_1 = alloca i32, align 4
  store i32 2, i32* %a_1, align 4
  store i32 3, i32* %a_1, align 4
  %0 = load i32, i32* %a_1, align 4
  call void @putint(i32 %0)
  %1 = load i32, i32* %a_1, align 4
  call void @putint(i32 %1)
  %2 = load i32, i32* %a_0, align 4
  call void @putint(i32 %2)
  call void @putch(i32 10)
  br label %w_c0
w_c0:
  %3 = load i32, i32* %a_0, align 4
  %4 = icmp slt i32 %3, 5
  br i1 %4, label %w_b0, label %w_n0
w_b0:
  %a_2 = alloca i32, align 4
  store i32 0, i32* %a_2, align 4
  %5 = load i32, i32* %a_2, align 4
  %6 = add i32 %5, 1
  store i32 %6, i32* %a_2, align 4
  %7 = load i32, i32* %a_2, align 4
  %8 = icmp ne i32 %7, 0
  br i1 %8, label %if_t1, label %if_n1
if_t1:
  br label %w_n0
if_n1:
  br label %w_c0
w_n0:
  %9 = load i32, i32* %a_0, align 4
  call void @putint(i32 %9)
  call void @putch(i32 10)
  %10 = getelementptr [4 x i32], [4 x i32]* @c, i32 0, i32 2
  store i32 1, i32* %10, align 4
  %c_3 = alloca [2 x [8 x i32]], align 4
  %11 = getelementptr [2 x [8 x i32]], [2 x [8 x i32]]* %c_3, i32 0, i32 0, i32 0
  store i32 0, i32* %11, align 4
  %12 = getelementptr [2 x [8 x i32]], [2 x [8 x i32]]* %c_3, i32 0, i32 0, i32 1
  store i32 9, i32* %12, align 4
  %13 = getelementptr [2 x [8 x i32]], [2 x [8 x i32]]* %c_3, i32 0, i32 0, i32 2
  store i32 0, i32* %13, align 4
  %14 = getelementptr [2 x [8 x i32]], [2 x [8 x i32]]* %c_3, i32 0, i32 0, i32 3
  store i32 0, i32* %14, align 4
  %15 = getelementptr [2 x [8 x i32]], [2 x [8 x i32]]* %c_3, i32 0, i32 0, i32 4
  store i32 0, i32* %15, align 4
  %16 = getelementptr [2 x [8 x i32]], [2 x [8 x i32]]* %c_3, i32 0, i32 0, i32 5
  store i32 0, i32* %16, align 4
  %17 = getelementptr [2 x [8 x i32]], [2 x [8 x i32]]* %c_3, i32 0, i32 0, i32 6
  store i32 0, i32* %17, align 4
  %18 = getelementptr [2 x [8 x i32]], [2 x [8 x i32]]* %c_3, i32 0, i32 0, i32 7
  store i32 0, i32* %18, align 4
  %19 = getelementptr [2 x [8 x i32]], [2 x [8 x i32]]* %c_3, i32 0, i32 1, i32 0
  store i32 8, i32* %19, align 4
  %20 = getelementptr [2 x [8 x i32]], [2 x [8 x i32]]* %c_3, i32 0, i32 1, i32 1
  store i32 3, i32* %20, align 4
  %21 = getelementptr [2 x [8 x i32]], [2 x [8 x i32]]* %c_3, i32 0, i32 1, i32 2
  store i32 0, i32* %21, align 4
  %22 = getelementptr [2 x [8 x i32]], [2 x [8 x i32]]* %c_3, i32 0, i32 1, i32 3
  store i32 0, i32* %22, align 4
  %23 = getelementptr [2 x [8 x i32]], [2 x [8 x i32]]* %c_3, i32 0, i32 1, i32 4
  store i32 0, i32* %23, align 4
  %24 = getelementptr [2 x [8 x i32]], [2 x [8 x i32]]* %c_3, i32 0, i32 1, i32 5
  store i32 0, i32* %24, align 4
  %25 = getelementptr [2 x [8 x i32]], [2 x [8 x i32]]* %c_3, i32 0, i32 1, i32 6
  store i32 0, i32* %25, align 4
  %26 = getelementptr [2 x [8 x i32]], [2 x [8 x i32]]* %c_3, i32 0, i32 1, i32 7
  store i32 0, i32* %26, align 4
  %b_4 = alloca i32, align 4
  store i32 2, i32* %b_4, align 4
  %27 = getelementptr [4 x i32], [4 x i32]* @c, i32 0, i32 2
  %28 = load i32, i32* %27, align 4
  %29 = icmp ne i32 %28, 0
  br i1 %29, label %if_t2, label %if_n2
if_t2:
  %c_5 = alloca [7 x [1 x [5 x i32]]], align 4
  %30 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 0, i32 0, i32 0
  store i32 0, i32* %30, align 4
  %31 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 0, i32 0, i32 1
  store i32 0, i32* %31, align 4
  %32 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 0, i32 0, i32 2
  store i32 0, i32* %32, align 4
  %33 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 0, i32 0, i32 3
  store i32 0, i32* %33, align 4
  %34 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 0, i32 0, i32 4
  store i32 0, i32* %34, align 4
  %35 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 1, i32 0, i32 0
  store i32 0, i32* %35, align 4
  %36 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 1, i32 0, i32 1
  store i32 0, i32* %36, align 4
  %37 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 1, i32 0, i32 2
  store i32 0, i32* %37, align 4
  %38 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 1, i32 0, i32 3
  store i32 0, i32* %38, align 4
  %39 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 1, i32 0, i32 4
  store i32 0, i32* %39, align 4
  %40 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 2, i32 0, i32 0
  store i32 2, i32* %40, align 4
  %41 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 2, i32 0, i32 1
  store i32 1, i32* %41, align 4
  %42 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 2, i32 0, i32 2
  store i32 8, i32* %42, align 4
  %43 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 2, i32 0, i32 3
  store i32 0, i32* %43, align 4
  %44 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 2, i32 0, i32 4
  store i32 0, i32* %44, align 4
  %45 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 3, i32 0, i32 0
  store i32 0, i32* %45, align 4
  %46 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 3, i32 0, i32 1
  store i32 0, i32* %46, align 4
  %47 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 3, i32 0, i32 2
  store i32 0, i32* %47, align 4
  %48 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 3, i32 0, i32 3
  store i32 0, i32* %48, align 4
  %49 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 3, i32 0, i32 4
  store i32 0, i32* %49, align 4
  %50 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 4, i32 0, i32 0
  store i32 0, i32* %50, align 4
  %51 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 4, i32 0, i32 1
  store i32 0, i32* %51, align 4
  %52 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 4, i32 0, i32 2
  store i32 0, i32* %52, align 4
  %53 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 4, i32 0, i32 3
  store i32 0, i32* %53, align 4
  %54 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 4, i32 0, i32 4
  store i32 0, i32* %54, align 4
  %55 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 5, i32 0, i32 0
  store i32 0, i32* %55, align 4
  %56 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 5, i32 0, i32 1
  store i32 0, i32* %56, align 4
  %57 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 5, i32 0, i32 2
  store i32 0, i32* %57, align 4
  %58 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 5, i32 0, i32 3
  store i32 0, i32* %58, align 4
  %59 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 5, i32 0, i32 4
  store i32 0, i32* %59, align 4
  %60 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 6, i32 0, i32 0
  store i32 0, i32* %60, align 4
  %61 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 6, i32 0, i32 1
  store i32 0, i32* %61, align 4
  %62 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 6, i32 0, i32 2
  store i32 0, i32* %62, align 4
  %63 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 6, i32 0, i32 3
  store i32 0, i32* %63, align 4
  %64 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 6, i32 0, i32 4
  store i32 0, i32* %64, align 4
  %65 = load i32, i32* %b_4, align 4
  %66 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 %65, i32 0, i32 0
  %67 = load i32, i32* %66, align 4
  call void @putint(i32 %67)
  %68 = load i32, i32* %b_4, align 4
  %69 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 %68, i32 0, i32 1
  %70 = load i32, i32* %69, align 4
  call void @putint(i32 %70)
  %71 = load i32, i32* %b_4, align 4
  %72 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c_5, i32 0, i32 %71, i32 0, i32 2
  %73 = load i32, i32* %72, align 4
  call void @putint(i32 %73)
  br label %if_n2
if_n2:
  call void @putch(i32 10)
  %74 = load i32, i32* @b, align 4
  call void @putint(i32 %74)
  call void @putch(i32 10)
  %75 = getelementptr [4 x i32], [4 x i32]* @c, i32 0, i32 0
  %76 = load i32, i32* %75, align 4
  call void @putint(i32 %76)
  %77 = getelementptr [4 x i32], [4 x i32]* @c, i32 0, i32 1
  %78 = load i32, i32* %77, align 4
  call void @putint(i32 %78)
  %79 = getelementptr [4 x i32], [4 x i32]* @c, i32 0, i32 2
  %80 = load i32, i32* %79, align 4
  call void @putint(i32 %80)
  %81 = getelementptr [4 x i32], [4 x i32]* @c, i32 0, i32 3
  %82 = load i32, i32* %81, align 4
  call void @putint(i32 %82)
  call void @putch(i32 10)
  ret i32 0
}

declare void @putint(i32)

declare void @putch(i32)

