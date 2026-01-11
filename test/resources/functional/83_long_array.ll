; ModuleID = 'moudle'
source_filename = "moudle"

@N = global i32 10000, align 4

define i32 @long_array(i32 %arg0) {
entry:
  %k_0 = alloca i32, align 4
  store i32 %arg0, i32* %k_0, align 4
  %a1_1 = alloca [0 x i32], align 4
  %a2_2 = alloca [0 x i32], align 4
  %a3_3 = alloca [0 x i32], align 4
  %i_4 = alloca i32, align 4
  store i32 0, i32* %i_4, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %i_4, align 4
  %1 = load i32, i32* @N, align 4
  %2 = icmp slt i32 %0, %1
  br i1 %2, label %w_b0, label %w_n0
w_b0:
  %3 = load i32, i32* %i_4, align 4
  %4 = getelementptr [0 x i32], [0 x i32]* %a1_1, i32 0, i32 %3
  %5 = load i32, i32* %i_4, align 4
  %6 = load i32, i32* %i_4, align 4
  %7 = mul i32 %5, %6
  %8 = srem i32 %7, 10
  store i32 %8, i32* %4, align 4
  %9 = load i32, i32* %i_4, align 4
  %10 = add i32 %9, 1
  store i32 %10, i32* %i_4, align 4
  br label %w_c0
w_n0:
  store i32 0, i32* %i_4, align 4
  br label %w_c1
w_c1:
  %11 = load i32, i32* %i_4, align 4
  %12 = load i32, i32* @N, align 4
  %13 = icmp slt i32 %11, %12
  br i1 %13, label %w_b1, label %w_n1
w_b1:
  %14 = load i32, i32* %i_4, align 4
  %15 = getelementptr [0 x i32], [0 x i32]* %a2_2, i32 0, i32 %14
  %16 = load i32, i32* %i_4, align 4
  %17 = getelementptr [0 x i32], [0 x i32]* %a1_1, i32 0, i32 %16
  %18 = load i32, i32* %17, align 4
  %19 = load i32, i32* %i_4, align 4
  %20 = getelementptr [0 x i32], [0 x i32]* %a1_1, i32 0, i32 %19
  %21 = load i32, i32* %20, align 4
  %22 = mul i32 %18, %21
  %23 = srem i32 %22, 10
  store i32 %23, i32* %15, align 4
  %24 = load i32, i32* %i_4, align 4
  %25 = add i32 %24, 1
  store i32 %25, i32* %i_4, align 4
  br label %w_c1
w_n1:
  store i32 0, i32* %i_4, align 4
  br label %w_c2
w_c2:
  %26 = load i32, i32* %i_4, align 4
  %27 = load i32, i32* @N, align 4
  %28 = icmp slt i32 %26, %27
  br i1 %28, label %w_b2, label %w_n2
w_b2:
  %29 = load i32, i32* %i_4, align 4
  %30 = getelementptr [0 x i32], [0 x i32]* %a3_3, i32 0, i32 %29
  %31 = load i32, i32* %i_4, align 4
  %32 = getelementptr [0 x i32], [0 x i32]* %a2_2, i32 0, i32 %31
  %33 = load i32, i32* %32, align 4
  %34 = load i32, i32* %i_4, align 4
  %35 = getelementptr [0 x i32], [0 x i32]* %a2_2, i32 0, i32 %34
  %36 = load i32, i32* %35, align 4
  %37 = mul i32 %33, %36
  %38 = srem i32 %37, 100
  %39 = load i32, i32* %i_4, align 4
  %40 = getelementptr [0 x i32], [0 x i32]* %a1_1, i32 0, i32 %39
  %41 = load i32, i32* %40, align 4
  %42 = add i32 %38, %41
  store i32 %42, i32* %30, align 4
  %43 = load i32, i32* %i_4, align 4
  %44 = add i32 %43, 1
  store i32 %44, i32* %i_4, align 4
  br label %w_c2
w_n2:
  %ans_5 = alloca i32, align 4
  store i32 0, i32* %ans_5, align 4
  store i32 0, i32* %i_4, align 4
  br label %w_c3
w_c3:
  %45 = load i32, i32* %i_4, align 4
  %46 = load i32, i32* @N, align 4
  %47 = icmp slt i32 %45, %46
  br i1 %47, label %w_b3, label %w_n3
w_b3:
  %48 = load i32, i32* %i_4, align 4
  %49 = icmp slt i32 %48, 10
  br i1 %49, label %if_t4, label %if_f4
if_t4:
  %50 = load i32, i32* %ans_5, align 4
  %51 = load i32, i32* %i_4, align 4
  %52 = getelementptr [0 x i32], [0 x i32]* %a3_3, i32 0, i32 %51
  %53 = load i32, i32* %52, align 4
  %54 = add i32 %50, %53
  %55 = srem i32 %54, 1333
  store i32 %55, i32* %ans_5, align 4
  %56 = load i32, i32* %ans_5, align 4
  call void @putint(i32 %56)
  br label %if_n4
if_f4:
  %57 = load i32, i32* %i_4, align 4
  %58 = icmp slt i32 %57, 20
  br i1 %58, label %if_t5, label %if_f5
if_t5:
  %j_6 = alloca i32, align 4
  %59 = load i32, i32* @N, align 4
  %60 = sdiv i32 %59, 2
  store i32 %60, i32* %j_6, align 4
  br label %w_c6
w_c6:
  %61 = load i32, i32* %j_6, align 4
  %62 = load i32, i32* @N, align 4
  %63 = icmp slt i32 %61, %62
  br i1 %63, label %w_b6, label %w_n6
w_b6:
  %64 = load i32, i32* %ans_5, align 4
  %65 = load i32, i32* %i_4, align 4
  %66 = getelementptr [0 x i32], [0 x i32]* %a3_3, i32 0, i32 %65
  %67 = load i32, i32* %66, align 4
  %68 = add i32 %64, %67
  %69 = load i32, i32* %j_6, align 4
  %70 = getelementptr [0 x i32], [0 x i32]* %a1_1, i32 0, i32 %69
  %71 = load i32, i32* %70, align 4
  %72 = sub i32 %68, %71
  store i32 %72, i32* %ans_5, align 4
  %73 = load i32, i32* %j_6, align 4
  %74 = add i32 %73, 1
  store i32 %74, i32* %j_6, align 4
  br label %w_c6
w_n6:
  %75 = load i32, i32* %ans_5, align 4
  call void @putint(i32 %75)
  br label %if_n5
if_f5:
  %76 = load i32, i32* %i_4, align 4
  %77 = icmp slt i32 %76, 30
  br i1 %77, label %if_t7, label %if_f7
if_t7:
  %j_7 = alloca i32, align 4
  %78 = load i32, i32* @N, align 4
  %79 = sdiv i32 %78, 2
  store i32 %79, i32* %j_7, align 4
  br label %w_c8
w_c8:
  %80 = load i32, i32* %j_7, align 4
  %81 = load i32, i32* @N, align 4
  %82 = icmp slt i32 %80, %81
  br i1 %82, label %w_b8, label %w_n8
w_b8:
  %83 = load i32, i32* %j_7, align 4
  %84 = icmp sgt i32 %83, 2233
  br i1 %84, label %if_t9, label %if_f9
if_t9:
  %85 = load i32, i32* %ans_5, align 4
  %86 = load i32, i32* %i_4, align 4
  %87 = getelementptr [0 x i32], [0 x i32]* %a2_2, i32 0, i32 %86
  %88 = load i32, i32* %87, align 4
  %89 = add i32 %85, %88
  %90 = load i32, i32* %j_7, align 4
  %91 = getelementptr [0 x i32], [0 x i32]* %a1_1, i32 0, i32 %90
  %92 = load i32, i32* %91, align 4
  %93 = sub i32 %89, %92
  store i32 %93, i32* %ans_5, align 4
  %94 = load i32, i32* %j_7, align 4
  %95 = add i32 %94, 1
  store i32 %95, i32* %j_7, align 4
  br label %if_n9
if_f9:
  %96 = load i32, i32* %ans_5, align 4
  %97 = load i32, i32* %i_4, align 4
  %98 = getelementptr [0 x i32], [0 x i32]* %a1_1, i32 0, i32 %97
  %99 = load i32, i32* %98, align 4
  %100 = add i32 %96, %99
  %101 = load i32, i32* %j_7, align 4
  %102 = getelementptr [0 x i32], [0 x i32]* %a3_3, i32 0, i32 %101
  %103 = load i32, i32* %102, align 4
  %104 = add i32 %100, %103
  %105 = srem i32 %104, 13333
  store i32 %105, i32* %ans_5, align 4
  %106 = load i32, i32* %j_7, align 4
  %107 = add i32 %106, 2
  store i32 %107, i32* %j_7, align 4
  br label %if_n9
if_n9:
  br label %w_c8
w_n8:
  %108 = load i32, i32* %ans_5, align 4
  call void @putint(i32 %108)
  br label %if_n7
if_f7:
  %109 = load i32, i32* %ans_5, align 4
  %110 = load i32, i32* %i_4, align 4
  %111 = getelementptr [0 x i32], [0 x i32]* %a3_3, i32 0, i32 %110
  %112 = load i32, i32* %111, align 4
  %113 = load i32, i32* %k_0, align 4
  %114 = mul i32 %112, %113
  %115 = add i32 %109, %114
  %116 = srem i32 %115, 99988
  store i32 %116, i32* %ans_5, align 4
  br label %if_n7
if_n7:
  br label %if_n5
if_n5:
  br label %if_n4
if_n4:
  %117 = load i32, i32* %i_4, align 4
  %118 = add i32 %117, 1
  store i32 %118, i32* %i_4, align 4
  br label %w_c3
w_n3:
  %119 = load i32, i32* %ans_5, align 4
  ret i32 %119
}

declare void @putint(i32)

define i32 @main() {
entry:
  %0 = call i32 @long_array(i32 9)
  ret i32 %0
}

