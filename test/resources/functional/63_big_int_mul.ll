; ModuleID = 'moudle'
source_filename = "moudle"

@len = global i32 20, align 4

define i32 @main() {
entry:
  %i_0 = alloca i32, align 4
  %j_1 = alloca i32, align 4
  %t_2 = alloca i32, align 4
  %n_3 = alloca i32, align 4
  %temp_4 = alloca i32, align 4
  %mult1_5 = alloca [0 x i32], align 4
  %0 = getelementptr [0 x i32], [0 x i32]* %mult1_5, i32 0, i32 0
  store i32 1, i32* %0, align 4
  %1 = getelementptr [0 x i32], [0 x i32]* %mult1_5, i32 0, i32 1
  store i32 2, i32* %1, align 4
  %2 = getelementptr [0 x i32], [0 x i32]* %mult1_5, i32 0, i32 2
  store i32 3, i32* %2, align 4
  %3 = getelementptr [0 x i32], [0 x i32]* %mult1_5, i32 0, i32 3
  store i32 4, i32* %3, align 4
  %4 = getelementptr [0 x i32], [0 x i32]* %mult1_5, i32 0, i32 4
  store i32 5, i32* %4, align 4
  %5 = getelementptr [0 x i32], [0 x i32]* %mult1_5, i32 0, i32 5
  store i32 6, i32* %5, align 4
  %6 = getelementptr [0 x i32], [0 x i32]* %mult1_5, i32 0, i32 6
  store i32 7, i32* %6, align 4
  %7 = getelementptr [0 x i32], [0 x i32]* %mult1_5, i32 0, i32 7
  store i32 8, i32* %7, align 4
  %8 = getelementptr [0 x i32], [0 x i32]* %mult1_5, i32 0, i32 8
  store i32 9, i32* %8, align 4
  %9 = getelementptr [0 x i32], [0 x i32]* %mult1_5, i32 0, i32 9
  store i32 0, i32* %9, align 4
  %10 = getelementptr [0 x i32], [0 x i32]* %mult1_5, i32 0, i32 10
  store i32 1, i32* %10, align 4
  %11 = getelementptr [0 x i32], [0 x i32]* %mult1_5, i32 0, i32 11
  store i32 2, i32* %11, align 4
  %12 = getelementptr [0 x i32], [0 x i32]* %mult1_5, i32 0, i32 12
  store i32 3, i32* %12, align 4
  %13 = getelementptr [0 x i32], [0 x i32]* %mult1_5, i32 0, i32 13
  store i32 4, i32* %13, align 4
  %14 = getelementptr [0 x i32], [0 x i32]* %mult1_5, i32 0, i32 14
  store i32 5, i32* %14, align 4
  %15 = getelementptr [0 x i32], [0 x i32]* %mult1_5, i32 0, i32 15
  store i32 6, i32* %15, align 4
  %16 = getelementptr [0 x i32], [0 x i32]* %mult1_5, i32 0, i32 16
  store i32 7, i32* %16, align 4
  %17 = getelementptr [0 x i32], [0 x i32]* %mult1_5, i32 0, i32 17
  store i32 8, i32* %17, align 4
  %18 = getelementptr [0 x i32], [0 x i32]* %mult1_5, i32 0, i32 18
  store i32 9, i32* %18, align 4
  %19 = getelementptr [0 x i32], [0 x i32]* %mult1_5, i32 0, i32 19
  store i32 0, i32* %19, align 4
  %mult2_6 = alloca [0 x i32], align 4
  %20 = getelementptr [0 x i32], [0 x i32]* %mult2_6, i32 0, i32 0
  store i32 2, i32* %20, align 4
  %21 = getelementptr [0 x i32], [0 x i32]* %mult2_6, i32 0, i32 1
  store i32 3, i32* %21, align 4
  %22 = getelementptr [0 x i32], [0 x i32]* %mult2_6, i32 0, i32 2
  store i32 4, i32* %22, align 4
  %23 = getelementptr [0 x i32], [0 x i32]* %mult2_6, i32 0, i32 3
  store i32 2, i32* %23, align 4
  %24 = getelementptr [0 x i32], [0 x i32]* %mult2_6, i32 0, i32 4
  store i32 5, i32* %24, align 4
  %25 = getelementptr [0 x i32], [0 x i32]* %mult2_6, i32 0, i32 5
  store i32 7, i32* %25, align 4
  %26 = getelementptr [0 x i32], [0 x i32]* %mult2_6, i32 0, i32 6
  store i32 9, i32* %26, align 4
  %27 = getelementptr [0 x i32], [0 x i32]* %mult2_6, i32 0, i32 7
  store i32 9, i32* %27, align 4
  %28 = getelementptr [0 x i32], [0 x i32]* %mult2_6, i32 0, i32 8
  store i32 0, i32* %28, align 4
  %29 = getelementptr [0 x i32], [0 x i32]* %mult2_6, i32 0, i32 9
  store i32 1, i32* %29, align 4
  %30 = getelementptr [0 x i32], [0 x i32]* %mult2_6, i32 0, i32 10
  store i32 9, i32* %30, align 4
  %31 = getelementptr [0 x i32], [0 x i32]* %mult2_6, i32 0, i32 11
  store i32 8, i32* %31, align 4
  %32 = getelementptr [0 x i32], [0 x i32]* %mult2_6, i32 0, i32 12
  store i32 7, i32* %32, align 4
  %33 = getelementptr [0 x i32], [0 x i32]* %mult2_6, i32 0, i32 13
  store i32 6, i32* %33, align 4
  %34 = getelementptr [0 x i32], [0 x i32]* %mult2_6, i32 0, i32 14
  store i32 4, i32* %34, align 4
  %35 = getelementptr [0 x i32], [0 x i32]* %mult2_6, i32 0, i32 15
  store i32 3, i32* %35, align 4
  %36 = getelementptr [0 x i32], [0 x i32]* %mult2_6, i32 0, i32 16
  store i32 2, i32* %36, align 4
  %37 = getelementptr [0 x i32], [0 x i32]* %mult2_6, i32 0, i32 17
  store i32 1, i32* %37, align 4
  %38 = getelementptr [0 x i32], [0 x i32]* %mult2_6, i32 0, i32 18
  store i32 2, i32* %38, align 4
  %39 = getelementptr [0 x i32], [0 x i32]* %mult2_6, i32 0, i32 19
  store i32 2, i32* %39, align 4
  %len1_7 = alloca i32, align 4
  %40 = load i32, i32* @len, align 4
  store i32 %40, i32* %len1_7, align 4
  %len2_8 = alloca i32, align 4
  %41 = load i32, i32* @len, align 4
  store i32 %41, i32* %len2_8, align 4
  %c1_9 = alloca [5 x i32], align 4
  %c2_10 = alloca [5 x i32], align 4
  %result_11 = alloca [0 x i32], align 4
  store i32 0, i32* %i_0, align 4
  br label %w_c0
w_c0:
  %42 = load i32, i32* %i_0, align 4
  %43 = load i32, i32* %len1_7, align 4
  %44 = icmp slt i32 %42, %43
  br i1 %44, label %w_b0, label %w_n0
w_b0:
  %45 = load i32, i32* %i_0, align 4
  %46 = getelementptr [5 x i32], [5 x i32]* %c1_9, i32 0, i32 %45
  %47 = load i32, i32* %i_0, align 4
  %48 = getelementptr [0 x i32], [0 x i32]* %mult1_5, i32 0, i32 %47
  %49 = load i32, i32* %48, align 4
  store i32 %49, i32* %46, align 4
  %50 = load i32, i32* %i_0, align 4
  %51 = add i32 %50, 1
  store i32 %51, i32* %i_0, align 4
  br label %w_c0
w_n0:
  store i32 0, i32* %i_0, align 4
  br label %w_c1
w_c1:
  %52 = load i32, i32* %i_0, align 4
  %53 = load i32, i32* %len2_8, align 4
  %54 = icmp slt i32 %52, %53
  br i1 %54, label %w_b1, label %w_n1
w_b1:
  %55 = load i32, i32* %i_0, align 4
  %56 = getelementptr [5 x i32], [5 x i32]* %c2_10, i32 0, i32 %55
  %57 = load i32, i32* %i_0, align 4
  %58 = getelementptr [0 x i32], [0 x i32]* %mult2_6, i32 0, i32 %57
  %59 = load i32, i32* %58, align 4
  store i32 %59, i32* %56, align 4
  %60 = load i32, i32* %i_0, align 4
  %61 = add i32 %60, 1
  store i32 %61, i32* %i_0, align 4
  br label %w_c1
w_n1:
  %62 = load i32, i32* %len1_7, align 4
  %63 = load i32, i32* %len2_8, align 4
  %64 = add i32 %62, %63
  %65 = sub i32 %64, 1
  store i32 %65, i32* %n_3, align 4
  store i32 0, i32* %i_0, align 4
  br label %w_c2
w_c2:
  %66 = load i32, i32* %i_0, align 4
  %67 = load i32, i32* %n_3, align 4
  %68 = icmp sle i32 %66, %67
  br i1 %68, label %w_b2, label %w_n2
w_b2:
  %69 = load i32, i32* %i_0, align 4
  %70 = getelementptr [0 x i32], [0 x i32]* %result_11, i32 0, i32 %69
  store i32 0, i32* %70, align 4
  %71 = load i32, i32* %i_0, align 4
  %72 = add i32 %71, 1
  store i32 %72, i32* %i_0, align 4
  br label %w_c2
w_n2:
  store i32 0, i32* %temp_4, align 4
  %73 = load i32, i32* %len2_8, align 4
  %74 = sub i32 %73, 1
  store i32 %74, i32* %i_0, align 4
  br label %w_c3
w_c3:
  %75 = load i32, i32* %i_0, align 4
  %76 = sub i32 0, 1
  %77 = icmp sgt i32 %75, %76
  br i1 %77, label %w_b3, label %w_n3
w_b3:
  %78 = load i32, i32* %i_0, align 4
  %79 = getelementptr [5 x i32], [5 x i32]* %c2_10, i32 0, i32 %78
  %80 = load i32, i32* %79, align 4
  store i32 %80, i32* %t_2, align 4
  %81 = load i32, i32* %len1_7, align 4
  %82 = sub i32 %81, 1
  store i32 %82, i32* %j_1, align 4
  br label %w_c4
w_c4:
  %83 = load i32, i32* %j_1, align 4
  %84 = sub i32 0, 1
  %85 = icmp sgt i32 %83, %84
  br i1 %85, label %w_b4, label %w_n4
w_b4:
  %86 = load i32, i32* %n_3, align 4
  %87 = getelementptr [0 x i32], [0 x i32]* %result_11, i32 0, i32 %86
  %88 = load i32, i32* %87, align 4
  %89 = load i32, i32* %t_2, align 4
  %90 = load i32, i32* %j_1, align 4
  %91 = getelementptr [5 x i32], [5 x i32]* %c1_9, i32 0, i32 %90
  %92 = load i32, i32* %91, align 4
  %93 = mul i32 %89, %92
  %94 = add i32 %88, %93
  store i32 %94, i32* %temp_4, align 4
  %95 = load i32, i32* %temp_4, align 4
  %96 = icmp sge i32 %95, 10
  br i1 %96, label %if_t5, label %if_f5
if_t5:
  %97 = load i32, i32* %n_3, align 4
  %98 = getelementptr [0 x i32], [0 x i32]* %result_11, i32 0, i32 %97
  %99 = load i32, i32* %temp_4, align 4
  store i32 %99, i32* %98, align 4
  %100 = load i32, i32* %n_3, align 4
  %101 = sub i32 %100, 1
  %102 = getelementptr [0 x i32], [0 x i32]* %result_11, i32 0, i32 %101
  %103 = load i32, i32* %n_3, align 4
  %104 = sub i32 %103, 1
  %105 = getelementptr [0 x i32], [0 x i32]* %result_11, i32 0, i32 %104
  %106 = load i32, i32* %105, align 4
  %107 = load i32, i32* %temp_4, align 4
  %108 = sdiv i32 %107, 10
  %109 = add i32 %106, %108
  store i32 %109, i32* %102, align 4
  br label %if_n5
if_f5:
  %110 = load i32, i32* %n_3, align 4
  %111 = getelementptr [0 x i32], [0 x i32]* %result_11, i32 0, i32 %110
  %112 = load i32, i32* %temp_4, align 4
  store i32 %112, i32* %111, align 4
  br label %if_n5
if_n5:
  %113 = load i32, i32* %j_1, align 4
  %114 = sub i32 %113, 1
  store i32 %114, i32* %j_1, align 4
  %115 = load i32, i32* %n_3, align 4
  %116 = sub i32 %115, 1
  store i32 %116, i32* %n_3, align 4
  br label %w_c4
w_n4:
  %117 = load i32, i32* %n_3, align 4
  %118 = load i32, i32* %len1_7, align 4
  %119 = add i32 %117, %118
  %120 = sub i32 %119, 1
  store i32 %120, i32* %n_3, align 4
  %121 = load i32, i32* %i_0, align 4
  %122 = sub i32 %121, 1
  store i32 %122, i32* %i_0, align 4
  br label %w_c3
w_n3:
  %123 = getelementptr [0 x i32], [0 x i32]* %result_11, i32 0, i32 0
  %124 = load i32, i32* %123, align 4
  %125 = icmp ne i32 %124, 0
  br i1 %125, label %if_t6, label %if_n6
if_t6:
  %126 = getelementptr [0 x i32], [0 x i32]* %result_11, i32 0, i32 0
  %127 = load i32, i32* %126, align 4
  call void @putint(i32 %127)
  br label %if_n6
if_n6:
  store i32 1, i32* %i_0, align 4
  br label %w_c7
w_c7:
  %128 = load i32, i32* %i_0, align 4
  %129 = load i32, i32* %len1_7, align 4
  %130 = load i32, i32* %len2_8, align 4
  %131 = add i32 %129, %130
  %132 = sub i32 %131, 1
  %133 = icmp sle i32 %128, %132
  br i1 %133, label %w_b7, label %w_n7
w_b7:
  %134 = load i32, i32* %i_0, align 4
  %135 = getelementptr [0 x i32], [0 x i32]* %result_11, i32 0, i32 %134
  %136 = load i32, i32* %135, align 4
  call void @putint(i32 %136)
  %137 = load i32, i32* %i_0, align 4
  %138 = add i32 %137, 1
  store i32 %138, i32* %i_0, align 4
  br label %w_c7
w_n7:
  ret i32 0
}

declare void @putint(i32)

