; ModuleID = 'module'
source_filename = "module"

@len = global i32 20, align 4

define i32 @main() {
entry:
  %var_0 = alloca i32, align 4
  %var_1 = alloca i32, align 4
  %var_2 = alloca i32, align 4
  %var_3 = alloca i32, align 4
  %var_4 = alloca i32, align 4
  %var_5 = alloca [20 x i32], align 4
  %0 = getelementptr [20 x i32], [20 x i32]* %var_5, i32 0, i32 0
  store i32 1, i32* %0, align 4
  %1 = getelementptr [20 x i32], [20 x i32]* %var_5, i32 0, i32 1
  store i32 2, i32* %1, align 4
  %2 = getelementptr [20 x i32], [20 x i32]* %var_5, i32 0, i32 2
  store i32 3, i32* %2, align 4
  %3 = getelementptr [20 x i32], [20 x i32]* %var_5, i32 0, i32 3
  store i32 4, i32* %3, align 4
  %4 = getelementptr [20 x i32], [20 x i32]* %var_5, i32 0, i32 4
  store i32 5, i32* %4, align 4
  %5 = getelementptr [20 x i32], [20 x i32]* %var_5, i32 0, i32 5
  store i32 6, i32* %5, align 4
  %6 = getelementptr [20 x i32], [20 x i32]* %var_5, i32 0, i32 6
  store i32 7, i32* %6, align 4
  %7 = getelementptr [20 x i32], [20 x i32]* %var_5, i32 0, i32 7
  store i32 8, i32* %7, align 4
  %8 = getelementptr [20 x i32], [20 x i32]* %var_5, i32 0, i32 8
  store i32 9, i32* %8, align 4
  %9 = getelementptr [20 x i32], [20 x i32]* %var_5, i32 0, i32 9
  store i32 0, i32* %9, align 4
  %10 = getelementptr [20 x i32], [20 x i32]* %var_5, i32 0, i32 10
  store i32 1, i32* %10, align 4
  %11 = getelementptr [20 x i32], [20 x i32]* %var_5, i32 0, i32 11
  store i32 2, i32* %11, align 4
  %12 = getelementptr [20 x i32], [20 x i32]* %var_5, i32 0, i32 12
  store i32 3, i32* %12, align 4
  %13 = getelementptr [20 x i32], [20 x i32]* %var_5, i32 0, i32 13
  store i32 4, i32* %13, align 4
  %14 = getelementptr [20 x i32], [20 x i32]* %var_5, i32 0, i32 14
  store i32 5, i32* %14, align 4
  %15 = getelementptr [20 x i32], [20 x i32]* %var_5, i32 0, i32 15
  store i32 6, i32* %15, align 4
  %16 = getelementptr [20 x i32], [20 x i32]* %var_5, i32 0, i32 16
  store i32 7, i32* %16, align 4
  %17 = getelementptr [20 x i32], [20 x i32]* %var_5, i32 0, i32 17
  store i32 8, i32* %17, align 4
  %18 = getelementptr [20 x i32], [20 x i32]* %var_5, i32 0, i32 18
  store i32 9, i32* %18, align 4
  %19 = getelementptr [20 x i32], [20 x i32]* %var_5, i32 0, i32 19
  store i32 0, i32* %19, align 4
  %var_6 = alloca [20 x i32], align 4
  %20 = getelementptr [20 x i32], [20 x i32]* %var_6, i32 0, i32 0
  store i32 2, i32* %20, align 4
  %21 = getelementptr [20 x i32], [20 x i32]* %var_6, i32 0, i32 1
  store i32 3, i32* %21, align 4
  %22 = getelementptr [20 x i32], [20 x i32]* %var_6, i32 0, i32 2
  store i32 4, i32* %22, align 4
  %23 = getelementptr [20 x i32], [20 x i32]* %var_6, i32 0, i32 3
  store i32 2, i32* %23, align 4
  %24 = getelementptr [20 x i32], [20 x i32]* %var_6, i32 0, i32 4
  store i32 5, i32* %24, align 4
  %25 = getelementptr [20 x i32], [20 x i32]* %var_6, i32 0, i32 5
  store i32 7, i32* %25, align 4
  %26 = getelementptr [20 x i32], [20 x i32]* %var_6, i32 0, i32 6
  store i32 9, i32* %26, align 4
  %27 = getelementptr [20 x i32], [20 x i32]* %var_6, i32 0, i32 7
  store i32 9, i32* %27, align 4
  %28 = getelementptr [20 x i32], [20 x i32]* %var_6, i32 0, i32 8
  store i32 0, i32* %28, align 4
  %29 = getelementptr [20 x i32], [20 x i32]* %var_6, i32 0, i32 9
  store i32 1, i32* %29, align 4
  %30 = getelementptr [20 x i32], [20 x i32]* %var_6, i32 0, i32 10
  store i32 9, i32* %30, align 4
  %31 = getelementptr [20 x i32], [20 x i32]* %var_6, i32 0, i32 11
  store i32 8, i32* %31, align 4
  %32 = getelementptr [20 x i32], [20 x i32]* %var_6, i32 0, i32 12
  store i32 7, i32* %32, align 4
  %33 = getelementptr [20 x i32], [20 x i32]* %var_6, i32 0, i32 13
  store i32 6, i32* %33, align 4
  %34 = getelementptr [20 x i32], [20 x i32]* %var_6, i32 0, i32 14
  store i32 4, i32* %34, align 4
  %35 = getelementptr [20 x i32], [20 x i32]* %var_6, i32 0, i32 15
  store i32 3, i32* %35, align 4
  %36 = getelementptr [20 x i32], [20 x i32]* %var_6, i32 0, i32 16
  store i32 2, i32* %36, align 4
  %37 = getelementptr [20 x i32], [20 x i32]* %var_6, i32 0, i32 17
  store i32 1, i32* %37, align 4
  %38 = getelementptr [20 x i32], [20 x i32]* %var_6, i32 0, i32 18
  store i32 2, i32* %38, align 4
  %39 = getelementptr [20 x i32], [20 x i32]* %var_6, i32 0, i32 19
  store i32 2, i32* %39, align 4
  %var_7 = alloca i32, align 4
  %40 = load i32, i32* @len, align 4
  store i32 %40, i32* %var_7, align 4
  %var_8 = alloca i32, align 4
  %41 = load i32, i32* @len, align 4
  store i32 %41, i32* %var_8, align 4
  %var_9 = alloca [25 x i32], align 4
  %var_10 = alloca [25 x i32], align 4
  %var_11 = alloca [40 x i32], align 4
  %42 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 0
  store i32 0, i32* %42, align 4
  %43 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 1
  store i32 0, i32* %43, align 4
  %44 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 2
  store i32 0, i32* %44, align 4
  %45 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 3
  store i32 0, i32* %45, align 4
  %46 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 4
  store i32 0, i32* %46, align 4
  %47 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 5
  store i32 0, i32* %47, align 4
  %48 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 6
  store i32 0, i32* %48, align 4
  %49 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 7
  store i32 0, i32* %49, align 4
  %50 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 8
  store i32 0, i32* %50, align 4
  %51 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 9
  store i32 0, i32* %51, align 4
  %52 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 10
  store i32 0, i32* %52, align 4
  %53 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 11
  store i32 0, i32* %53, align 4
  %54 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 12
  store i32 0, i32* %54, align 4
  %55 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 13
  store i32 0, i32* %55, align 4
  %56 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 14
  store i32 0, i32* %56, align 4
  %57 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 15
  store i32 0, i32* %57, align 4
  %58 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 16
  store i32 0, i32* %58, align 4
  %59 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 17
  store i32 0, i32* %59, align 4
  %60 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 18
  store i32 0, i32* %60, align 4
  %61 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 19
  store i32 0, i32* %61, align 4
  %62 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 20
  store i32 0, i32* %62, align 4
  %63 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 21
  store i32 0, i32* %63, align 4
  %64 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 22
  store i32 0, i32* %64, align 4
  %65 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 23
  store i32 0, i32* %65, align 4
  %66 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 24
  store i32 0, i32* %66, align 4
  %67 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 25
  store i32 0, i32* %67, align 4
  %68 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 26
  store i32 0, i32* %68, align 4
  %69 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 27
  store i32 0, i32* %69, align 4
  %70 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 28
  store i32 0, i32* %70, align 4
  %71 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 29
  store i32 0, i32* %71, align 4
  %72 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 30
  store i32 0, i32* %72, align 4
  %73 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 31
  store i32 0, i32* %73, align 4
  %74 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 32
  store i32 0, i32* %74, align 4
  %75 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 33
  store i32 0, i32* %75, align 4
  %76 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 34
  store i32 0, i32* %76, align 4
  %77 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 35
  store i32 0, i32* %77, align 4
  %78 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 36
  store i32 0, i32* %78, align 4
  %79 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 37
  store i32 0, i32* %79, align 4
  %80 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 38
  store i32 0, i32* %80, align 4
  %81 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 39
  store i32 0, i32* %81, align 4
  %82 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  br label %w_c0
w_c0:
  %83 = load i32, i32* %var_0, align 4
  %84 = load i32, i32* %var_7, align 4
  %85 = icmp slt i32 %83, %84
  br i1 %85, label %w_b0, label %w_n0
w_b0:
  %86 = load i32, i32* %var_0, align 4
  %87 = getelementptr [25 x i32], [25 x i32]* %var_9, i32 0, i32 %86
  %88 = load i32, i32* %87, align 4
  %89 = load i32, i32* %var_0, align 4
  %90 = getelementptr [20 x i32], [20 x i32]* %var_5, i32 0, i32 %89
  %91 = load i32, i32* %90, align 4
  store i32 %91, i32* %87, align 4
  %92 = load i32, i32* %var_0, align 4
  %93 = load i32, i32* %var_0, align 4
  %94 = add i32 %93, 1
  store i32 %94, i32* %var_0, align 4
  br label %w_c0
w_n0:
  %95 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  br label %w_c1
w_c1:
  %96 = load i32, i32* %var_0, align 4
  %97 = load i32, i32* %var_8, align 4
  %98 = icmp slt i32 %96, %97
  br i1 %98, label %w_b1, label %w_n1
w_b1:
  %99 = load i32, i32* %var_0, align 4
  %100 = getelementptr [25 x i32], [25 x i32]* %var_10, i32 0, i32 %99
  %101 = load i32, i32* %100, align 4
  %102 = load i32, i32* %var_0, align 4
  %103 = getelementptr [20 x i32], [20 x i32]* %var_6, i32 0, i32 %102
  %104 = load i32, i32* %103, align 4
  store i32 %104, i32* %100, align 4
  %105 = load i32, i32* %var_0, align 4
  %106 = load i32, i32* %var_0, align 4
  %107 = add i32 %106, 1
  store i32 %107, i32* %var_0, align 4
  br label %w_c1
w_n1:
  %108 = load i32, i32* %var_3, align 4
  %109 = load i32, i32* %var_7, align 4
  %110 = load i32, i32* %var_8, align 4
  %111 = add i32 %109, %110
  %112 = sub i32 %111, 1
  store i32 %112, i32* %var_3, align 4
  %113 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  br label %w_c2
w_c2:
  %114 = load i32, i32* %var_0, align 4
  %115 = load i32, i32* %var_3, align 4
  %116 = icmp sle i32 %114, %115
  br i1 %116, label %w_b2, label %w_n2
w_b2:
  %117 = load i32, i32* %var_0, align 4
  %118 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 %117
  %119 = load i32, i32* %118, align 4
  store i32 0, i32* %118, align 4
  %120 = load i32, i32* %var_0, align 4
  %121 = load i32, i32* %var_0, align 4
  %122 = add i32 %121, 1
  store i32 %122, i32* %var_0, align 4
  br label %w_c2
w_n2:
  %123 = load i32, i32* %var_4, align 4
  store i32 0, i32* %var_4, align 4
  %124 = load i32, i32* %var_0, align 4
  %125 = load i32, i32* %var_8, align 4
  %126 = sub i32 %125, 1
  store i32 %126, i32* %var_0, align 4
  br label %w_c3
w_c3:
  %127 = load i32, i32* %var_0, align 4
  %128 = sub i32 0, 1
  %129 = icmp sgt i32 %127, %128
  br i1 %129, label %w_b3, label %w_n3
w_b3:
  %130 = load i32, i32* %var_2, align 4
  %131 = load i32, i32* %var_0, align 4
  %132 = getelementptr [25 x i32], [25 x i32]* %var_10, i32 0, i32 %131
  %133 = load i32, i32* %132, align 4
  store i32 %133, i32* %var_2, align 4
  %134 = load i32, i32* %var_1, align 4
  %135 = load i32, i32* %var_7, align 4
  %136 = sub i32 %135, 1
  store i32 %136, i32* %var_1, align 4
  br label %w_c4
w_c4:
  %137 = load i32, i32* %var_1, align 4
  %138 = sub i32 0, 1
  %139 = icmp sgt i32 %137, %138
  br i1 %139, label %w_b4, label %w_n4
w_b4:
  %140 = load i32, i32* %var_4, align 4
  %141 = load i32, i32* %var_3, align 4
  %142 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 %141
  %143 = load i32, i32* %142, align 4
  %144 = load i32, i32* %var_2, align 4
  %145 = load i32, i32* %var_1, align 4
  %146 = getelementptr [25 x i32], [25 x i32]* %var_9, i32 0, i32 %145
  %147 = load i32, i32* %146, align 4
  %148 = mul i32 %144, %147
  %149 = add i32 %143, %148
  store i32 %149, i32* %var_4, align 4
  %150 = load i32, i32* %var_4, align 4
  %151 = icmp sge i32 %150, 10
  br i1 %151, label %if_t5, label %if_f5
if_t5:
  %152 = load i32, i32* %var_3, align 4
  %153 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 %152
  %154 = load i32, i32* %153, align 4
  %155 = load i32, i32* %var_4, align 4
  store i32 %155, i32* %153, align 4
  %156 = load i32, i32* %var_3, align 4
  %157 = sub i32 %156, 1
  %158 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 %157
  %159 = load i32, i32* %158, align 4
  %160 = load i32, i32* %var_3, align 4
  %161 = sub i32 %160, 1
  %162 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 %161
  %163 = load i32, i32* %162, align 4
  %164 = load i32, i32* %var_4, align 4
  %165 = sdiv i32 %164, 10
  %166 = add i32 %163, %165
  store i32 %166, i32* %158, align 4
  br label %if_n5
if_f5:
  %167 = load i32, i32* %var_3, align 4
  %168 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 %167
  %169 = load i32, i32* %168, align 4
  %170 = load i32, i32* %var_4, align 4
  store i32 %170, i32* %168, align 4
  br label %if_n5
if_n5:
  %171 = load i32, i32* %var_1, align 4
  %172 = load i32, i32* %var_1, align 4
  %173 = sub i32 %172, 1
  store i32 %173, i32* %var_1, align 4
  %174 = load i32, i32* %var_3, align 4
  %175 = load i32, i32* %var_3, align 4
  %176 = sub i32 %175, 1
  store i32 %176, i32* %var_3, align 4
  br label %w_c4
w_n4:
  %177 = load i32, i32* %var_3, align 4
  %178 = load i32, i32* %var_3, align 4
  %179 = load i32, i32* %var_7, align 4
  %180 = add i32 %178, %179
  %181 = sub i32 %180, 1
  store i32 %181, i32* %var_3, align 4
  %182 = load i32, i32* %var_0, align 4
  %183 = load i32, i32* %var_0, align 4
  %184 = sub i32 %183, 1
  store i32 %184, i32* %var_0, align 4
  br label %w_c3
w_n3:
  %185 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 0
  %186 = load i32, i32* %185, align 4
  %187 = icmp ne i32 %186, 0
  br i1 %187, label %if_t6, label %if_n6
if_t6:
  %188 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 0
  %189 = load i32, i32* %188, align 4
  call void @putint(i32 %189)
  br label %if_n6
if_n6:
  %190 = load i32, i32* %var_0, align 4
  store i32 1, i32* %var_0, align 4
  br label %w_c7
w_c7:
  %191 = load i32, i32* %var_0, align 4
  %192 = load i32, i32* %var_7, align 4
  %193 = load i32, i32* %var_8, align 4
  %194 = add i32 %192, %193
  %195 = sub i32 %194, 1
  %196 = icmp sle i32 %191, %195
  br i1 %196, label %w_b7, label %w_n7
w_b7:
  %197 = load i32, i32* %var_0, align 4
  %198 = getelementptr [40 x i32], [40 x i32]* %var_11, i32 0, i32 %197
  %199 = load i32, i32* %198, align 4
  call void @putint(i32 %199)
  %200 = load i32, i32* %var_0, align 4
  %201 = load i32, i32* %var_0, align 4
  %202 = add i32 %201, 1
  store i32 %202, i32* %var_0, align 4
  br label %w_c7
w_n7:
  ret i32 0
}

declare void @putint(i32)

