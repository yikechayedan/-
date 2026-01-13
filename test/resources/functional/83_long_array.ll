; ModuleID = 'module'
source_filename = "module"

@N = global i32 10000, align 4

define i32 @long_array(i32 %arg0) {
entry:
  %k_0 = alloca i32, align 4
  store i32 %arg0, i32* %k_0, align 4
  %var_1 = alloca [10000 x i32], align 4
  %var_2 = alloca [10000 x i32], align 4
  %var_3 = alloca [10000 x i32], align 4
  %var_4 = alloca i32, align 4
  store i32 0, i32* %var_4, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %var_4, align 4
  %1 = load i32, i32* @N, align 4
  %2 = icmp slt i32 %0, %1
  br i1 %2, label %w_b0, label %w_n0
w_b0:
  %3 = load i32, i32* %var_4, align 4
  %4 = getelementptr [10000 x i32], [10000 x i32]* %var_1, i32 0, i32 %3
  %5 = load i32, i32* %4, align 4
  %6 = load i32, i32* %var_4, align 4
  %7 = load i32, i32* %var_4, align 4
  %8 = mul i32 %6, %7
  %9 = srem i32 %8, 10
  store i32 %9, i32* %4, align 4
  %10 = load i32, i32* %var_4, align 4
  %11 = load i32, i32* %var_4, align 4
  %12 = add i32 %11, 1
  store i32 %12, i32* %var_4, align 4
  br label %w_c0
w_n0:
  %13 = load i32, i32* %var_4, align 4
  store i32 0, i32* %var_4, align 4
  br label %w_c1
w_c1:
  %14 = load i32, i32* %var_4, align 4
  %15 = load i32, i32* @N, align 4
  %16 = icmp slt i32 %14, %15
  br i1 %16, label %w_b1, label %w_n1
w_b1:
  %17 = load i32, i32* %var_4, align 4
  %18 = getelementptr [10000 x i32], [10000 x i32]* %var_2, i32 0, i32 %17
  %19 = load i32, i32* %18, align 4
  %20 = load i32, i32* %var_4, align 4
  %21 = getelementptr [10000 x i32], [10000 x i32]* %var_1, i32 0, i32 %20
  %22 = load i32, i32* %21, align 4
  %23 = load i32, i32* %var_4, align 4
  %24 = getelementptr [10000 x i32], [10000 x i32]* %var_1, i32 0, i32 %23
  %25 = load i32, i32* %24, align 4
  %26 = mul i32 %22, %25
  %27 = srem i32 %26, 10
  store i32 %27, i32* %18, align 4
  %28 = load i32, i32* %var_4, align 4
  %29 = load i32, i32* %var_4, align 4
  %30 = add i32 %29, 1
  store i32 %30, i32* %var_4, align 4
  br label %w_c1
w_n1:
  %31 = load i32, i32* %var_4, align 4
  store i32 0, i32* %var_4, align 4
  br label %w_c2
w_c2:
  %32 = load i32, i32* %var_4, align 4
  %33 = load i32, i32* @N, align 4
  %34 = icmp slt i32 %32, %33
  br i1 %34, label %w_b2, label %w_n2
w_b2:
  %35 = load i32, i32* %var_4, align 4
  %36 = getelementptr [10000 x i32], [10000 x i32]* %var_3, i32 0, i32 %35
  %37 = load i32, i32* %36, align 4
  %38 = load i32, i32* %var_4, align 4
  %39 = getelementptr [10000 x i32], [10000 x i32]* %var_2, i32 0, i32 %38
  %40 = load i32, i32* %39, align 4
  %41 = load i32, i32* %var_4, align 4
  %42 = getelementptr [10000 x i32], [10000 x i32]* %var_2, i32 0, i32 %41
  %43 = load i32, i32* %42, align 4
  %44 = mul i32 %40, %43
  %45 = srem i32 %44, 100
  %46 = load i32, i32* %var_4, align 4
  %47 = getelementptr [10000 x i32], [10000 x i32]* %var_1, i32 0, i32 %46
  %48 = load i32, i32* %47, align 4
  %49 = add i32 %45, %48
  store i32 %49, i32* %36, align 4
  %50 = load i32, i32* %var_4, align 4
  %51 = load i32, i32* %var_4, align 4
  %52 = add i32 %51, 1
  store i32 %52, i32* %var_4, align 4
  br label %w_c2
w_n2:
  %var_5 = alloca i32, align 4
  store i32 0, i32* %var_5, align 4
  %53 = load i32, i32* %var_4, align 4
  store i32 0, i32* %var_4, align 4
  br label %w_c3
w_c3:
  %54 = load i32, i32* %var_4, align 4
  %55 = load i32, i32* @N, align 4
  %56 = icmp slt i32 %54, %55
  br i1 %56, label %w_b3, label %w_n3
w_b3:
  %57 = load i32, i32* %var_4, align 4
  %58 = icmp slt i32 %57, 10
  br i1 %58, label %if_t4, label %if_f4
if_t4:
  %59 = load i32, i32* %var_5, align 4
  %60 = load i32, i32* %var_5, align 4
  %61 = load i32, i32* %var_4, align 4
  %62 = getelementptr [10000 x i32], [10000 x i32]* %var_3, i32 0, i32 %61
  %63 = load i32, i32* %62, align 4
  %64 = add i32 %60, %63
  %65 = srem i32 %64, 1333
  store i32 %65, i32* %var_5, align 4
  %66 = load i32, i32* %var_5, align 4
  call void @putint(i32 %66)
  br label %if_n4
if_f4:
  %67 = load i32, i32* %var_4, align 4
  %68 = icmp slt i32 %67, 20
  br i1 %68, label %if_t5, label %if_f5
if_t5:
  %var_6 = alloca i32, align 4
  %69 = load i32, i32* @N, align 4
  %70 = sdiv i32 %69, 2
  store i32 %70, i32* %var_6, align 4
  br label %w_c6
w_c6:
  %71 = load i32, i32* %var_6, align 4
  %72 = load i32, i32* @N, align 4
  %73 = icmp slt i32 %71, %72
  br i1 %73, label %w_b6, label %w_n6
w_b6:
  %74 = load i32, i32* %var_5, align 4
  %75 = load i32, i32* %var_5, align 4
  %76 = load i32, i32* %var_4, align 4
  %77 = getelementptr [10000 x i32], [10000 x i32]* %var_3, i32 0, i32 %76
  %78 = load i32, i32* %77, align 4
  %79 = add i32 %75, %78
  %80 = load i32, i32* %var_6, align 4
  %81 = getelementptr [10000 x i32], [10000 x i32]* %var_1, i32 0, i32 %80
  %82 = load i32, i32* %81, align 4
  %83 = sub i32 %79, %82
  store i32 %83, i32* %var_5, align 4
  %84 = load i32, i32* %var_6, align 4
  %85 = load i32, i32* %var_6, align 4
  %86 = add i32 %85, 1
  store i32 %86, i32* %var_6, align 4
  br label %w_c6
w_n6:
  %87 = load i32, i32* %var_5, align 4
  call void @putint(i32 %87)
  br label %if_n5
if_f5:
  %88 = load i32, i32* %var_4, align 4
  %89 = icmp slt i32 %88, 30
  br i1 %89, label %if_t7, label %if_f7
if_t7:
  %var_7 = alloca i32, align 4
  %90 = load i32, i32* @N, align 4
  %91 = sdiv i32 %90, 2
  store i32 %91, i32* %var_7, align 4
  br label %w_c8
w_c8:
  %92 = load i32, i32* %var_7, align 4
  %93 = load i32, i32* @N, align 4
  %94 = icmp slt i32 %92, %93
  br i1 %94, label %w_b8, label %w_n8
w_b8:
  %95 = load i32, i32* %var_7, align 4
  %96 = icmp sgt i32 %95, 2233
  br i1 %96, label %if_t9, label %if_f9
if_t9:
  %97 = load i32, i32* %var_5, align 4
  %98 = load i32, i32* %var_5, align 4
  %99 = load i32, i32* %var_4, align 4
  %100 = getelementptr [10000 x i32], [10000 x i32]* %var_2, i32 0, i32 %99
  %101 = load i32, i32* %100, align 4
  %102 = add i32 %98, %101
  %103 = load i32, i32* %var_7, align 4
  %104 = getelementptr [10000 x i32], [10000 x i32]* %var_1, i32 0, i32 %103
  %105 = load i32, i32* %104, align 4
  %106 = sub i32 %102, %105
  store i32 %106, i32* %var_5, align 4
  %107 = load i32, i32* %var_7, align 4
  %108 = load i32, i32* %var_7, align 4
  %109 = add i32 %108, 1
  store i32 %109, i32* %var_7, align 4
  br label %if_n9
if_f9:
  %110 = load i32, i32* %var_5, align 4
  %111 = load i32, i32* %var_5, align 4
  %112 = load i32, i32* %var_4, align 4
  %113 = getelementptr [10000 x i32], [10000 x i32]* %var_1, i32 0, i32 %112
  %114 = load i32, i32* %113, align 4
  %115 = add i32 %111, %114
  %116 = load i32, i32* %var_7, align 4
  %117 = getelementptr [10000 x i32], [10000 x i32]* %var_3, i32 0, i32 %116
  %118 = load i32, i32* %117, align 4
  %119 = add i32 %115, %118
  %120 = srem i32 %119, 13333
  store i32 %120, i32* %var_5, align 4
  %121 = load i32, i32* %var_7, align 4
  %122 = load i32, i32* %var_7, align 4
  %123 = add i32 %122, 2
  store i32 %123, i32* %var_7, align 4
  br label %if_n9
if_n9:
  br label %w_c8
w_n8:
  %124 = load i32, i32* %var_5, align 4
  call void @putint(i32 %124)
  br label %if_n7
if_f7:
  %125 = load i32, i32* %var_5, align 4
  %126 = load i32, i32* %var_5, align 4
  %127 = load i32, i32* %var_4, align 4
  %128 = getelementptr [10000 x i32], [10000 x i32]* %var_3, i32 0, i32 %127
  %129 = load i32, i32* %128, align 4
  %130 = load i32, i32* %k_0, align 4
  %131 = mul i32 %129, %130
  %132 = add i32 %126, %131
  %133 = srem i32 %132, 99988
  store i32 %133, i32* %var_5, align 4
  br label %if_n7
if_n7:
  br label %if_n5
if_n5:
  br label %if_n4
if_n4:
  %134 = load i32, i32* %var_4, align 4
  %135 = load i32, i32* %var_4, align 4
  %136 = add i32 %135, 1
  store i32 %136, i32* %var_4, align 4
  br label %w_c3
w_n3:
  %137 = load i32, i32* %var_5, align 4
  ret i32 %137
}

declare void @putint(i32)

define i32 @main() {
entry:
  %0 = call i32 @long_array(i32 9)
  ret i32 %0
}

