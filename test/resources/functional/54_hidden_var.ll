; ModuleID = 'moudle'
source_filename = "moudle"

@b = global i32 5, align 4
@c = global [4 x i32] [i32 6, i32 7, i32 8, i32 9], align 4

define i32 @main() {
entry:
  %a = alloca i32, align 4
  store i32 1, i32* %a, align 4
  %a = alloca i32, align 4
  store i32 2, i32* %a, align 4
  store i32 3, i32* %a, align 4
  %0 = load i32, i32* %a, align 4
  call void @putint(i32 %0)
  %2 = load i32, i32* %a, align 4
  call void @putint(i32 %2)
  %4 = load i32, i32* %a, align 4
  call void @putint(i32 %4)
  call void @putch(i32 10)
  br label %w_c0
w_c0:
  %7 = load i32, i32* %a, align 4
  %8 = icmp slt i32 %7, 5
  br i1 %8, label %w_b0, label %w_n0
w_b0:
  %a = alloca i32, align 4
  store i32 0, i32* %a, align 4
  %9 = load i32, i32* %a, align 4
  %10 = add i32 %9, 1
  store i32 %10, i32* %a, align 4
  %11 = load i32, i32* %a, align 4
  %12 = icmp ne i32 %11, 0
  br i1 %12, label %if_t1, label %if_n1
if_t1:
  br label %w_n0
if_n1:
  br label %w_c0
w_n0:
  %13 = load i32, i32* %a, align 4
  call void @putint(i32 %13)
  call void @putch(i32 10)
  %16 = getelementptr [4 x i32], [4 x i32]* @c, i32 0, i32 2
  store i32 1, i32* %16, align 4
  %c = alloca [2 x [8 x i32]], align 4
  %17 = getelementptr [2 x [8 x i32]], [2 x [8 x i32]]* %c, i32 0, i32 0, i32 0
  store i32 0, i32* %17, align 4
  %18 = getelementptr [2 x [8 x i32]], [2 x [8 x i32]]* %c, i32 0, i32 0, i32 1
  store i32 9, i32* %18, align 4
  %19 = getelementptr [2 x [8 x i32]], [2 x [8 x i32]]* %c, i32 0, i32 0, i32 2
  store i32 0, i32* %19, align 4
  %20 = getelementptr [2 x [8 x i32]], [2 x [8 x i32]]* %c, i32 0, i32 0, i32 3
  store i32 0, i32* %20, align 4
  %21 = getelementptr [2 x [8 x i32]], [2 x [8 x i32]]* %c, i32 0, i32 0, i32 4
  store i32 0, i32* %21, align 4
  %22 = getelementptr [2 x [8 x i32]], [2 x [8 x i32]]* %c, i32 0, i32 0, i32 5
  store i32 0, i32* %22, align 4
  %23 = getelementptr [2 x [8 x i32]], [2 x [8 x i32]]* %c, i32 0, i32 0, i32 6
  store i32 0, i32* %23, align 4
  %24 = getelementptr [2 x [8 x i32]], [2 x [8 x i32]]* %c, i32 0, i32 0, i32 7
  store i32 0, i32* %24, align 4
  %25 = getelementptr [2 x [8 x i32]], [2 x [8 x i32]]* %c, i32 0, i32 1, i32 0
  store i32 8, i32* %25, align 4
  %26 = getelementptr [2 x [8 x i32]], [2 x [8 x i32]]* %c, i32 0, i32 1, i32 1
  store i32 3, i32* %26, align 4
  %27 = getelementptr [2 x [8 x i32]], [2 x [8 x i32]]* %c, i32 0, i32 1, i32 2
  store i32 0, i32* %27, align 4
  %28 = getelementptr [2 x [8 x i32]], [2 x [8 x i32]]* %c, i32 0, i32 1, i32 3
  store i32 0, i32* %28, align 4
  %29 = getelementptr [2 x [8 x i32]], [2 x [8 x i32]]* %c, i32 0, i32 1, i32 4
  store i32 0, i32* %29, align 4
  %30 = getelementptr [2 x [8 x i32]], [2 x [8 x i32]]* %c, i32 0, i32 1, i32 5
  store i32 0, i32* %30, align 4
  %31 = getelementptr [2 x [8 x i32]], [2 x [8 x i32]]* %c, i32 0, i32 1, i32 6
  store i32 0, i32* %31, align 4
  %32 = getelementptr [2 x [8 x i32]], [2 x [8 x i32]]* %c, i32 0, i32 1, i32 7
  store i32 0, i32* %32, align 4
  %b = alloca i32, align 4
  store i32 2, i32* %b, align 4
  %33 = getelementptr [4 x i32], [4 x i32]* @c, i32 0, i32 2
  %34 = load i32, i32* %33, align 4
  %35 = icmp ne i32 %34, 0
  br i1 %35, label %if_t2, label %if_n2
if_t2:
  %c = alloca [7 x [1 x [5 x i32]]], align 4
  %36 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 0, i32 0, i32 0
  store i32 0, i32* %36, align 4
  %37 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 0, i32 0, i32 1
  store i32 0, i32* %37, align 4
  %38 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 0, i32 0, i32 2
  store i32 0, i32* %38, align 4
  %39 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 0, i32 0, i32 3
  store i32 0, i32* %39, align 4
  %40 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 0, i32 0, i32 4
  store i32 0, i32* %40, align 4
  %41 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 1, i32 0, i32 0
  store i32 0, i32* %41, align 4
  %42 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 1, i32 0, i32 1
  store i32 0, i32* %42, align 4
  %43 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 1, i32 0, i32 2
  store i32 0, i32* %43, align 4
  %44 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 1, i32 0, i32 3
  store i32 0, i32* %44, align 4
  %45 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 1, i32 0, i32 4
  store i32 0, i32* %45, align 4
  %46 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 2, i32 0, i32 0
  store i32 2, i32* %46, align 4
  %47 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 2, i32 0, i32 1
  store i32 1, i32* %47, align 4
  %48 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 2, i32 0, i32 2
  store i32 8, i32* %48, align 4
  %49 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 2, i32 0, i32 3
  store i32 0, i32* %49, align 4
  %50 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 2, i32 0, i32 4
  store i32 0, i32* %50, align 4
  %51 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 3, i32 0, i32 0
  store i32 0, i32* %51, align 4
  %52 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 3, i32 0, i32 1
  store i32 0, i32* %52, align 4
  %53 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 3, i32 0, i32 2
  store i32 0, i32* %53, align 4
  %54 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 3, i32 0, i32 3
  store i32 0, i32* %54, align 4
  %55 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 3, i32 0, i32 4
  store i32 0, i32* %55, align 4
  %56 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 4, i32 0, i32 0
  store i32 0, i32* %56, align 4
  %57 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 4, i32 0, i32 1
  store i32 0, i32* %57, align 4
  %58 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 4, i32 0, i32 2
  store i32 0, i32* %58, align 4
  %59 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 4, i32 0, i32 3
  store i32 0, i32* %59, align 4
  %60 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 4, i32 0, i32 4
  store i32 0, i32* %60, align 4
  %61 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 5, i32 0, i32 0
  store i32 0, i32* %61, align 4
  %62 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 5, i32 0, i32 1
  store i32 0, i32* %62, align 4
  %63 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 5, i32 0, i32 2
  store i32 0, i32* %63, align 4
  %64 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 5, i32 0, i32 3
  store i32 0, i32* %64, align 4
  %65 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 5, i32 0, i32 4
  store i32 0, i32* %65, align 4
  %66 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 6, i32 0, i32 0
  store i32 0, i32* %66, align 4
  %67 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 6, i32 0, i32 1
  store i32 0, i32* %67, align 4
  %68 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 6, i32 0, i32 2
  store i32 0, i32* %68, align 4
  %69 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 6, i32 0, i32 3
  store i32 0, i32* %69, align 4
  %70 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 6, i32 0, i32 4
  store i32 0, i32* %70, align 4
  %71 = load i32, i32* %b, align 4
  %72 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 %71, i32 0, i32 0
  %73 = load i32, i32* %72, align 4
  call void @putint(i32 %73)
  %75 = load i32, i32* %b, align 4
  %76 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 %75, i32 0, i32 1
  %77 = load i32, i32* %76, align 4
  call void @putint(i32 %77)
  %79 = load i32, i32* %b, align 4
  %80 = getelementptr [7 x [1 x [5 x i32]]], [7 x [1 x [5 x i32]]]* %c, i32 0, i32 %79, i32 0, i32 2
  %81 = load i32, i32* %80, align 4
  call void @putint(i32 %81)
  br label %if_n2
if_n2:
  call void @putch(i32 10)
  %84 = load i32, i32* @b, align 4
  call void @putint(i32 %84)
  call void @putch(i32 10)
  %87 = getelementptr [4 x i32], [4 x i32]* @c, i32 0, i32 0
  %88 = load i32, i32* %87, align 4
  call void @putint(i32 %88)
  %90 = getelementptr [4 x i32], [4 x i32]* @c, i32 0, i32 1
  %91 = load i32, i32* %90, align 4
  call void @putint(i32 %91)
  %93 = getelementptr [4 x i32], [4 x i32]* @c, i32 0, i32 2
  %94 = load i32, i32* %93, align 4
  call void @putint(i32 %94)
  %96 = getelementptr [4 x i32], [4 x i32]* @c, i32 0, i32 3
  %97 = load i32, i32* %96, align 4
  call void @putint(i32 %97)
  call void @putch(i32 10)
  ret i32 0
}

declare void @putint(i32)

declare void @putch(i32)

