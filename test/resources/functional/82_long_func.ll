; ModuleID = 'module'
source_filename = "module"

@SHIFT_TABLE = global [16 x i32] [i32 1, i32 2, i32 4, i32 8, i32 16, i32 32, i32 64, i32 128, i32 256, i32 512, i32 1024, i32 2048, i32 4096, i32 8192, i32 16384, i32 32768], align 4

define i32 @long_func() {
entry:
  %var_0 = alloca i32, align 4
  %var_1 = alloca i32, align 4
  %var_2 = alloca i32, align 4
  %var_3 = alloca i32, align 4
  %var_4 = alloca i32, align 4
  %var_5 = alloca i32, align 4
  store i32 2, i32* %var_5, align 4
  %var_6 = alloca i32, align 4
  store i32 0, i32* %var_6, align 4
  %var_7 = alloca i32, align 4
  store i32 1, i32* %var_7, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %var_6, align 4
  %1 = icmp sgt i32 %0, 0
  br i1 %1, label %w_b0, label %w_n0
w_b0:
  %2 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %3 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %4 = load i32, i32* %var_2, align 4
  %5 = load i32, i32* %var_6, align 4
  store i32 %5, i32* %var_2, align 4
  %6 = load i32, i32* %var_3, align 4
  store i32 1, i32* %var_3, align 4
  br label %w_c1
w_c1:
  %7 = load i32, i32* %var_1, align 4
  %8 = icmp slt i32 %7, 16
  br i1 %8, label %w_b1, label %w_n1
w_b1:
  %9 = load i32, i32* %var_2, align 4
  %10 = srem i32 %9, 2
  %11 = icmp ne i32 %10, 0
  br i1 %11, label %and_next_3, label %if_n2
and_next_3:
  %12 = load i32, i32* %var_3, align 4
  %13 = srem i32 %12, 2
  %14 = icmp ne i32 %13, 0
  br i1 %14, label %if_t2, label %if_n2
if_t2:
  %15 = load i32, i32* %var_0, align 4
  %16 = load i32, i32* %var_0, align 4
  %17 = load i32, i32* %var_1, align 4
  %18 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %17
  %19 = load i32, i32* %18, align 4
  %20 = mul i32 1, %19
  %21 = add i32 %16, %20
  store i32 %21, i32* %var_0, align 4
  br label %if_n2
if_n2:
  %22 = load i32, i32* %var_2, align 4
  %23 = load i32, i32* %var_2, align 4
  %24 = sdiv i32 %23, 2
  store i32 %24, i32* %var_2, align 4
  %25 = load i32, i32* %var_3, align 4
  %26 = load i32, i32* %var_3, align 4
  %27 = sdiv i32 %26, 2
  store i32 %27, i32* %var_3, align 4
  %28 = load i32, i32* %var_1, align 4
  %29 = load i32, i32* %var_1, align 4
  %30 = add i32 %29, 1
  store i32 %30, i32* %var_1, align 4
  br label %w_c1
w_n1:
  %31 = load i32, i32* %var_0, align 4
  %32 = icmp ne i32 %31, 0
  br i1 %32, label %if_t4, label %if_n4
if_t4:
  %var_8 = alloca i32, align 4
  %33 = load i32, i32* %var_7, align 4
  store i32 %33, i32* %var_8, align 4
  %var_9 = alloca i32, align 4
  %34 = load i32, i32* %var_5, align 4
  store i32 %34, i32* %var_9, align 4
  %var_10 = alloca i32, align 4
  store i32 0, i32* %var_10, align 4
  br label %w_c5
w_c5:
  %35 = load i32, i32* %var_9, align 4
  %36 = icmp ne i32 %35, 0
  br i1 %36, label %w_b5, label %w_n5
w_b5:
  %37 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %38 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %39 = load i32, i32* %var_2, align 4
  %40 = load i32, i32* %var_9, align 4
  store i32 %40, i32* %var_2, align 4
  %41 = load i32, i32* %var_3, align 4
  store i32 1, i32* %var_3, align 4
  br label %w_c6
w_c6:
  %42 = load i32, i32* %var_1, align 4
  %43 = icmp slt i32 %42, 16
  br i1 %43, label %w_b6, label %w_n6
w_b6:
  %44 = load i32, i32* %var_2, align 4
  %45 = srem i32 %44, 2
  %46 = icmp ne i32 %45, 0
  br i1 %46, label %and_next_8, label %if_n7
and_next_8:
  %47 = load i32, i32* %var_3, align 4
  %48 = srem i32 %47, 2
  %49 = icmp ne i32 %48, 0
  br i1 %49, label %if_t7, label %if_n7
if_t7:
  %50 = load i32, i32* %var_0, align 4
  %51 = load i32, i32* %var_0, align 4
  %52 = load i32, i32* %var_1, align 4
  %53 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %52
  %54 = load i32, i32* %53, align 4
  %55 = mul i32 1, %54
  %56 = add i32 %51, %55
  store i32 %56, i32* %var_0, align 4
  br label %if_n7
if_n7:
  %57 = load i32, i32* %var_2, align 4
  %58 = load i32, i32* %var_2, align 4
  %59 = sdiv i32 %58, 2
  store i32 %59, i32* %var_2, align 4
  %60 = load i32, i32* %var_3, align 4
  %61 = load i32, i32* %var_3, align 4
  %62 = sdiv i32 %61, 2
  store i32 %62, i32* %var_3, align 4
  %63 = load i32, i32* %var_1, align 4
  %64 = load i32, i32* %var_1, align 4
  %65 = add i32 %64, 1
  store i32 %65, i32* %var_1, align 4
  br label %w_c6
w_n6:
  %66 = load i32, i32* %var_0, align 4
  %67 = icmp ne i32 %66, 0
  br i1 %67, label %if_t9, label %if_n9
if_t9:
  %var_11 = alloca i32, align 4
  %68 = load i32, i32* %var_10, align 4
  store i32 %68, i32* %var_11, align 4
  %var_12 = alloca i32, align 4
  %69 = load i32, i32* %var_8, align 4
  store i32 %69, i32* %var_12, align 4
  %var_13 = alloca i32, align 4
  br label %w_c10
w_c10:
  %70 = load i32, i32* %var_12, align 4
  %71 = icmp ne i32 %70, 0
  br i1 %71, label %w_b10, label %w_n10
w_b10:
  %72 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %73 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %74 = load i32, i32* %var_2, align 4
  %75 = load i32, i32* %var_11, align 4
  store i32 %75, i32* %var_2, align 4
  %76 = load i32, i32* %var_3, align 4
  %77 = load i32, i32* %var_12, align 4
  store i32 %77, i32* %var_3, align 4
  br label %w_c11
w_c11:
  %78 = load i32, i32* %var_1, align 4
  %79 = icmp slt i32 %78, 16
  br i1 %79, label %w_b11, label %w_n11
w_b11:
  %80 = load i32, i32* %var_2, align 4
  %81 = srem i32 %80, 2
  %82 = icmp ne i32 %81, 0
  br i1 %82, label %if_t12, label %if_f12
if_t12:
  %83 = load i32, i32* %var_3, align 4
  %84 = srem i32 %83, 2
  %85 = icmp eq i32 %84, 0
  br i1 %85, label %if_t13, label %if_n13
if_t13:
  %86 = load i32, i32* %var_0, align 4
  %87 = load i32, i32* %var_0, align 4
  %88 = load i32, i32* %var_1, align 4
  %89 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %88
  %90 = load i32, i32* %89, align 4
  %91 = mul i32 1, %90
  %92 = add i32 %87, %91
  store i32 %92, i32* %var_0, align 4
  br label %if_n13
if_n13:
  br label %if_n12
if_f12:
  %93 = load i32, i32* %var_3, align 4
  %94 = srem i32 %93, 2
  %95 = icmp ne i32 %94, 0
  br i1 %95, label %if_t14, label %if_n14
if_t14:
  %96 = load i32, i32* %var_0, align 4
  %97 = load i32, i32* %var_0, align 4
  %98 = load i32, i32* %var_1, align 4
  %99 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %98
  %100 = load i32, i32* %99, align 4
  %101 = mul i32 1, %100
  %102 = add i32 %97, %101
  store i32 %102, i32* %var_0, align 4
  br label %if_n14
if_n14:
  br label %if_n12
if_n12:
  %103 = load i32, i32* %var_2, align 4
  %104 = load i32, i32* %var_2, align 4
  %105 = sdiv i32 %104, 2
  store i32 %105, i32* %var_2, align 4
  %106 = load i32, i32* %var_3, align 4
  %107 = load i32, i32* %var_3, align 4
  %108 = sdiv i32 %107, 2
  store i32 %108, i32* %var_3, align 4
  %109 = load i32, i32* %var_1, align 4
  %110 = load i32, i32* %var_1, align 4
  %111 = add i32 %110, 1
  store i32 %111, i32* %var_1, align 4
  br label %w_c11
w_n11:
  %112 = load i32, i32* %var_13, align 4
  %113 = load i32, i32* %var_0, align 4
  store i32 %113, i32* %var_13, align 4
  %114 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %115 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %116 = load i32, i32* %var_2, align 4
  %117 = load i32, i32* %var_11, align 4
  store i32 %117, i32* %var_2, align 4
  %118 = load i32, i32* %var_3, align 4
  %119 = load i32, i32* %var_12, align 4
  store i32 %119, i32* %var_3, align 4
  br label %w_c15
w_c15:
  %120 = load i32, i32* %var_1, align 4
  %121 = icmp slt i32 %120, 16
  br i1 %121, label %w_b15, label %w_n15
w_b15:
  %122 = load i32, i32* %var_2, align 4
  %123 = srem i32 %122, 2
  %124 = icmp ne i32 %123, 0
  br i1 %124, label %and_next_17, label %if_n16
and_next_17:
  %125 = load i32, i32* %var_3, align 4
  %126 = srem i32 %125, 2
  %127 = icmp ne i32 %126, 0
  br i1 %127, label %if_t16, label %if_n16
if_t16:
  %128 = load i32, i32* %var_0, align 4
  %129 = load i32, i32* %var_0, align 4
  %130 = load i32, i32* %var_1, align 4
  %131 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %130
  %132 = load i32, i32* %131, align 4
  %133 = mul i32 1, %132
  %134 = add i32 %129, %133
  store i32 %134, i32* %var_0, align 4
  br label %if_n16
if_n16:
  %135 = load i32, i32* %var_2, align 4
  %136 = load i32, i32* %var_2, align 4
  %137 = sdiv i32 %136, 2
  store i32 %137, i32* %var_2, align 4
  %138 = load i32, i32* %var_3, align 4
  %139 = load i32, i32* %var_3, align 4
  %140 = sdiv i32 %139, 2
  store i32 %140, i32* %var_3, align 4
  %141 = load i32, i32* %var_1, align 4
  %142 = load i32, i32* %var_1, align 4
  %143 = add i32 %142, 1
  store i32 %143, i32* %var_1, align 4
  br label %w_c15
w_n15:
  %144 = load i32, i32* %var_12, align 4
  %145 = load i32, i32* %var_0, align 4
  store i32 %145, i32* %var_12, align 4
  %146 = icmp sgt i32 1, 15
  br i1 %146, label %if_t18, label %if_f18
if_t18:
  %147 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  br label %if_n18
if_f18:
  %148 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %149 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %150 = load i32, i32* %var_2, align 4
  %151 = load i32, i32* %var_12, align 4
  %152 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %153 = load i32, i32* %152, align 4
  %154 = mul i32 %151, %153
  store i32 %154, i32* %var_2, align 4
  %155 = load i32, i32* %var_3, align 4
  store i32 65535, i32* %var_3, align 4
  br label %w_c19
w_c19:
  %156 = load i32, i32* %var_1, align 4
  %157 = icmp slt i32 %156, 16
  br i1 %157, label %w_b19, label %w_n19
w_b19:
  %158 = load i32, i32* %var_2, align 4
  %159 = srem i32 %158, 2
  %160 = icmp ne i32 %159, 0
  br i1 %160, label %and_next_21, label %if_n20
and_next_21:
  %161 = load i32, i32* %var_3, align 4
  %162 = srem i32 %161, 2
  %163 = icmp ne i32 %162, 0
  br i1 %163, label %if_t20, label %if_n20
if_t20:
  %164 = load i32, i32* %var_0, align 4
  %165 = load i32, i32* %var_0, align 4
  %166 = load i32, i32* %var_1, align 4
  %167 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %166
  %168 = load i32, i32* %167, align 4
  %169 = mul i32 1, %168
  %170 = add i32 %165, %169
  store i32 %170, i32* %var_0, align 4
  br label %if_n20
if_n20:
  %171 = load i32, i32* %var_2, align 4
  %172 = load i32, i32* %var_2, align 4
  %173 = sdiv i32 %172, 2
  store i32 %173, i32* %var_2, align 4
  %174 = load i32, i32* %var_3, align 4
  %175 = load i32, i32* %var_3, align 4
  %176 = sdiv i32 %175, 2
  store i32 %176, i32* %var_3, align 4
  %177 = load i32, i32* %var_1, align 4
  %178 = load i32, i32* %var_1, align 4
  %179 = add i32 %178, 1
  store i32 %179, i32* %var_1, align 4
  br label %w_c19
w_n19:
  br label %if_n18
if_n18:
  %180 = load i32, i32* %var_12, align 4
  %181 = load i32, i32* %var_0, align 4
  store i32 %181, i32* %var_12, align 4
  %182 = load i32, i32* %var_11, align 4
  %183 = load i32, i32* %var_13, align 4
  store i32 %183, i32* %var_11, align 4
  br label %w_c10
w_n10:
  %184 = load i32, i32* %var_0, align 4
  %185 = load i32, i32* %var_11, align 4
  store i32 %185, i32* %var_0, align 4
  %186 = load i32, i32* %var_10, align 4
  %187 = load i32, i32* %var_0, align 4
  store i32 %187, i32* %var_10, align 4
  br label %if_n9
if_n9:
  %var_14 = alloca i32, align 4
  %188 = load i32, i32* %var_8, align 4
  store i32 %188, i32* %var_14, align 4
  %var_15 = alloca i32, align 4
  %189 = load i32, i32* %var_8, align 4
  store i32 %189, i32* %var_15, align 4
  %var_16 = alloca i32, align 4
  br label %w_c22
w_c22:
  %190 = load i32, i32* %var_15, align 4
  %191 = icmp ne i32 %190, 0
  br i1 %191, label %w_b22, label %w_n22
w_b22:
  %192 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %193 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %194 = load i32, i32* %var_2, align 4
  %195 = load i32, i32* %var_14, align 4
  store i32 %195, i32* %var_2, align 4
  %196 = load i32, i32* %var_3, align 4
  %197 = load i32, i32* %var_15, align 4
  store i32 %197, i32* %var_3, align 4
  br label %w_c23
w_c23:
  %198 = load i32, i32* %var_1, align 4
  %199 = icmp slt i32 %198, 16
  br i1 %199, label %w_b23, label %w_n23
w_b23:
  %200 = load i32, i32* %var_2, align 4
  %201 = srem i32 %200, 2
  %202 = icmp ne i32 %201, 0
  br i1 %202, label %if_t24, label %if_f24
if_t24:
  %203 = load i32, i32* %var_3, align 4
  %204 = srem i32 %203, 2
  %205 = icmp eq i32 %204, 0
  br i1 %205, label %if_t25, label %if_n25
if_t25:
  %206 = load i32, i32* %var_0, align 4
  %207 = load i32, i32* %var_0, align 4
  %208 = load i32, i32* %var_1, align 4
  %209 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %208
  %210 = load i32, i32* %209, align 4
  %211 = mul i32 1, %210
  %212 = add i32 %207, %211
  store i32 %212, i32* %var_0, align 4
  br label %if_n25
if_n25:
  br label %if_n24
if_f24:
  %213 = load i32, i32* %var_3, align 4
  %214 = srem i32 %213, 2
  %215 = icmp ne i32 %214, 0
  br i1 %215, label %if_t26, label %if_n26
if_t26:
  %216 = load i32, i32* %var_0, align 4
  %217 = load i32, i32* %var_0, align 4
  %218 = load i32, i32* %var_1, align 4
  %219 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %218
  %220 = load i32, i32* %219, align 4
  %221 = mul i32 1, %220
  %222 = add i32 %217, %221
  store i32 %222, i32* %var_0, align 4
  br label %if_n26
if_n26:
  br label %if_n24
if_n24:
  %223 = load i32, i32* %var_2, align 4
  %224 = load i32, i32* %var_2, align 4
  %225 = sdiv i32 %224, 2
  store i32 %225, i32* %var_2, align 4
  %226 = load i32, i32* %var_3, align 4
  %227 = load i32, i32* %var_3, align 4
  %228 = sdiv i32 %227, 2
  store i32 %228, i32* %var_3, align 4
  %229 = load i32, i32* %var_1, align 4
  %230 = load i32, i32* %var_1, align 4
  %231 = add i32 %230, 1
  store i32 %231, i32* %var_1, align 4
  br label %w_c23
w_n23:
  %232 = load i32, i32* %var_16, align 4
  %233 = load i32, i32* %var_0, align 4
  store i32 %233, i32* %var_16, align 4
  %234 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %235 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %236 = load i32, i32* %var_2, align 4
  %237 = load i32, i32* %var_14, align 4
  store i32 %237, i32* %var_2, align 4
  %238 = load i32, i32* %var_3, align 4
  %239 = load i32, i32* %var_15, align 4
  store i32 %239, i32* %var_3, align 4
  br label %w_c27
w_c27:
  %240 = load i32, i32* %var_1, align 4
  %241 = icmp slt i32 %240, 16
  br i1 %241, label %w_b27, label %w_n27
w_b27:
  %242 = load i32, i32* %var_2, align 4
  %243 = srem i32 %242, 2
  %244 = icmp ne i32 %243, 0
  br i1 %244, label %and_next_29, label %if_n28
and_next_29:
  %245 = load i32, i32* %var_3, align 4
  %246 = srem i32 %245, 2
  %247 = icmp ne i32 %246, 0
  br i1 %247, label %if_t28, label %if_n28
if_t28:
  %248 = load i32, i32* %var_0, align 4
  %249 = load i32, i32* %var_0, align 4
  %250 = load i32, i32* %var_1, align 4
  %251 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %250
  %252 = load i32, i32* %251, align 4
  %253 = mul i32 1, %252
  %254 = add i32 %249, %253
  store i32 %254, i32* %var_0, align 4
  br label %if_n28
if_n28:
  %255 = load i32, i32* %var_2, align 4
  %256 = load i32, i32* %var_2, align 4
  %257 = sdiv i32 %256, 2
  store i32 %257, i32* %var_2, align 4
  %258 = load i32, i32* %var_3, align 4
  %259 = load i32, i32* %var_3, align 4
  %260 = sdiv i32 %259, 2
  store i32 %260, i32* %var_3, align 4
  %261 = load i32, i32* %var_1, align 4
  %262 = load i32, i32* %var_1, align 4
  %263 = add i32 %262, 1
  store i32 %263, i32* %var_1, align 4
  br label %w_c27
w_n27:
  %264 = load i32, i32* %var_15, align 4
  %265 = load i32, i32* %var_0, align 4
  store i32 %265, i32* %var_15, align 4
  %266 = icmp sgt i32 1, 15
  br i1 %266, label %if_t30, label %if_f30
if_t30:
  %267 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  br label %if_n30
if_f30:
  %268 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %269 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %270 = load i32, i32* %var_2, align 4
  %271 = load i32, i32* %var_15, align 4
  %272 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %273 = load i32, i32* %272, align 4
  %274 = mul i32 %271, %273
  store i32 %274, i32* %var_2, align 4
  %275 = load i32, i32* %var_3, align 4
  store i32 65535, i32* %var_3, align 4
  br label %w_c31
w_c31:
  %276 = load i32, i32* %var_1, align 4
  %277 = icmp slt i32 %276, 16
  br i1 %277, label %w_b31, label %w_n31
w_b31:
  %278 = load i32, i32* %var_2, align 4
  %279 = srem i32 %278, 2
  %280 = icmp ne i32 %279, 0
  br i1 %280, label %and_next_33, label %if_n32
and_next_33:
  %281 = load i32, i32* %var_3, align 4
  %282 = srem i32 %281, 2
  %283 = icmp ne i32 %282, 0
  br i1 %283, label %if_t32, label %if_n32
if_t32:
  %284 = load i32, i32* %var_0, align 4
  %285 = load i32, i32* %var_0, align 4
  %286 = load i32, i32* %var_1, align 4
  %287 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %286
  %288 = load i32, i32* %287, align 4
  %289 = mul i32 1, %288
  %290 = add i32 %285, %289
  store i32 %290, i32* %var_0, align 4
  br label %if_n32
if_n32:
  %291 = load i32, i32* %var_2, align 4
  %292 = load i32, i32* %var_2, align 4
  %293 = sdiv i32 %292, 2
  store i32 %293, i32* %var_2, align 4
  %294 = load i32, i32* %var_3, align 4
  %295 = load i32, i32* %var_3, align 4
  %296 = sdiv i32 %295, 2
  store i32 %296, i32* %var_3, align 4
  %297 = load i32, i32* %var_1, align 4
  %298 = load i32, i32* %var_1, align 4
  %299 = add i32 %298, 1
  store i32 %299, i32* %var_1, align 4
  br label %w_c31
w_n31:
  br label %if_n30
if_n30:
  %300 = load i32, i32* %var_15, align 4
  %301 = load i32, i32* %var_0, align 4
  store i32 %301, i32* %var_15, align 4
  %302 = load i32, i32* %var_14, align 4
  %303 = load i32, i32* %var_16, align 4
  store i32 %303, i32* %var_14, align 4
  br label %w_c22
w_n22:
  %304 = load i32, i32* %var_0, align 4
  %305 = load i32, i32* %var_14, align 4
  store i32 %305, i32* %var_0, align 4
  %306 = load i32, i32* %var_8, align 4
  %307 = load i32, i32* %var_0, align 4
  store i32 %307, i32* %var_8, align 4
  %308 = load i32, i32* %var_2, align 4
  %309 = load i32, i32* %var_9, align 4
  store i32 %309, i32* %var_2, align 4
  %310 = load i32, i32* %var_3, align 4
  store i32 1, i32* %var_3, align 4
  %311 = load i32, i32* %var_3, align 4
  %312 = icmp sge i32 %311, 15
  br i1 %312, label %if_t34, label %if_f34
if_t34:
  %313 = load i32, i32* %var_2, align 4
  %314 = icmp slt i32 %313, 0
  br i1 %314, label %if_t35, label %if_f35
if_t35:
  %315 = load i32, i32* %var_0, align 4
  store i32 65535, i32* %var_0, align 4
  br label %if_n35
if_f35:
  %316 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  br label %if_n35
if_n35:
  br label %if_n34
if_f34:
  %317 = load i32, i32* %var_3, align 4
  %318 = icmp sgt i32 %317, 0
  br i1 %318, label %if_t36, label %if_f36
if_t36:
  %319 = load i32, i32* %var_2, align 4
  %320 = icmp sgt i32 %319, 32767
  br i1 %320, label %if_t37, label %if_f37
if_t37:
  %321 = load i32, i32* %var_2, align 4
  %322 = load i32, i32* %var_2, align 4
  %323 = load i32, i32* %var_3, align 4
  %324 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %323
  %325 = load i32, i32* %324, align 4
  %326 = sdiv i32 %322, %325
  store i32 %326, i32* %var_2, align 4
  %327 = load i32, i32* %var_0, align 4
  %328 = load i32, i32* %var_2, align 4
  %329 = add i32 %328, 65536
  %330 = load i32, i32* %var_3, align 4
  %331 = sub i32 15, %330
  %332 = add i32 %331, 1
  %333 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %332
  %334 = load i32, i32* %333, align 4
  %335 = sub i32 %329, %334
  store i32 %335, i32* %var_0, align 4
  br label %if_n37
if_f37:
  %336 = load i32, i32* %var_0, align 4
  %337 = load i32, i32* %var_2, align 4
  %338 = load i32, i32* %var_3, align 4
  %339 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %338
  %340 = load i32, i32* %339, align 4
  %341 = sdiv i32 %337, %340
  store i32 %341, i32* %var_0, align 4
  br label %if_n37
if_n37:
  br label %if_n36
if_f36:
  %342 = load i32, i32* %var_0, align 4
  %343 = load i32, i32* %var_2, align 4
  store i32 %343, i32* %var_0, align 4
  br label %if_n36
if_n36:
  br label %if_n34
if_n34:
  %344 = load i32, i32* %var_9, align 4
  %345 = load i32, i32* %var_0, align 4
  store i32 %345, i32* %var_9, align 4
  br label %w_c5
w_n5:
  %346 = load i32, i32* %var_0, align 4
  %347 = load i32, i32* %var_10, align 4
  store i32 %347, i32* %var_0, align 4
  %348 = load i32, i32* %var_7, align 4
  %349 = load i32, i32* %var_0, align 4
  store i32 %349, i32* %var_7, align 4
  br label %if_n4
if_n4:
  %var_17 = alloca i32, align 4
  %350 = load i32, i32* %var_5, align 4
  store i32 %350, i32* %var_17, align 4
  %var_18 = alloca i32, align 4
  %351 = load i32, i32* %var_5, align 4
  store i32 %351, i32* %var_18, align 4
  %var_19 = alloca i32, align 4
  store i32 0, i32* %var_19, align 4
  br label %w_c38
w_c38:
  %352 = load i32, i32* %var_18, align 4
  %353 = icmp ne i32 %352, 0
  br i1 %353, label %w_b38, label %w_n38
w_b38:
  %354 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %355 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %356 = load i32, i32* %var_2, align 4
  %357 = load i32, i32* %var_18, align 4
  store i32 %357, i32* %var_2, align 4
  %358 = load i32, i32* %var_3, align 4
  store i32 1, i32* %var_3, align 4
  br label %w_c39
w_c39:
  %359 = load i32, i32* %var_1, align 4
  %360 = icmp slt i32 %359, 16
  br i1 %360, label %w_b39, label %w_n39
w_b39:
  %361 = load i32, i32* %var_2, align 4
  %362 = srem i32 %361, 2
  %363 = icmp ne i32 %362, 0
  br i1 %363, label %and_next_41, label %if_n40
and_next_41:
  %364 = load i32, i32* %var_3, align 4
  %365 = srem i32 %364, 2
  %366 = icmp ne i32 %365, 0
  br i1 %366, label %if_t40, label %if_n40
if_t40:
  %367 = load i32, i32* %var_0, align 4
  %368 = load i32, i32* %var_0, align 4
  %369 = load i32, i32* %var_1, align 4
  %370 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %369
  %371 = load i32, i32* %370, align 4
  %372 = mul i32 1, %371
  %373 = add i32 %368, %372
  store i32 %373, i32* %var_0, align 4
  br label %if_n40
if_n40:
  %374 = load i32, i32* %var_2, align 4
  %375 = load i32, i32* %var_2, align 4
  %376 = sdiv i32 %375, 2
  store i32 %376, i32* %var_2, align 4
  %377 = load i32, i32* %var_3, align 4
  %378 = load i32, i32* %var_3, align 4
  %379 = sdiv i32 %378, 2
  store i32 %379, i32* %var_3, align 4
  %380 = load i32, i32* %var_1, align 4
  %381 = load i32, i32* %var_1, align 4
  %382 = add i32 %381, 1
  store i32 %382, i32* %var_1, align 4
  br label %w_c39
w_n39:
  %383 = load i32, i32* %var_0, align 4
  %384 = icmp ne i32 %383, 0
  br i1 %384, label %if_t42, label %if_n42
if_t42:
  %var_20 = alloca i32, align 4
  %385 = load i32, i32* %var_19, align 4
  store i32 %385, i32* %var_20, align 4
  %var_21 = alloca i32, align 4
  %386 = load i32, i32* %var_17, align 4
  store i32 %386, i32* %var_21, align 4
  %var_22 = alloca i32, align 4
  br label %w_c43
w_c43:
  %387 = load i32, i32* %var_21, align 4
  %388 = icmp ne i32 %387, 0
  br i1 %388, label %w_b43, label %w_n43
w_b43:
  %389 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %390 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %391 = load i32, i32* %var_2, align 4
  %392 = load i32, i32* %var_20, align 4
  store i32 %392, i32* %var_2, align 4
  %393 = load i32, i32* %var_3, align 4
  %394 = load i32, i32* %var_21, align 4
  store i32 %394, i32* %var_3, align 4
  br label %w_c44
w_c44:
  %395 = load i32, i32* %var_1, align 4
  %396 = icmp slt i32 %395, 16
  br i1 %396, label %w_b44, label %w_n44
w_b44:
  %397 = load i32, i32* %var_2, align 4
  %398 = srem i32 %397, 2
  %399 = icmp ne i32 %398, 0
  br i1 %399, label %if_t45, label %if_f45
if_t45:
  %400 = load i32, i32* %var_3, align 4
  %401 = srem i32 %400, 2
  %402 = icmp eq i32 %401, 0
  br i1 %402, label %if_t46, label %if_n46
if_t46:
  %403 = load i32, i32* %var_0, align 4
  %404 = load i32, i32* %var_0, align 4
  %405 = load i32, i32* %var_1, align 4
  %406 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %405
  %407 = load i32, i32* %406, align 4
  %408 = mul i32 1, %407
  %409 = add i32 %404, %408
  store i32 %409, i32* %var_0, align 4
  br label %if_n46
if_n46:
  br label %if_n45
if_f45:
  %410 = load i32, i32* %var_3, align 4
  %411 = srem i32 %410, 2
  %412 = icmp ne i32 %411, 0
  br i1 %412, label %if_t47, label %if_n47
if_t47:
  %413 = load i32, i32* %var_0, align 4
  %414 = load i32, i32* %var_0, align 4
  %415 = load i32, i32* %var_1, align 4
  %416 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %415
  %417 = load i32, i32* %416, align 4
  %418 = mul i32 1, %417
  %419 = add i32 %414, %418
  store i32 %419, i32* %var_0, align 4
  br label %if_n47
if_n47:
  br label %if_n45
if_n45:
  %420 = load i32, i32* %var_2, align 4
  %421 = load i32, i32* %var_2, align 4
  %422 = sdiv i32 %421, 2
  store i32 %422, i32* %var_2, align 4
  %423 = load i32, i32* %var_3, align 4
  %424 = load i32, i32* %var_3, align 4
  %425 = sdiv i32 %424, 2
  store i32 %425, i32* %var_3, align 4
  %426 = load i32, i32* %var_1, align 4
  %427 = load i32, i32* %var_1, align 4
  %428 = add i32 %427, 1
  store i32 %428, i32* %var_1, align 4
  br label %w_c44
w_n44:
  %429 = load i32, i32* %var_22, align 4
  %430 = load i32, i32* %var_0, align 4
  store i32 %430, i32* %var_22, align 4
  %431 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %432 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %433 = load i32, i32* %var_2, align 4
  %434 = load i32, i32* %var_20, align 4
  store i32 %434, i32* %var_2, align 4
  %435 = load i32, i32* %var_3, align 4
  %436 = load i32, i32* %var_21, align 4
  store i32 %436, i32* %var_3, align 4
  br label %w_c48
w_c48:
  %437 = load i32, i32* %var_1, align 4
  %438 = icmp slt i32 %437, 16
  br i1 %438, label %w_b48, label %w_n48
w_b48:
  %439 = load i32, i32* %var_2, align 4
  %440 = srem i32 %439, 2
  %441 = icmp ne i32 %440, 0
  br i1 %441, label %and_next_50, label %if_n49
and_next_50:
  %442 = load i32, i32* %var_3, align 4
  %443 = srem i32 %442, 2
  %444 = icmp ne i32 %443, 0
  br i1 %444, label %if_t49, label %if_n49
if_t49:
  %445 = load i32, i32* %var_0, align 4
  %446 = load i32, i32* %var_0, align 4
  %447 = load i32, i32* %var_1, align 4
  %448 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %447
  %449 = load i32, i32* %448, align 4
  %450 = mul i32 1, %449
  %451 = add i32 %446, %450
  store i32 %451, i32* %var_0, align 4
  br label %if_n49
if_n49:
  %452 = load i32, i32* %var_2, align 4
  %453 = load i32, i32* %var_2, align 4
  %454 = sdiv i32 %453, 2
  store i32 %454, i32* %var_2, align 4
  %455 = load i32, i32* %var_3, align 4
  %456 = load i32, i32* %var_3, align 4
  %457 = sdiv i32 %456, 2
  store i32 %457, i32* %var_3, align 4
  %458 = load i32, i32* %var_1, align 4
  %459 = load i32, i32* %var_1, align 4
  %460 = add i32 %459, 1
  store i32 %460, i32* %var_1, align 4
  br label %w_c48
w_n48:
  %461 = load i32, i32* %var_21, align 4
  %462 = load i32, i32* %var_0, align 4
  store i32 %462, i32* %var_21, align 4
  %463 = icmp sgt i32 1, 15
  br i1 %463, label %if_t51, label %if_f51
if_t51:
  %464 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  br label %if_n51
if_f51:
  %465 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %466 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %467 = load i32, i32* %var_2, align 4
  %468 = load i32, i32* %var_21, align 4
  %469 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %470 = load i32, i32* %469, align 4
  %471 = mul i32 %468, %470
  store i32 %471, i32* %var_2, align 4
  %472 = load i32, i32* %var_3, align 4
  store i32 65535, i32* %var_3, align 4
  br label %w_c52
w_c52:
  %473 = load i32, i32* %var_1, align 4
  %474 = icmp slt i32 %473, 16
  br i1 %474, label %w_b52, label %w_n52
w_b52:
  %475 = load i32, i32* %var_2, align 4
  %476 = srem i32 %475, 2
  %477 = icmp ne i32 %476, 0
  br i1 %477, label %and_next_54, label %if_n53
and_next_54:
  %478 = load i32, i32* %var_3, align 4
  %479 = srem i32 %478, 2
  %480 = icmp ne i32 %479, 0
  br i1 %480, label %if_t53, label %if_n53
if_t53:
  %481 = load i32, i32* %var_0, align 4
  %482 = load i32, i32* %var_0, align 4
  %483 = load i32, i32* %var_1, align 4
  %484 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %483
  %485 = load i32, i32* %484, align 4
  %486 = mul i32 1, %485
  %487 = add i32 %482, %486
  store i32 %487, i32* %var_0, align 4
  br label %if_n53
if_n53:
  %488 = load i32, i32* %var_2, align 4
  %489 = load i32, i32* %var_2, align 4
  %490 = sdiv i32 %489, 2
  store i32 %490, i32* %var_2, align 4
  %491 = load i32, i32* %var_3, align 4
  %492 = load i32, i32* %var_3, align 4
  %493 = sdiv i32 %492, 2
  store i32 %493, i32* %var_3, align 4
  %494 = load i32, i32* %var_1, align 4
  %495 = load i32, i32* %var_1, align 4
  %496 = add i32 %495, 1
  store i32 %496, i32* %var_1, align 4
  br label %w_c52
w_n52:
  br label %if_n51
if_n51:
  %497 = load i32, i32* %var_21, align 4
  %498 = load i32, i32* %var_0, align 4
  store i32 %498, i32* %var_21, align 4
  %499 = load i32, i32* %var_20, align 4
  %500 = load i32, i32* %var_22, align 4
  store i32 %500, i32* %var_20, align 4
  br label %w_c43
w_n43:
  %501 = load i32, i32* %var_0, align 4
  %502 = load i32, i32* %var_20, align 4
  store i32 %502, i32* %var_0, align 4
  %503 = load i32, i32* %var_19, align 4
  %504 = load i32, i32* %var_0, align 4
  store i32 %504, i32* %var_19, align 4
  br label %if_n42
if_n42:
  %var_23 = alloca i32, align 4
  %505 = load i32, i32* %var_17, align 4
  store i32 %505, i32* %var_23, align 4
  %var_24 = alloca i32, align 4
  %506 = load i32, i32* %var_17, align 4
  store i32 %506, i32* %var_24, align 4
  %var_25 = alloca i32, align 4
  br label %w_c55
w_c55:
  %507 = load i32, i32* %var_24, align 4
  %508 = icmp ne i32 %507, 0
  br i1 %508, label %w_b55, label %w_n55
w_b55:
  %509 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %510 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %511 = load i32, i32* %var_2, align 4
  %512 = load i32, i32* %var_23, align 4
  store i32 %512, i32* %var_2, align 4
  %513 = load i32, i32* %var_3, align 4
  %514 = load i32, i32* %var_24, align 4
  store i32 %514, i32* %var_3, align 4
  br label %w_c56
w_c56:
  %515 = load i32, i32* %var_1, align 4
  %516 = icmp slt i32 %515, 16
  br i1 %516, label %w_b56, label %w_n56
w_b56:
  %517 = load i32, i32* %var_2, align 4
  %518 = srem i32 %517, 2
  %519 = icmp ne i32 %518, 0
  br i1 %519, label %if_t57, label %if_f57
if_t57:
  %520 = load i32, i32* %var_3, align 4
  %521 = srem i32 %520, 2
  %522 = icmp eq i32 %521, 0
  br i1 %522, label %if_t58, label %if_n58
if_t58:
  %523 = load i32, i32* %var_0, align 4
  %524 = load i32, i32* %var_0, align 4
  %525 = load i32, i32* %var_1, align 4
  %526 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %525
  %527 = load i32, i32* %526, align 4
  %528 = mul i32 1, %527
  %529 = add i32 %524, %528
  store i32 %529, i32* %var_0, align 4
  br label %if_n58
if_n58:
  br label %if_n57
if_f57:
  %530 = load i32, i32* %var_3, align 4
  %531 = srem i32 %530, 2
  %532 = icmp ne i32 %531, 0
  br i1 %532, label %if_t59, label %if_n59
if_t59:
  %533 = load i32, i32* %var_0, align 4
  %534 = load i32, i32* %var_0, align 4
  %535 = load i32, i32* %var_1, align 4
  %536 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %535
  %537 = load i32, i32* %536, align 4
  %538 = mul i32 1, %537
  %539 = add i32 %534, %538
  store i32 %539, i32* %var_0, align 4
  br label %if_n59
if_n59:
  br label %if_n57
if_n57:
  %540 = load i32, i32* %var_2, align 4
  %541 = load i32, i32* %var_2, align 4
  %542 = sdiv i32 %541, 2
  store i32 %542, i32* %var_2, align 4
  %543 = load i32, i32* %var_3, align 4
  %544 = load i32, i32* %var_3, align 4
  %545 = sdiv i32 %544, 2
  store i32 %545, i32* %var_3, align 4
  %546 = load i32, i32* %var_1, align 4
  %547 = load i32, i32* %var_1, align 4
  %548 = add i32 %547, 1
  store i32 %548, i32* %var_1, align 4
  br label %w_c56
w_n56:
  %549 = load i32, i32* %var_25, align 4
  %550 = load i32, i32* %var_0, align 4
  store i32 %550, i32* %var_25, align 4
  %551 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %552 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %553 = load i32, i32* %var_2, align 4
  %554 = load i32, i32* %var_23, align 4
  store i32 %554, i32* %var_2, align 4
  %555 = load i32, i32* %var_3, align 4
  %556 = load i32, i32* %var_24, align 4
  store i32 %556, i32* %var_3, align 4
  br label %w_c60
w_c60:
  %557 = load i32, i32* %var_1, align 4
  %558 = icmp slt i32 %557, 16
  br i1 %558, label %w_b60, label %w_n60
w_b60:
  %559 = load i32, i32* %var_2, align 4
  %560 = srem i32 %559, 2
  %561 = icmp ne i32 %560, 0
  br i1 %561, label %and_next_62, label %if_n61
and_next_62:
  %562 = load i32, i32* %var_3, align 4
  %563 = srem i32 %562, 2
  %564 = icmp ne i32 %563, 0
  br i1 %564, label %if_t61, label %if_n61
if_t61:
  %565 = load i32, i32* %var_0, align 4
  %566 = load i32, i32* %var_0, align 4
  %567 = load i32, i32* %var_1, align 4
  %568 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %567
  %569 = load i32, i32* %568, align 4
  %570 = mul i32 1, %569
  %571 = add i32 %566, %570
  store i32 %571, i32* %var_0, align 4
  br label %if_n61
if_n61:
  %572 = load i32, i32* %var_2, align 4
  %573 = load i32, i32* %var_2, align 4
  %574 = sdiv i32 %573, 2
  store i32 %574, i32* %var_2, align 4
  %575 = load i32, i32* %var_3, align 4
  %576 = load i32, i32* %var_3, align 4
  %577 = sdiv i32 %576, 2
  store i32 %577, i32* %var_3, align 4
  %578 = load i32, i32* %var_1, align 4
  %579 = load i32, i32* %var_1, align 4
  %580 = add i32 %579, 1
  store i32 %580, i32* %var_1, align 4
  br label %w_c60
w_n60:
  %581 = load i32, i32* %var_24, align 4
  %582 = load i32, i32* %var_0, align 4
  store i32 %582, i32* %var_24, align 4
  %583 = icmp sgt i32 1, 15
  br i1 %583, label %if_t63, label %if_f63
if_t63:
  %584 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  br label %if_n63
if_f63:
  %585 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %586 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %587 = load i32, i32* %var_2, align 4
  %588 = load i32, i32* %var_24, align 4
  %589 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %590 = load i32, i32* %589, align 4
  %591 = mul i32 %588, %590
  store i32 %591, i32* %var_2, align 4
  %592 = load i32, i32* %var_3, align 4
  store i32 65535, i32* %var_3, align 4
  br label %w_c64
w_c64:
  %593 = load i32, i32* %var_1, align 4
  %594 = icmp slt i32 %593, 16
  br i1 %594, label %w_b64, label %w_n64
w_b64:
  %595 = load i32, i32* %var_2, align 4
  %596 = srem i32 %595, 2
  %597 = icmp ne i32 %596, 0
  br i1 %597, label %and_next_66, label %if_n65
and_next_66:
  %598 = load i32, i32* %var_3, align 4
  %599 = srem i32 %598, 2
  %600 = icmp ne i32 %599, 0
  br i1 %600, label %if_t65, label %if_n65
if_t65:
  %601 = load i32, i32* %var_0, align 4
  %602 = load i32, i32* %var_0, align 4
  %603 = load i32, i32* %var_1, align 4
  %604 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %603
  %605 = load i32, i32* %604, align 4
  %606 = mul i32 1, %605
  %607 = add i32 %602, %606
  store i32 %607, i32* %var_0, align 4
  br label %if_n65
if_n65:
  %608 = load i32, i32* %var_2, align 4
  %609 = load i32, i32* %var_2, align 4
  %610 = sdiv i32 %609, 2
  store i32 %610, i32* %var_2, align 4
  %611 = load i32, i32* %var_3, align 4
  %612 = load i32, i32* %var_3, align 4
  %613 = sdiv i32 %612, 2
  store i32 %613, i32* %var_3, align 4
  %614 = load i32, i32* %var_1, align 4
  %615 = load i32, i32* %var_1, align 4
  %616 = add i32 %615, 1
  store i32 %616, i32* %var_1, align 4
  br label %w_c64
w_n64:
  br label %if_n63
if_n63:
  %617 = load i32, i32* %var_24, align 4
  %618 = load i32, i32* %var_0, align 4
  store i32 %618, i32* %var_24, align 4
  %619 = load i32, i32* %var_23, align 4
  %620 = load i32, i32* %var_25, align 4
  store i32 %620, i32* %var_23, align 4
  br label %w_c55
w_n55:
  %621 = load i32, i32* %var_0, align 4
  %622 = load i32, i32* %var_23, align 4
  store i32 %622, i32* %var_0, align 4
  %623 = load i32, i32* %var_17, align 4
  %624 = load i32, i32* %var_0, align 4
  store i32 %624, i32* %var_17, align 4
  %625 = load i32, i32* %var_2, align 4
  %626 = load i32, i32* %var_18, align 4
  store i32 %626, i32* %var_2, align 4
  %627 = load i32, i32* %var_3, align 4
  store i32 1, i32* %var_3, align 4
  %628 = load i32, i32* %var_3, align 4
  %629 = icmp sge i32 %628, 15
  br i1 %629, label %if_t67, label %if_f67
if_t67:
  %630 = load i32, i32* %var_2, align 4
  %631 = icmp slt i32 %630, 0
  br i1 %631, label %if_t68, label %if_f68
if_t68:
  %632 = load i32, i32* %var_0, align 4
  store i32 65535, i32* %var_0, align 4
  br label %if_n68
if_f68:
  %633 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  br label %if_n68
if_n68:
  br label %if_n67
if_f67:
  %634 = load i32, i32* %var_3, align 4
  %635 = icmp sgt i32 %634, 0
  br i1 %635, label %if_t69, label %if_f69
if_t69:
  %636 = load i32, i32* %var_2, align 4
  %637 = icmp sgt i32 %636, 32767
  br i1 %637, label %if_t70, label %if_f70
if_t70:
  %638 = load i32, i32* %var_2, align 4
  %639 = load i32, i32* %var_2, align 4
  %640 = load i32, i32* %var_3, align 4
  %641 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %640
  %642 = load i32, i32* %641, align 4
  %643 = sdiv i32 %639, %642
  store i32 %643, i32* %var_2, align 4
  %644 = load i32, i32* %var_0, align 4
  %645 = load i32, i32* %var_2, align 4
  %646 = add i32 %645, 65536
  %647 = load i32, i32* %var_3, align 4
  %648 = sub i32 15, %647
  %649 = add i32 %648, 1
  %650 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %649
  %651 = load i32, i32* %650, align 4
  %652 = sub i32 %646, %651
  store i32 %652, i32* %var_0, align 4
  br label %if_n70
if_f70:
  %653 = load i32, i32* %var_0, align 4
  %654 = load i32, i32* %var_2, align 4
  %655 = load i32, i32* %var_3, align 4
  %656 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %655
  %657 = load i32, i32* %656, align 4
  %658 = sdiv i32 %654, %657
  store i32 %658, i32* %var_0, align 4
  br label %if_n70
if_n70:
  br label %if_n69
if_f69:
  %659 = load i32, i32* %var_0, align 4
  %660 = load i32, i32* %var_2, align 4
  store i32 %660, i32* %var_0, align 4
  br label %if_n69
if_n69:
  br label %if_n67
if_n67:
  %661 = load i32, i32* %var_18, align 4
  %662 = load i32, i32* %var_0, align 4
  store i32 %662, i32* %var_18, align 4
  br label %w_c38
w_n38:
  %663 = load i32, i32* %var_0, align 4
  %664 = load i32, i32* %var_19, align 4
  store i32 %664, i32* %var_0, align 4
  %665 = load i32, i32* %var_5, align 4
  %666 = load i32, i32* %var_0, align 4
  store i32 %666, i32* %var_5, align 4
  %667 = load i32, i32* %var_2, align 4
  %668 = load i32, i32* %var_6, align 4
  store i32 %668, i32* %var_2, align 4
  %669 = load i32, i32* %var_3, align 4
  store i32 1, i32* %var_3, align 4
  %670 = load i32, i32* %var_3, align 4
  %671 = icmp sge i32 %670, 15
  br i1 %671, label %if_t71, label %if_f71
if_t71:
  %672 = load i32, i32* %var_2, align 4
  %673 = icmp slt i32 %672, 0
  br i1 %673, label %if_t72, label %if_f72
if_t72:
  %674 = load i32, i32* %var_0, align 4
  store i32 65535, i32* %var_0, align 4
  br label %if_n72
if_f72:
  %675 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  br label %if_n72
if_n72:
  br label %if_n71
if_f71:
  %676 = load i32, i32* %var_3, align 4
  %677 = icmp sgt i32 %676, 0
  br i1 %677, label %if_t73, label %if_f73
if_t73:
  %678 = load i32, i32* %var_2, align 4
  %679 = icmp sgt i32 %678, 32767
  br i1 %679, label %if_t74, label %if_f74
if_t74:
  %680 = load i32, i32* %var_2, align 4
  %681 = load i32, i32* %var_2, align 4
  %682 = load i32, i32* %var_3, align 4
  %683 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %682
  %684 = load i32, i32* %683, align 4
  %685 = sdiv i32 %681, %684
  store i32 %685, i32* %var_2, align 4
  %686 = load i32, i32* %var_0, align 4
  %687 = load i32, i32* %var_2, align 4
  %688 = add i32 %687, 65536
  %689 = load i32, i32* %var_3, align 4
  %690 = sub i32 15, %689
  %691 = add i32 %690, 1
  %692 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %691
  %693 = load i32, i32* %692, align 4
  %694 = sub i32 %688, %693
  store i32 %694, i32* %var_0, align 4
  br label %if_n74
if_f74:
  %695 = load i32, i32* %var_0, align 4
  %696 = load i32, i32* %var_2, align 4
  %697 = load i32, i32* %var_3, align 4
  %698 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %697
  %699 = load i32, i32* %698, align 4
  %700 = sdiv i32 %696, %699
  store i32 %700, i32* %var_0, align 4
  br label %if_n74
if_n74:
  br label %if_n73
if_f73:
  %701 = load i32, i32* %var_0, align 4
  %702 = load i32, i32* %var_2, align 4
  store i32 %702, i32* %var_0, align 4
  br label %if_n73
if_n73:
  br label %if_n71
if_n71:
  %703 = load i32, i32* %var_6, align 4
  %704 = load i32, i32* %var_0, align 4
  store i32 %704, i32* %var_6, align 4
  br label %w_c0
w_n0:
  %705 = load i32, i32* %var_0, align 4
  %706 = load i32, i32* %var_7, align 4
  store i32 %706, i32* %var_0, align 4
  %707 = load i32, i32* %var_0, align 4
  call void @putint(i32 %707)
  call void @putch(i32 10)
  %var_26 = alloca i32, align 4
  store i32 2, i32* %var_26, align 4
  %var_27 = alloca i32, align 4
  store i32 1, i32* %var_27, align 4
  %var_28 = alloca i32, align 4
  store i32 1, i32* %var_28, align 4
  br label %w_c75
w_c75:
  %708 = load i32, i32* %var_27, align 4
  %709 = icmp sgt i32 %708, 0
  br i1 %709, label %w_b75, label %w_n75
w_b75:
  %710 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %711 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %712 = load i32, i32* %var_2, align 4
  %713 = load i32, i32* %var_27, align 4
  store i32 %713, i32* %var_2, align 4
  %714 = load i32, i32* %var_3, align 4
  store i32 1, i32* %var_3, align 4
  br label %w_c76
w_c76:
  %715 = load i32, i32* %var_1, align 4
  %716 = icmp slt i32 %715, 16
  br i1 %716, label %w_b76, label %w_n76
w_b76:
  %717 = load i32, i32* %var_2, align 4
  %718 = srem i32 %717, 2
  %719 = icmp ne i32 %718, 0
  br i1 %719, label %and_next_78, label %if_n77
and_next_78:
  %720 = load i32, i32* %var_3, align 4
  %721 = srem i32 %720, 2
  %722 = icmp ne i32 %721, 0
  br i1 %722, label %if_t77, label %if_n77
if_t77:
  %723 = load i32, i32* %var_0, align 4
  %724 = load i32, i32* %var_0, align 4
  %725 = load i32, i32* %var_1, align 4
  %726 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %725
  %727 = load i32, i32* %726, align 4
  %728 = mul i32 1, %727
  %729 = add i32 %724, %728
  store i32 %729, i32* %var_0, align 4
  br label %if_n77
if_n77:
  %730 = load i32, i32* %var_2, align 4
  %731 = load i32, i32* %var_2, align 4
  %732 = sdiv i32 %731, 2
  store i32 %732, i32* %var_2, align 4
  %733 = load i32, i32* %var_3, align 4
  %734 = load i32, i32* %var_3, align 4
  %735 = sdiv i32 %734, 2
  store i32 %735, i32* %var_3, align 4
  %736 = load i32, i32* %var_1, align 4
  %737 = load i32, i32* %var_1, align 4
  %738 = add i32 %737, 1
  store i32 %738, i32* %var_1, align 4
  br label %w_c76
w_n76:
  %739 = load i32, i32* %var_0, align 4
  %740 = icmp ne i32 %739, 0
  br i1 %740, label %if_t79, label %if_n79
if_t79:
  %var_29 = alloca i32, align 4
  %741 = load i32, i32* %var_28, align 4
  store i32 %741, i32* %var_29, align 4
  %var_30 = alloca i32, align 4
  %742 = load i32, i32* %var_26, align 4
  store i32 %742, i32* %var_30, align 4
  %var_31 = alloca i32, align 4
  store i32 0, i32* %var_31, align 4
  br label %w_c80
w_c80:
  %743 = load i32, i32* %var_30, align 4
  %744 = icmp ne i32 %743, 0
  br i1 %744, label %w_b80, label %w_n80
w_b80:
  %745 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %746 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %747 = load i32, i32* %var_2, align 4
  %748 = load i32, i32* %var_30, align 4
  store i32 %748, i32* %var_2, align 4
  %749 = load i32, i32* %var_3, align 4
  store i32 1, i32* %var_3, align 4
  br label %w_c81
w_c81:
  %750 = load i32, i32* %var_1, align 4
  %751 = icmp slt i32 %750, 16
  br i1 %751, label %w_b81, label %w_n81
w_b81:
  %752 = load i32, i32* %var_2, align 4
  %753 = srem i32 %752, 2
  %754 = icmp ne i32 %753, 0
  br i1 %754, label %and_next_83, label %if_n82
and_next_83:
  %755 = load i32, i32* %var_3, align 4
  %756 = srem i32 %755, 2
  %757 = icmp ne i32 %756, 0
  br i1 %757, label %if_t82, label %if_n82
if_t82:
  %758 = load i32, i32* %var_0, align 4
  %759 = load i32, i32* %var_0, align 4
  %760 = load i32, i32* %var_1, align 4
  %761 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %760
  %762 = load i32, i32* %761, align 4
  %763 = mul i32 1, %762
  %764 = add i32 %759, %763
  store i32 %764, i32* %var_0, align 4
  br label %if_n82
if_n82:
  %765 = load i32, i32* %var_2, align 4
  %766 = load i32, i32* %var_2, align 4
  %767 = sdiv i32 %766, 2
  store i32 %767, i32* %var_2, align 4
  %768 = load i32, i32* %var_3, align 4
  %769 = load i32, i32* %var_3, align 4
  %770 = sdiv i32 %769, 2
  store i32 %770, i32* %var_3, align 4
  %771 = load i32, i32* %var_1, align 4
  %772 = load i32, i32* %var_1, align 4
  %773 = add i32 %772, 1
  store i32 %773, i32* %var_1, align 4
  br label %w_c81
w_n81:
  %774 = load i32, i32* %var_0, align 4
  %775 = icmp ne i32 %774, 0
  br i1 %775, label %if_t84, label %if_n84
if_t84:
  %var_32 = alloca i32, align 4
  %776 = load i32, i32* %var_31, align 4
  store i32 %776, i32* %var_32, align 4
  %var_33 = alloca i32, align 4
  %777 = load i32, i32* %var_29, align 4
  store i32 %777, i32* %var_33, align 4
  %var_34 = alloca i32, align 4
  br label %w_c85
w_c85:
  %778 = load i32, i32* %var_33, align 4
  %779 = icmp ne i32 %778, 0
  br i1 %779, label %w_b85, label %w_n85
w_b85:
  %780 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %781 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %782 = load i32, i32* %var_2, align 4
  %783 = load i32, i32* %var_32, align 4
  store i32 %783, i32* %var_2, align 4
  %784 = load i32, i32* %var_3, align 4
  %785 = load i32, i32* %var_33, align 4
  store i32 %785, i32* %var_3, align 4
  br label %w_c86
w_c86:
  %786 = load i32, i32* %var_1, align 4
  %787 = icmp slt i32 %786, 16
  br i1 %787, label %w_b86, label %w_n86
w_b86:
  %788 = load i32, i32* %var_2, align 4
  %789 = srem i32 %788, 2
  %790 = icmp ne i32 %789, 0
  br i1 %790, label %if_t87, label %if_f87
if_t87:
  %791 = load i32, i32* %var_3, align 4
  %792 = srem i32 %791, 2
  %793 = icmp eq i32 %792, 0
  br i1 %793, label %if_t88, label %if_n88
if_t88:
  %794 = load i32, i32* %var_0, align 4
  %795 = load i32, i32* %var_0, align 4
  %796 = load i32, i32* %var_1, align 4
  %797 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %796
  %798 = load i32, i32* %797, align 4
  %799 = mul i32 1, %798
  %800 = add i32 %795, %799
  store i32 %800, i32* %var_0, align 4
  br label %if_n88
if_n88:
  br label %if_n87
if_f87:
  %801 = load i32, i32* %var_3, align 4
  %802 = srem i32 %801, 2
  %803 = icmp ne i32 %802, 0
  br i1 %803, label %if_t89, label %if_n89
if_t89:
  %804 = load i32, i32* %var_0, align 4
  %805 = load i32, i32* %var_0, align 4
  %806 = load i32, i32* %var_1, align 4
  %807 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %806
  %808 = load i32, i32* %807, align 4
  %809 = mul i32 1, %808
  %810 = add i32 %805, %809
  store i32 %810, i32* %var_0, align 4
  br label %if_n89
if_n89:
  br label %if_n87
if_n87:
  %811 = load i32, i32* %var_2, align 4
  %812 = load i32, i32* %var_2, align 4
  %813 = sdiv i32 %812, 2
  store i32 %813, i32* %var_2, align 4
  %814 = load i32, i32* %var_3, align 4
  %815 = load i32, i32* %var_3, align 4
  %816 = sdiv i32 %815, 2
  store i32 %816, i32* %var_3, align 4
  %817 = load i32, i32* %var_1, align 4
  %818 = load i32, i32* %var_1, align 4
  %819 = add i32 %818, 1
  store i32 %819, i32* %var_1, align 4
  br label %w_c86
w_n86:
  %820 = load i32, i32* %var_34, align 4
  %821 = load i32, i32* %var_0, align 4
  store i32 %821, i32* %var_34, align 4
  %822 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %823 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %824 = load i32, i32* %var_2, align 4
  %825 = load i32, i32* %var_32, align 4
  store i32 %825, i32* %var_2, align 4
  %826 = load i32, i32* %var_3, align 4
  %827 = load i32, i32* %var_33, align 4
  store i32 %827, i32* %var_3, align 4
  br label %w_c90
w_c90:
  %828 = load i32, i32* %var_1, align 4
  %829 = icmp slt i32 %828, 16
  br i1 %829, label %w_b90, label %w_n90
w_b90:
  %830 = load i32, i32* %var_2, align 4
  %831 = srem i32 %830, 2
  %832 = icmp ne i32 %831, 0
  br i1 %832, label %and_next_92, label %if_n91
and_next_92:
  %833 = load i32, i32* %var_3, align 4
  %834 = srem i32 %833, 2
  %835 = icmp ne i32 %834, 0
  br i1 %835, label %if_t91, label %if_n91
if_t91:
  %836 = load i32, i32* %var_0, align 4
  %837 = load i32, i32* %var_0, align 4
  %838 = load i32, i32* %var_1, align 4
  %839 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %838
  %840 = load i32, i32* %839, align 4
  %841 = mul i32 1, %840
  %842 = add i32 %837, %841
  store i32 %842, i32* %var_0, align 4
  br label %if_n91
if_n91:
  %843 = load i32, i32* %var_2, align 4
  %844 = load i32, i32* %var_2, align 4
  %845 = sdiv i32 %844, 2
  store i32 %845, i32* %var_2, align 4
  %846 = load i32, i32* %var_3, align 4
  %847 = load i32, i32* %var_3, align 4
  %848 = sdiv i32 %847, 2
  store i32 %848, i32* %var_3, align 4
  %849 = load i32, i32* %var_1, align 4
  %850 = load i32, i32* %var_1, align 4
  %851 = add i32 %850, 1
  store i32 %851, i32* %var_1, align 4
  br label %w_c90
w_n90:
  %852 = load i32, i32* %var_33, align 4
  %853 = load i32, i32* %var_0, align 4
  store i32 %853, i32* %var_33, align 4
  %854 = icmp sgt i32 1, 15
  br i1 %854, label %if_t93, label %if_f93
if_t93:
  %855 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  br label %if_n93
if_f93:
  %856 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %857 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %858 = load i32, i32* %var_2, align 4
  %859 = load i32, i32* %var_33, align 4
  %860 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %861 = load i32, i32* %860, align 4
  %862 = mul i32 %859, %861
  store i32 %862, i32* %var_2, align 4
  %863 = load i32, i32* %var_3, align 4
  store i32 65535, i32* %var_3, align 4
  br label %w_c94
w_c94:
  %864 = load i32, i32* %var_1, align 4
  %865 = icmp slt i32 %864, 16
  br i1 %865, label %w_b94, label %w_n94
w_b94:
  %866 = load i32, i32* %var_2, align 4
  %867 = srem i32 %866, 2
  %868 = icmp ne i32 %867, 0
  br i1 %868, label %and_next_96, label %if_n95
and_next_96:
  %869 = load i32, i32* %var_3, align 4
  %870 = srem i32 %869, 2
  %871 = icmp ne i32 %870, 0
  br i1 %871, label %if_t95, label %if_n95
if_t95:
  %872 = load i32, i32* %var_0, align 4
  %873 = load i32, i32* %var_0, align 4
  %874 = load i32, i32* %var_1, align 4
  %875 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %874
  %876 = load i32, i32* %875, align 4
  %877 = mul i32 1, %876
  %878 = add i32 %873, %877
  store i32 %878, i32* %var_0, align 4
  br label %if_n95
if_n95:
  %879 = load i32, i32* %var_2, align 4
  %880 = load i32, i32* %var_2, align 4
  %881 = sdiv i32 %880, 2
  store i32 %881, i32* %var_2, align 4
  %882 = load i32, i32* %var_3, align 4
  %883 = load i32, i32* %var_3, align 4
  %884 = sdiv i32 %883, 2
  store i32 %884, i32* %var_3, align 4
  %885 = load i32, i32* %var_1, align 4
  %886 = load i32, i32* %var_1, align 4
  %887 = add i32 %886, 1
  store i32 %887, i32* %var_1, align 4
  br label %w_c94
w_n94:
  br label %if_n93
if_n93:
  %888 = load i32, i32* %var_33, align 4
  %889 = load i32, i32* %var_0, align 4
  store i32 %889, i32* %var_33, align 4
  %890 = load i32, i32* %var_32, align 4
  %891 = load i32, i32* %var_34, align 4
  store i32 %891, i32* %var_32, align 4
  br label %w_c85
w_n85:
  %892 = load i32, i32* %var_0, align 4
  %893 = load i32, i32* %var_32, align 4
  store i32 %893, i32* %var_0, align 4
  %894 = load i32, i32* %var_31, align 4
  %895 = load i32, i32* %var_0, align 4
  store i32 %895, i32* %var_31, align 4
  br label %if_n84
if_n84:
  %var_35 = alloca i32, align 4
  %896 = load i32, i32* %var_29, align 4
  store i32 %896, i32* %var_35, align 4
  %var_36 = alloca i32, align 4
  %897 = load i32, i32* %var_29, align 4
  store i32 %897, i32* %var_36, align 4
  %var_37 = alloca i32, align 4
  br label %w_c97
w_c97:
  %898 = load i32, i32* %var_36, align 4
  %899 = icmp ne i32 %898, 0
  br i1 %899, label %w_b97, label %w_n97
w_b97:
  %900 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %901 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %902 = load i32, i32* %var_2, align 4
  %903 = load i32, i32* %var_35, align 4
  store i32 %903, i32* %var_2, align 4
  %904 = load i32, i32* %var_3, align 4
  %905 = load i32, i32* %var_36, align 4
  store i32 %905, i32* %var_3, align 4
  br label %w_c98
w_c98:
  %906 = load i32, i32* %var_1, align 4
  %907 = icmp slt i32 %906, 16
  br i1 %907, label %w_b98, label %w_n98
w_b98:
  %908 = load i32, i32* %var_2, align 4
  %909 = srem i32 %908, 2
  %910 = icmp ne i32 %909, 0
  br i1 %910, label %if_t99, label %if_f99
if_t99:
  %911 = load i32, i32* %var_3, align 4
  %912 = srem i32 %911, 2
  %913 = icmp eq i32 %912, 0
  br i1 %913, label %if_t100, label %if_n100
if_t100:
  %914 = load i32, i32* %var_0, align 4
  %915 = load i32, i32* %var_0, align 4
  %916 = load i32, i32* %var_1, align 4
  %917 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %916
  %918 = load i32, i32* %917, align 4
  %919 = mul i32 1, %918
  %920 = add i32 %915, %919
  store i32 %920, i32* %var_0, align 4
  br label %if_n100
if_n100:
  br label %if_n99
if_f99:
  %921 = load i32, i32* %var_3, align 4
  %922 = srem i32 %921, 2
  %923 = icmp ne i32 %922, 0
  br i1 %923, label %if_t101, label %if_n101
if_t101:
  %924 = load i32, i32* %var_0, align 4
  %925 = load i32, i32* %var_0, align 4
  %926 = load i32, i32* %var_1, align 4
  %927 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %926
  %928 = load i32, i32* %927, align 4
  %929 = mul i32 1, %928
  %930 = add i32 %925, %929
  store i32 %930, i32* %var_0, align 4
  br label %if_n101
if_n101:
  br label %if_n99
if_n99:
  %931 = load i32, i32* %var_2, align 4
  %932 = load i32, i32* %var_2, align 4
  %933 = sdiv i32 %932, 2
  store i32 %933, i32* %var_2, align 4
  %934 = load i32, i32* %var_3, align 4
  %935 = load i32, i32* %var_3, align 4
  %936 = sdiv i32 %935, 2
  store i32 %936, i32* %var_3, align 4
  %937 = load i32, i32* %var_1, align 4
  %938 = load i32, i32* %var_1, align 4
  %939 = add i32 %938, 1
  store i32 %939, i32* %var_1, align 4
  br label %w_c98
w_n98:
  %940 = load i32, i32* %var_37, align 4
  %941 = load i32, i32* %var_0, align 4
  store i32 %941, i32* %var_37, align 4
  %942 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %943 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %944 = load i32, i32* %var_2, align 4
  %945 = load i32, i32* %var_35, align 4
  store i32 %945, i32* %var_2, align 4
  %946 = load i32, i32* %var_3, align 4
  %947 = load i32, i32* %var_36, align 4
  store i32 %947, i32* %var_3, align 4
  br label %w_c102
w_c102:
  %948 = load i32, i32* %var_1, align 4
  %949 = icmp slt i32 %948, 16
  br i1 %949, label %w_b102, label %w_n102
w_b102:
  %950 = load i32, i32* %var_2, align 4
  %951 = srem i32 %950, 2
  %952 = icmp ne i32 %951, 0
  br i1 %952, label %and_next_104, label %if_n103
and_next_104:
  %953 = load i32, i32* %var_3, align 4
  %954 = srem i32 %953, 2
  %955 = icmp ne i32 %954, 0
  br i1 %955, label %if_t103, label %if_n103
if_t103:
  %956 = load i32, i32* %var_0, align 4
  %957 = load i32, i32* %var_0, align 4
  %958 = load i32, i32* %var_1, align 4
  %959 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %958
  %960 = load i32, i32* %959, align 4
  %961 = mul i32 1, %960
  %962 = add i32 %957, %961
  store i32 %962, i32* %var_0, align 4
  br label %if_n103
if_n103:
  %963 = load i32, i32* %var_2, align 4
  %964 = load i32, i32* %var_2, align 4
  %965 = sdiv i32 %964, 2
  store i32 %965, i32* %var_2, align 4
  %966 = load i32, i32* %var_3, align 4
  %967 = load i32, i32* %var_3, align 4
  %968 = sdiv i32 %967, 2
  store i32 %968, i32* %var_3, align 4
  %969 = load i32, i32* %var_1, align 4
  %970 = load i32, i32* %var_1, align 4
  %971 = add i32 %970, 1
  store i32 %971, i32* %var_1, align 4
  br label %w_c102
w_n102:
  %972 = load i32, i32* %var_36, align 4
  %973 = load i32, i32* %var_0, align 4
  store i32 %973, i32* %var_36, align 4
  %974 = icmp sgt i32 1, 15
  br i1 %974, label %if_t105, label %if_f105
if_t105:
  %975 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  br label %if_n105
if_f105:
  %976 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %977 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %978 = load i32, i32* %var_2, align 4
  %979 = load i32, i32* %var_36, align 4
  %980 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %981 = load i32, i32* %980, align 4
  %982 = mul i32 %979, %981
  store i32 %982, i32* %var_2, align 4
  %983 = load i32, i32* %var_3, align 4
  store i32 65535, i32* %var_3, align 4
  br label %w_c106
w_c106:
  %984 = load i32, i32* %var_1, align 4
  %985 = icmp slt i32 %984, 16
  br i1 %985, label %w_b106, label %w_n106
w_b106:
  %986 = load i32, i32* %var_2, align 4
  %987 = srem i32 %986, 2
  %988 = icmp ne i32 %987, 0
  br i1 %988, label %and_next_108, label %if_n107
and_next_108:
  %989 = load i32, i32* %var_3, align 4
  %990 = srem i32 %989, 2
  %991 = icmp ne i32 %990, 0
  br i1 %991, label %if_t107, label %if_n107
if_t107:
  %992 = load i32, i32* %var_0, align 4
  %993 = load i32, i32* %var_0, align 4
  %994 = load i32, i32* %var_1, align 4
  %995 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %994
  %996 = load i32, i32* %995, align 4
  %997 = mul i32 1, %996
  %998 = add i32 %993, %997
  store i32 %998, i32* %var_0, align 4
  br label %if_n107
if_n107:
  %999 = load i32, i32* %var_2, align 4
  %1000 = load i32, i32* %var_2, align 4
  %1001 = sdiv i32 %1000, 2
  store i32 %1001, i32* %var_2, align 4
  %1002 = load i32, i32* %var_3, align 4
  %1003 = load i32, i32* %var_3, align 4
  %1004 = sdiv i32 %1003, 2
  store i32 %1004, i32* %var_3, align 4
  %1005 = load i32, i32* %var_1, align 4
  %1006 = load i32, i32* %var_1, align 4
  %1007 = add i32 %1006, 1
  store i32 %1007, i32* %var_1, align 4
  br label %w_c106
w_n106:
  br label %if_n105
if_n105:
  %1008 = load i32, i32* %var_36, align 4
  %1009 = load i32, i32* %var_0, align 4
  store i32 %1009, i32* %var_36, align 4
  %1010 = load i32, i32* %var_35, align 4
  %1011 = load i32, i32* %var_37, align 4
  store i32 %1011, i32* %var_35, align 4
  br label %w_c97
w_n97:
  %1012 = load i32, i32* %var_0, align 4
  %1013 = load i32, i32* %var_35, align 4
  store i32 %1013, i32* %var_0, align 4
  %1014 = load i32, i32* %var_29, align 4
  %1015 = load i32, i32* %var_0, align 4
  store i32 %1015, i32* %var_29, align 4
  %1016 = load i32, i32* %var_2, align 4
  %1017 = load i32, i32* %var_30, align 4
  store i32 %1017, i32* %var_2, align 4
  %1018 = load i32, i32* %var_3, align 4
  store i32 1, i32* %var_3, align 4
  %1019 = load i32, i32* %var_3, align 4
  %1020 = icmp sge i32 %1019, 15
  br i1 %1020, label %if_t109, label %if_f109
if_t109:
  %1021 = load i32, i32* %var_2, align 4
  %1022 = icmp slt i32 %1021, 0
  br i1 %1022, label %if_t110, label %if_f110
if_t110:
  %1023 = load i32, i32* %var_0, align 4
  store i32 65535, i32* %var_0, align 4
  br label %if_n110
if_f110:
  %1024 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  br label %if_n110
if_n110:
  br label %if_n109
if_f109:
  %1025 = load i32, i32* %var_3, align 4
  %1026 = icmp sgt i32 %1025, 0
  br i1 %1026, label %if_t111, label %if_f111
if_t111:
  %1027 = load i32, i32* %var_2, align 4
  %1028 = icmp sgt i32 %1027, 32767
  br i1 %1028, label %if_t112, label %if_f112
if_t112:
  %1029 = load i32, i32* %var_2, align 4
  %1030 = load i32, i32* %var_2, align 4
  %1031 = load i32, i32* %var_3, align 4
  %1032 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1031
  %1033 = load i32, i32* %1032, align 4
  %1034 = sdiv i32 %1030, %1033
  store i32 %1034, i32* %var_2, align 4
  %1035 = load i32, i32* %var_0, align 4
  %1036 = load i32, i32* %var_2, align 4
  %1037 = add i32 %1036, 65536
  %1038 = load i32, i32* %var_3, align 4
  %1039 = sub i32 15, %1038
  %1040 = add i32 %1039, 1
  %1041 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1040
  %1042 = load i32, i32* %1041, align 4
  %1043 = sub i32 %1037, %1042
  store i32 %1043, i32* %var_0, align 4
  br label %if_n112
if_f112:
  %1044 = load i32, i32* %var_0, align 4
  %1045 = load i32, i32* %var_2, align 4
  %1046 = load i32, i32* %var_3, align 4
  %1047 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1046
  %1048 = load i32, i32* %1047, align 4
  %1049 = sdiv i32 %1045, %1048
  store i32 %1049, i32* %var_0, align 4
  br label %if_n112
if_n112:
  br label %if_n111
if_f111:
  %1050 = load i32, i32* %var_0, align 4
  %1051 = load i32, i32* %var_2, align 4
  store i32 %1051, i32* %var_0, align 4
  br label %if_n111
if_n111:
  br label %if_n109
if_n109:
  %1052 = load i32, i32* %var_30, align 4
  %1053 = load i32, i32* %var_0, align 4
  store i32 %1053, i32* %var_30, align 4
  br label %w_c80
w_n80:
  %1054 = load i32, i32* %var_0, align 4
  %1055 = load i32, i32* %var_31, align 4
  store i32 %1055, i32* %var_0, align 4
  %1056 = load i32, i32* %var_28, align 4
  %1057 = load i32, i32* %var_0, align 4
  store i32 %1057, i32* %var_28, align 4
  br label %if_n79
if_n79:
  %var_38 = alloca i32, align 4
  %1058 = load i32, i32* %var_26, align 4
  store i32 %1058, i32* %var_38, align 4
  %var_39 = alloca i32, align 4
  %1059 = load i32, i32* %var_26, align 4
  store i32 %1059, i32* %var_39, align 4
  %var_40 = alloca i32, align 4
  store i32 0, i32* %var_40, align 4
  br label %w_c113
w_c113:
  %1060 = load i32, i32* %var_39, align 4
  %1061 = icmp ne i32 %1060, 0
  br i1 %1061, label %w_b113, label %w_n113
w_b113:
  %1062 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %1063 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %1064 = load i32, i32* %var_2, align 4
  %1065 = load i32, i32* %var_39, align 4
  store i32 %1065, i32* %var_2, align 4
  %1066 = load i32, i32* %var_3, align 4
  store i32 1, i32* %var_3, align 4
  br label %w_c114
w_c114:
  %1067 = load i32, i32* %var_1, align 4
  %1068 = icmp slt i32 %1067, 16
  br i1 %1068, label %w_b114, label %w_n114
w_b114:
  %1069 = load i32, i32* %var_2, align 4
  %1070 = srem i32 %1069, 2
  %1071 = icmp ne i32 %1070, 0
  br i1 %1071, label %and_next_116, label %if_n115
and_next_116:
  %1072 = load i32, i32* %var_3, align 4
  %1073 = srem i32 %1072, 2
  %1074 = icmp ne i32 %1073, 0
  br i1 %1074, label %if_t115, label %if_n115
if_t115:
  %1075 = load i32, i32* %var_0, align 4
  %1076 = load i32, i32* %var_0, align 4
  %1077 = load i32, i32* %var_1, align 4
  %1078 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1077
  %1079 = load i32, i32* %1078, align 4
  %1080 = mul i32 1, %1079
  %1081 = add i32 %1076, %1080
  store i32 %1081, i32* %var_0, align 4
  br label %if_n115
if_n115:
  %1082 = load i32, i32* %var_2, align 4
  %1083 = load i32, i32* %var_2, align 4
  %1084 = sdiv i32 %1083, 2
  store i32 %1084, i32* %var_2, align 4
  %1085 = load i32, i32* %var_3, align 4
  %1086 = load i32, i32* %var_3, align 4
  %1087 = sdiv i32 %1086, 2
  store i32 %1087, i32* %var_3, align 4
  %1088 = load i32, i32* %var_1, align 4
  %1089 = load i32, i32* %var_1, align 4
  %1090 = add i32 %1089, 1
  store i32 %1090, i32* %var_1, align 4
  br label %w_c114
w_n114:
  %1091 = load i32, i32* %var_0, align 4
  %1092 = icmp ne i32 %1091, 0
  br i1 %1092, label %if_t117, label %if_n117
if_t117:
  %var_41 = alloca i32, align 4
  %1093 = load i32, i32* %var_40, align 4
  store i32 %1093, i32* %var_41, align 4
  %var_42 = alloca i32, align 4
  %1094 = load i32, i32* %var_38, align 4
  store i32 %1094, i32* %var_42, align 4
  %var_43 = alloca i32, align 4
  br label %w_c118
w_c118:
  %1095 = load i32, i32* %var_42, align 4
  %1096 = icmp ne i32 %1095, 0
  br i1 %1096, label %w_b118, label %w_n118
w_b118:
  %1097 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %1098 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %1099 = load i32, i32* %var_2, align 4
  %1100 = load i32, i32* %var_41, align 4
  store i32 %1100, i32* %var_2, align 4
  %1101 = load i32, i32* %var_3, align 4
  %1102 = load i32, i32* %var_42, align 4
  store i32 %1102, i32* %var_3, align 4
  br label %w_c119
w_c119:
  %1103 = load i32, i32* %var_1, align 4
  %1104 = icmp slt i32 %1103, 16
  br i1 %1104, label %w_b119, label %w_n119
w_b119:
  %1105 = load i32, i32* %var_2, align 4
  %1106 = srem i32 %1105, 2
  %1107 = icmp ne i32 %1106, 0
  br i1 %1107, label %if_t120, label %if_f120
if_t120:
  %1108 = load i32, i32* %var_3, align 4
  %1109 = srem i32 %1108, 2
  %1110 = icmp eq i32 %1109, 0
  br i1 %1110, label %if_t121, label %if_n121
if_t121:
  %1111 = load i32, i32* %var_0, align 4
  %1112 = load i32, i32* %var_0, align 4
  %1113 = load i32, i32* %var_1, align 4
  %1114 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1113
  %1115 = load i32, i32* %1114, align 4
  %1116 = mul i32 1, %1115
  %1117 = add i32 %1112, %1116
  store i32 %1117, i32* %var_0, align 4
  br label %if_n121
if_n121:
  br label %if_n120
if_f120:
  %1118 = load i32, i32* %var_3, align 4
  %1119 = srem i32 %1118, 2
  %1120 = icmp ne i32 %1119, 0
  br i1 %1120, label %if_t122, label %if_n122
if_t122:
  %1121 = load i32, i32* %var_0, align 4
  %1122 = load i32, i32* %var_0, align 4
  %1123 = load i32, i32* %var_1, align 4
  %1124 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1123
  %1125 = load i32, i32* %1124, align 4
  %1126 = mul i32 1, %1125
  %1127 = add i32 %1122, %1126
  store i32 %1127, i32* %var_0, align 4
  br label %if_n122
if_n122:
  br label %if_n120
if_n120:
  %1128 = load i32, i32* %var_2, align 4
  %1129 = load i32, i32* %var_2, align 4
  %1130 = sdiv i32 %1129, 2
  store i32 %1130, i32* %var_2, align 4
  %1131 = load i32, i32* %var_3, align 4
  %1132 = load i32, i32* %var_3, align 4
  %1133 = sdiv i32 %1132, 2
  store i32 %1133, i32* %var_3, align 4
  %1134 = load i32, i32* %var_1, align 4
  %1135 = load i32, i32* %var_1, align 4
  %1136 = add i32 %1135, 1
  store i32 %1136, i32* %var_1, align 4
  br label %w_c119
w_n119:
  %1137 = load i32, i32* %var_43, align 4
  %1138 = load i32, i32* %var_0, align 4
  store i32 %1138, i32* %var_43, align 4
  %1139 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %1140 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %1141 = load i32, i32* %var_2, align 4
  %1142 = load i32, i32* %var_41, align 4
  store i32 %1142, i32* %var_2, align 4
  %1143 = load i32, i32* %var_3, align 4
  %1144 = load i32, i32* %var_42, align 4
  store i32 %1144, i32* %var_3, align 4
  br label %w_c123
w_c123:
  %1145 = load i32, i32* %var_1, align 4
  %1146 = icmp slt i32 %1145, 16
  br i1 %1146, label %w_b123, label %w_n123
w_b123:
  %1147 = load i32, i32* %var_2, align 4
  %1148 = srem i32 %1147, 2
  %1149 = icmp ne i32 %1148, 0
  br i1 %1149, label %and_next_125, label %if_n124
and_next_125:
  %1150 = load i32, i32* %var_3, align 4
  %1151 = srem i32 %1150, 2
  %1152 = icmp ne i32 %1151, 0
  br i1 %1152, label %if_t124, label %if_n124
if_t124:
  %1153 = load i32, i32* %var_0, align 4
  %1154 = load i32, i32* %var_0, align 4
  %1155 = load i32, i32* %var_1, align 4
  %1156 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1155
  %1157 = load i32, i32* %1156, align 4
  %1158 = mul i32 1, %1157
  %1159 = add i32 %1154, %1158
  store i32 %1159, i32* %var_0, align 4
  br label %if_n124
if_n124:
  %1160 = load i32, i32* %var_2, align 4
  %1161 = load i32, i32* %var_2, align 4
  %1162 = sdiv i32 %1161, 2
  store i32 %1162, i32* %var_2, align 4
  %1163 = load i32, i32* %var_3, align 4
  %1164 = load i32, i32* %var_3, align 4
  %1165 = sdiv i32 %1164, 2
  store i32 %1165, i32* %var_3, align 4
  %1166 = load i32, i32* %var_1, align 4
  %1167 = load i32, i32* %var_1, align 4
  %1168 = add i32 %1167, 1
  store i32 %1168, i32* %var_1, align 4
  br label %w_c123
w_n123:
  %1169 = load i32, i32* %var_42, align 4
  %1170 = load i32, i32* %var_0, align 4
  store i32 %1170, i32* %var_42, align 4
  %1171 = icmp sgt i32 1, 15
  br i1 %1171, label %if_t126, label %if_f126
if_t126:
  %1172 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  br label %if_n126
if_f126:
  %1173 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %1174 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %1175 = load i32, i32* %var_2, align 4
  %1176 = load i32, i32* %var_42, align 4
  %1177 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %1178 = load i32, i32* %1177, align 4
  %1179 = mul i32 %1176, %1178
  store i32 %1179, i32* %var_2, align 4
  %1180 = load i32, i32* %var_3, align 4
  store i32 65535, i32* %var_3, align 4
  br label %w_c127
w_c127:
  %1181 = load i32, i32* %var_1, align 4
  %1182 = icmp slt i32 %1181, 16
  br i1 %1182, label %w_b127, label %w_n127
w_b127:
  %1183 = load i32, i32* %var_2, align 4
  %1184 = srem i32 %1183, 2
  %1185 = icmp ne i32 %1184, 0
  br i1 %1185, label %and_next_129, label %if_n128
and_next_129:
  %1186 = load i32, i32* %var_3, align 4
  %1187 = srem i32 %1186, 2
  %1188 = icmp ne i32 %1187, 0
  br i1 %1188, label %if_t128, label %if_n128
if_t128:
  %1189 = load i32, i32* %var_0, align 4
  %1190 = load i32, i32* %var_0, align 4
  %1191 = load i32, i32* %var_1, align 4
  %1192 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1191
  %1193 = load i32, i32* %1192, align 4
  %1194 = mul i32 1, %1193
  %1195 = add i32 %1190, %1194
  store i32 %1195, i32* %var_0, align 4
  br label %if_n128
if_n128:
  %1196 = load i32, i32* %var_2, align 4
  %1197 = load i32, i32* %var_2, align 4
  %1198 = sdiv i32 %1197, 2
  store i32 %1198, i32* %var_2, align 4
  %1199 = load i32, i32* %var_3, align 4
  %1200 = load i32, i32* %var_3, align 4
  %1201 = sdiv i32 %1200, 2
  store i32 %1201, i32* %var_3, align 4
  %1202 = load i32, i32* %var_1, align 4
  %1203 = load i32, i32* %var_1, align 4
  %1204 = add i32 %1203, 1
  store i32 %1204, i32* %var_1, align 4
  br label %w_c127
w_n127:
  br label %if_n126
if_n126:
  %1205 = load i32, i32* %var_42, align 4
  %1206 = load i32, i32* %var_0, align 4
  store i32 %1206, i32* %var_42, align 4
  %1207 = load i32, i32* %var_41, align 4
  %1208 = load i32, i32* %var_43, align 4
  store i32 %1208, i32* %var_41, align 4
  br label %w_c118
w_n118:
  %1209 = load i32, i32* %var_0, align 4
  %1210 = load i32, i32* %var_41, align 4
  store i32 %1210, i32* %var_0, align 4
  %1211 = load i32, i32* %var_40, align 4
  %1212 = load i32, i32* %var_0, align 4
  store i32 %1212, i32* %var_40, align 4
  br label %if_n117
if_n117:
  %var_44 = alloca i32, align 4
  %1213 = load i32, i32* %var_38, align 4
  store i32 %1213, i32* %var_44, align 4
  %var_45 = alloca i32, align 4
  %1214 = load i32, i32* %var_38, align 4
  store i32 %1214, i32* %var_45, align 4
  %var_46 = alloca i32, align 4
  br label %w_c130
w_c130:
  %1215 = load i32, i32* %var_45, align 4
  %1216 = icmp ne i32 %1215, 0
  br i1 %1216, label %w_b130, label %w_n130
w_b130:
  %1217 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %1218 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %1219 = load i32, i32* %var_2, align 4
  %1220 = load i32, i32* %var_44, align 4
  store i32 %1220, i32* %var_2, align 4
  %1221 = load i32, i32* %var_3, align 4
  %1222 = load i32, i32* %var_45, align 4
  store i32 %1222, i32* %var_3, align 4
  br label %w_c131
w_c131:
  %1223 = load i32, i32* %var_1, align 4
  %1224 = icmp slt i32 %1223, 16
  br i1 %1224, label %w_b131, label %w_n131
w_b131:
  %1225 = load i32, i32* %var_2, align 4
  %1226 = srem i32 %1225, 2
  %1227 = icmp ne i32 %1226, 0
  br i1 %1227, label %if_t132, label %if_f132
if_t132:
  %1228 = load i32, i32* %var_3, align 4
  %1229 = srem i32 %1228, 2
  %1230 = icmp eq i32 %1229, 0
  br i1 %1230, label %if_t133, label %if_n133
if_t133:
  %1231 = load i32, i32* %var_0, align 4
  %1232 = load i32, i32* %var_0, align 4
  %1233 = load i32, i32* %var_1, align 4
  %1234 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1233
  %1235 = load i32, i32* %1234, align 4
  %1236 = mul i32 1, %1235
  %1237 = add i32 %1232, %1236
  store i32 %1237, i32* %var_0, align 4
  br label %if_n133
if_n133:
  br label %if_n132
if_f132:
  %1238 = load i32, i32* %var_3, align 4
  %1239 = srem i32 %1238, 2
  %1240 = icmp ne i32 %1239, 0
  br i1 %1240, label %if_t134, label %if_n134
if_t134:
  %1241 = load i32, i32* %var_0, align 4
  %1242 = load i32, i32* %var_0, align 4
  %1243 = load i32, i32* %var_1, align 4
  %1244 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1243
  %1245 = load i32, i32* %1244, align 4
  %1246 = mul i32 1, %1245
  %1247 = add i32 %1242, %1246
  store i32 %1247, i32* %var_0, align 4
  br label %if_n134
if_n134:
  br label %if_n132
if_n132:
  %1248 = load i32, i32* %var_2, align 4
  %1249 = load i32, i32* %var_2, align 4
  %1250 = sdiv i32 %1249, 2
  store i32 %1250, i32* %var_2, align 4
  %1251 = load i32, i32* %var_3, align 4
  %1252 = load i32, i32* %var_3, align 4
  %1253 = sdiv i32 %1252, 2
  store i32 %1253, i32* %var_3, align 4
  %1254 = load i32, i32* %var_1, align 4
  %1255 = load i32, i32* %var_1, align 4
  %1256 = add i32 %1255, 1
  store i32 %1256, i32* %var_1, align 4
  br label %w_c131
w_n131:
  %1257 = load i32, i32* %var_46, align 4
  %1258 = load i32, i32* %var_0, align 4
  store i32 %1258, i32* %var_46, align 4
  %1259 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %1260 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %1261 = load i32, i32* %var_2, align 4
  %1262 = load i32, i32* %var_44, align 4
  store i32 %1262, i32* %var_2, align 4
  %1263 = load i32, i32* %var_3, align 4
  %1264 = load i32, i32* %var_45, align 4
  store i32 %1264, i32* %var_3, align 4
  br label %w_c135
w_c135:
  %1265 = load i32, i32* %var_1, align 4
  %1266 = icmp slt i32 %1265, 16
  br i1 %1266, label %w_b135, label %w_n135
w_b135:
  %1267 = load i32, i32* %var_2, align 4
  %1268 = srem i32 %1267, 2
  %1269 = icmp ne i32 %1268, 0
  br i1 %1269, label %and_next_137, label %if_n136
and_next_137:
  %1270 = load i32, i32* %var_3, align 4
  %1271 = srem i32 %1270, 2
  %1272 = icmp ne i32 %1271, 0
  br i1 %1272, label %if_t136, label %if_n136
if_t136:
  %1273 = load i32, i32* %var_0, align 4
  %1274 = load i32, i32* %var_0, align 4
  %1275 = load i32, i32* %var_1, align 4
  %1276 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1275
  %1277 = load i32, i32* %1276, align 4
  %1278 = mul i32 1, %1277
  %1279 = add i32 %1274, %1278
  store i32 %1279, i32* %var_0, align 4
  br label %if_n136
if_n136:
  %1280 = load i32, i32* %var_2, align 4
  %1281 = load i32, i32* %var_2, align 4
  %1282 = sdiv i32 %1281, 2
  store i32 %1282, i32* %var_2, align 4
  %1283 = load i32, i32* %var_3, align 4
  %1284 = load i32, i32* %var_3, align 4
  %1285 = sdiv i32 %1284, 2
  store i32 %1285, i32* %var_3, align 4
  %1286 = load i32, i32* %var_1, align 4
  %1287 = load i32, i32* %var_1, align 4
  %1288 = add i32 %1287, 1
  store i32 %1288, i32* %var_1, align 4
  br label %w_c135
w_n135:
  %1289 = load i32, i32* %var_45, align 4
  %1290 = load i32, i32* %var_0, align 4
  store i32 %1290, i32* %var_45, align 4
  %1291 = icmp sgt i32 1, 15
  br i1 %1291, label %if_t138, label %if_f138
if_t138:
  %1292 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  br label %if_n138
if_f138:
  %1293 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %1294 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %1295 = load i32, i32* %var_2, align 4
  %1296 = load i32, i32* %var_45, align 4
  %1297 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %1298 = load i32, i32* %1297, align 4
  %1299 = mul i32 %1296, %1298
  store i32 %1299, i32* %var_2, align 4
  %1300 = load i32, i32* %var_3, align 4
  store i32 65535, i32* %var_3, align 4
  br label %w_c139
w_c139:
  %1301 = load i32, i32* %var_1, align 4
  %1302 = icmp slt i32 %1301, 16
  br i1 %1302, label %w_b139, label %w_n139
w_b139:
  %1303 = load i32, i32* %var_2, align 4
  %1304 = srem i32 %1303, 2
  %1305 = icmp ne i32 %1304, 0
  br i1 %1305, label %and_next_141, label %if_n140
and_next_141:
  %1306 = load i32, i32* %var_3, align 4
  %1307 = srem i32 %1306, 2
  %1308 = icmp ne i32 %1307, 0
  br i1 %1308, label %if_t140, label %if_n140
if_t140:
  %1309 = load i32, i32* %var_0, align 4
  %1310 = load i32, i32* %var_0, align 4
  %1311 = load i32, i32* %var_1, align 4
  %1312 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1311
  %1313 = load i32, i32* %1312, align 4
  %1314 = mul i32 1, %1313
  %1315 = add i32 %1310, %1314
  store i32 %1315, i32* %var_0, align 4
  br label %if_n140
if_n140:
  %1316 = load i32, i32* %var_2, align 4
  %1317 = load i32, i32* %var_2, align 4
  %1318 = sdiv i32 %1317, 2
  store i32 %1318, i32* %var_2, align 4
  %1319 = load i32, i32* %var_3, align 4
  %1320 = load i32, i32* %var_3, align 4
  %1321 = sdiv i32 %1320, 2
  store i32 %1321, i32* %var_3, align 4
  %1322 = load i32, i32* %var_1, align 4
  %1323 = load i32, i32* %var_1, align 4
  %1324 = add i32 %1323, 1
  store i32 %1324, i32* %var_1, align 4
  br label %w_c139
w_n139:
  br label %if_n138
if_n138:
  %1325 = load i32, i32* %var_45, align 4
  %1326 = load i32, i32* %var_0, align 4
  store i32 %1326, i32* %var_45, align 4
  %1327 = load i32, i32* %var_44, align 4
  %1328 = load i32, i32* %var_46, align 4
  store i32 %1328, i32* %var_44, align 4
  br label %w_c130
w_n130:
  %1329 = load i32, i32* %var_0, align 4
  %1330 = load i32, i32* %var_44, align 4
  store i32 %1330, i32* %var_0, align 4
  %1331 = load i32, i32* %var_38, align 4
  %1332 = load i32, i32* %var_0, align 4
  store i32 %1332, i32* %var_38, align 4
  %1333 = load i32, i32* %var_2, align 4
  %1334 = load i32, i32* %var_39, align 4
  store i32 %1334, i32* %var_2, align 4
  %1335 = load i32, i32* %var_3, align 4
  store i32 1, i32* %var_3, align 4
  %1336 = load i32, i32* %var_3, align 4
  %1337 = icmp sge i32 %1336, 15
  br i1 %1337, label %if_t142, label %if_f142
if_t142:
  %1338 = load i32, i32* %var_2, align 4
  %1339 = icmp slt i32 %1338, 0
  br i1 %1339, label %if_t143, label %if_f143
if_t143:
  %1340 = load i32, i32* %var_0, align 4
  store i32 65535, i32* %var_0, align 4
  br label %if_n143
if_f143:
  %1341 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  br label %if_n143
if_n143:
  br label %if_n142
if_f142:
  %1342 = load i32, i32* %var_3, align 4
  %1343 = icmp sgt i32 %1342, 0
  br i1 %1343, label %if_t144, label %if_f144
if_t144:
  %1344 = load i32, i32* %var_2, align 4
  %1345 = icmp sgt i32 %1344, 32767
  br i1 %1345, label %if_t145, label %if_f145
if_t145:
  %1346 = load i32, i32* %var_2, align 4
  %1347 = load i32, i32* %var_2, align 4
  %1348 = load i32, i32* %var_3, align 4
  %1349 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1348
  %1350 = load i32, i32* %1349, align 4
  %1351 = sdiv i32 %1347, %1350
  store i32 %1351, i32* %var_2, align 4
  %1352 = load i32, i32* %var_0, align 4
  %1353 = load i32, i32* %var_2, align 4
  %1354 = add i32 %1353, 65536
  %1355 = load i32, i32* %var_3, align 4
  %1356 = sub i32 15, %1355
  %1357 = add i32 %1356, 1
  %1358 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1357
  %1359 = load i32, i32* %1358, align 4
  %1360 = sub i32 %1354, %1359
  store i32 %1360, i32* %var_0, align 4
  br label %if_n145
if_f145:
  %1361 = load i32, i32* %var_0, align 4
  %1362 = load i32, i32* %var_2, align 4
  %1363 = load i32, i32* %var_3, align 4
  %1364 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1363
  %1365 = load i32, i32* %1364, align 4
  %1366 = sdiv i32 %1362, %1365
  store i32 %1366, i32* %var_0, align 4
  br label %if_n145
if_n145:
  br label %if_n144
if_f144:
  %1367 = load i32, i32* %var_0, align 4
  %1368 = load i32, i32* %var_2, align 4
  store i32 %1368, i32* %var_0, align 4
  br label %if_n144
if_n144:
  br label %if_n142
if_n142:
  %1369 = load i32, i32* %var_39, align 4
  %1370 = load i32, i32* %var_0, align 4
  store i32 %1370, i32* %var_39, align 4
  br label %w_c113
w_n113:
  %1371 = load i32, i32* %var_0, align 4
  %1372 = load i32, i32* %var_40, align 4
  store i32 %1372, i32* %var_0, align 4
  %1373 = load i32, i32* %var_26, align 4
  %1374 = load i32, i32* %var_0, align 4
  store i32 %1374, i32* %var_26, align 4
  %1375 = load i32, i32* %var_2, align 4
  %1376 = load i32, i32* %var_27, align 4
  store i32 %1376, i32* %var_2, align 4
  %1377 = load i32, i32* %var_3, align 4
  store i32 1, i32* %var_3, align 4
  %1378 = load i32, i32* %var_3, align 4
  %1379 = icmp sge i32 %1378, 15
  br i1 %1379, label %if_t146, label %if_f146
if_t146:
  %1380 = load i32, i32* %var_2, align 4
  %1381 = icmp slt i32 %1380, 0
  br i1 %1381, label %if_t147, label %if_f147
if_t147:
  %1382 = load i32, i32* %var_0, align 4
  store i32 65535, i32* %var_0, align 4
  br label %if_n147
if_f147:
  %1383 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  br label %if_n147
if_n147:
  br label %if_n146
if_f146:
  %1384 = load i32, i32* %var_3, align 4
  %1385 = icmp sgt i32 %1384, 0
  br i1 %1385, label %if_t148, label %if_f148
if_t148:
  %1386 = load i32, i32* %var_2, align 4
  %1387 = icmp sgt i32 %1386, 32767
  br i1 %1387, label %if_t149, label %if_f149
if_t149:
  %1388 = load i32, i32* %var_2, align 4
  %1389 = load i32, i32* %var_2, align 4
  %1390 = load i32, i32* %var_3, align 4
  %1391 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1390
  %1392 = load i32, i32* %1391, align 4
  %1393 = sdiv i32 %1389, %1392
  store i32 %1393, i32* %var_2, align 4
  %1394 = load i32, i32* %var_0, align 4
  %1395 = load i32, i32* %var_2, align 4
  %1396 = add i32 %1395, 65536
  %1397 = load i32, i32* %var_3, align 4
  %1398 = sub i32 15, %1397
  %1399 = add i32 %1398, 1
  %1400 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1399
  %1401 = load i32, i32* %1400, align 4
  %1402 = sub i32 %1396, %1401
  store i32 %1402, i32* %var_0, align 4
  br label %if_n149
if_f149:
  %1403 = load i32, i32* %var_0, align 4
  %1404 = load i32, i32* %var_2, align 4
  %1405 = load i32, i32* %var_3, align 4
  %1406 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1405
  %1407 = load i32, i32* %1406, align 4
  %1408 = sdiv i32 %1404, %1407
  store i32 %1408, i32* %var_0, align 4
  br label %if_n149
if_n149:
  br label %if_n148
if_f148:
  %1409 = load i32, i32* %var_0, align 4
  %1410 = load i32, i32* %var_2, align 4
  store i32 %1410, i32* %var_0, align 4
  br label %if_n148
if_n148:
  br label %if_n146
if_n146:
  %1411 = load i32, i32* %var_27, align 4
  %1412 = load i32, i32* %var_0, align 4
  store i32 %1412, i32* %var_27, align 4
  br label %w_c75
w_n75:
  %1413 = load i32, i32* %var_0, align 4
  %1414 = load i32, i32* %var_28, align 4
  store i32 %1414, i32* %var_0, align 4
  %1415 = load i32, i32* %var_0, align 4
  call void @putint(i32 %1415)
  call void @putch(i32 10)
  %1416 = load i32, i32* %var_4, align 4
  store i32 2, i32* %var_4, align 4
  br label %w_c150
w_c150:
  %1417 = load i32, i32* %var_4, align 4
  %1418 = icmp slt i32 %1417, 16
  br i1 %1418, label %w_b150, label %w_n150
w_b150:
  %var_47 = alloca i32, align 4
  store i32 2, i32* %var_47, align 4
  %var_48 = alloca i32, align 4
  %1419 = load i32, i32* %var_4, align 4
  store i32 %1419, i32* %var_48, align 4
  %var_49 = alloca i32, align 4
  store i32 1, i32* %var_49, align 4
  br label %w_c151
w_c151:
  %1420 = load i32, i32* %var_48, align 4
  %1421 = icmp sgt i32 %1420, 0
  br i1 %1421, label %w_b151, label %w_n151
w_b151:
  %1422 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %1423 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %1424 = load i32, i32* %var_2, align 4
  %1425 = load i32, i32* %var_48, align 4
  store i32 %1425, i32* %var_2, align 4
  %1426 = load i32, i32* %var_3, align 4
  store i32 1, i32* %var_3, align 4
  br label %w_c152
w_c152:
  %1427 = load i32, i32* %var_1, align 4
  %1428 = icmp slt i32 %1427, 16
  br i1 %1428, label %w_b152, label %w_n152
w_b152:
  %1429 = load i32, i32* %var_2, align 4
  %1430 = srem i32 %1429, 2
  %1431 = icmp ne i32 %1430, 0
  br i1 %1431, label %and_next_154, label %if_n153
and_next_154:
  %1432 = load i32, i32* %var_3, align 4
  %1433 = srem i32 %1432, 2
  %1434 = icmp ne i32 %1433, 0
  br i1 %1434, label %if_t153, label %if_n153
if_t153:
  %1435 = load i32, i32* %var_0, align 4
  %1436 = load i32, i32* %var_0, align 4
  %1437 = load i32, i32* %var_1, align 4
  %1438 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1437
  %1439 = load i32, i32* %1438, align 4
  %1440 = mul i32 1, %1439
  %1441 = add i32 %1436, %1440
  store i32 %1441, i32* %var_0, align 4
  br label %if_n153
if_n153:
  %1442 = load i32, i32* %var_2, align 4
  %1443 = load i32, i32* %var_2, align 4
  %1444 = sdiv i32 %1443, 2
  store i32 %1444, i32* %var_2, align 4
  %1445 = load i32, i32* %var_3, align 4
  %1446 = load i32, i32* %var_3, align 4
  %1447 = sdiv i32 %1446, 2
  store i32 %1447, i32* %var_3, align 4
  %1448 = load i32, i32* %var_1, align 4
  %1449 = load i32, i32* %var_1, align 4
  %1450 = add i32 %1449, 1
  store i32 %1450, i32* %var_1, align 4
  br label %w_c152
w_n152:
  %1451 = load i32, i32* %var_0, align 4
  %1452 = icmp ne i32 %1451, 0
  br i1 %1452, label %if_t155, label %if_n155
if_t155:
  %var_50 = alloca i32, align 4
  %1453 = load i32, i32* %var_49, align 4
  store i32 %1453, i32* %var_50, align 4
  %var_51 = alloca i32, align 4
  %1454 = load i32, i32* %var_47, align 4
  store i32 %1454, i32* %var_51, align 4
  %var_52 = alloca i32, align 4
  store i32 0, i32* %var_52, align 4
  br label %w_c156
w_c156:
  %1455 = load i32, i32* %var_51, align 4
  %1456 = icmp ne i32 %1455, 0
  br i1 %1456, label %w_b156, label %w_n156
w_b156:
  %1457 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %1458 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %1459 = load i32, i32* %var_2, align 4
  %1460 = load i32, i32* %var_51, align 4
  store i32 %1460, i32* %var_2, align 4
  %1461 = load i32, i32* %var_3, align 4
  store i32 1, i32* %var_3, align 4
  br label %w_c157
w_c157:
  %1462 = load i32, i32* %var_1, align 4
  %1463 = icmp slt i32 %1462, 16
  br i1 %1463, label %w_b157, label %w_n157
w_b157:
  %1464 = load i32, i32* %var_2, align 4
  %1465 = srem i32 %1464, 2
  %1466 = icmp ne i32 %1465, 0
  br i1 %1466, label %and_next_159, label %if_n158
and_next_159:
  %1467 = load i32, i32* %var_3, align 4
  %1468 = srem i32 %1467, 2
  %1469 = icmp ne i32 %1468, 0
  br i1 %1469, label %if_t158, label %if_n158
if_t158:
  %1470 = load i32, i32* %var_0, align 4
  %1471 = load i32, i32* %var_0, align 4
  %1472 = load i32, i32* %var_1, align 4
  %1473 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1472
  %1474 = load i32, i32* %1473, align 4
  %1475 = mul i32 1, %1474
  %1476 = add i32 %1471, %1475
  store i32 %1476, i32* %var_0, align 4
  br label %if_n158
if_n158:
  %1477 = load i32, i32* %var_2, align 4
  %1478 = load i32, i32* %var_2, align 4
  %1479 = sdiv i32 %1478, 2
  store i32 %1479, i32* %var_2, align 4
  %1480 = load i32, i32* %var_3, align 4
  %1481 = load i32, i32* %var_3, align 4
  %1482 = sdiv i32 %1481, 2
  store i32 %1482, i32* %var_3, align 4
  %1483 = load i32, i32* %var_1, align 4
  %1484 = load i32, i32* %var_1, align 4
  %1485 = add i32 %1484, 1
  store i32 %1485, i32* %var_1, align 4
  br label %w_c157
w_n157:
  %1486 = load i32, i32* %var_0, align 4
  %1487 = icmp ne i32 %1486, 0
  br i1 %1487, label %if_t160, label %if_n160
if_t160:
  %var_53 = alloca i32, align 4
  %1488 = load i32, i32* %var_52, align 4
  store i32 %1488, i32* %var_53, align 4
  %var_54 = alloca i32, align 4
  %1489 = load i32, i32* %var_50, align 4
  store i32 %1489, i32* %var_54, align 4
  %var_55 = alloca i32, align 4
  br label %w_c161
w_c161:
  %1490 = load i32, i32* %var_54, align 4
  %1491 = icmp ne i32 %1490, 0
  br i1 %1491, label %w_b161, label %w_n161
w_b161:
  %1492 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %1493 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %1494 = load i32, i32* %var_2, align 4
  %1495 = load i32, i32* %var_53, align 4
  store i32 %1495, i32* %var_2, align 4
  %1496 = load i32, i32* %var_3, align 4
  %1497 = load i32, i32* %var_54, align 4
  store i32 %1497, i32* %var_3, align 4
  br label %w_c162
w_c162:
  %1498 = load i32, i32* %var_1, align 4
  %1499 = icmp slt i32 %1498, 16
  br i1 %1499, label %w_b162, label %w_n162
w_b162:
  %1500 = load i32, i32* %var_2, align 4
  %1501 = srem i32 %1500, 2
  %1502 = icmp ne i32 %1501, 0
  br i1 %1502, label %if_t163, label %if_f163
if_t163:
  %1503 = load i32, i32* %var_3, align 4
  %1504 = srem i32 %1503, 2
  %1505 = icmp eq i32 %1504, 0
  br i1 %1505, label %if_t164, label %if_n164
if_t164:
  %1506 = load i32, i32* %var_0, align 4
  %1507 = load i32, i32* %var_0, align 4
  %1508 = load i32, i32* %var_1, align 4
  %1509 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1508
  %1510 = load i32, i32* %1509, align 4
  %1511 = mul i32 1, %1510
  %1512 = add i32 %1507, %1511
  store i32 %1512, i32* %var_0, align 4
  br label %if_n164
if_n164:
  br label %if_n163
if_f163:
  %1513 = load i32, i32* %var_3, align 4
  %1514 = srem i32 %1513, 2
  %1515 = icmp ne i32 %1514, 0
  br i1 %1515, label %if_t165, label %if_n165
if_t165:
  %1516 = load i32, i32* %var_0, align 4
  %1517 = load i32, i32* %var_0, align 4
  %1518 = load i32, i32* %var_1, align 4
  %1519 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1518
  %1520 = load i32, i32* %1519, align 4
  %1521 = mul i32 1, %1520
  %1522 = add i32 %1517, %1521
  store i32 %1522, i32* %var_0, align 4
  br label %if_n165
if_n165:
  br label %if_n163
if_n163:
  %1523 = load i32, i32* %var_2, align 4
  %1524 = load i32, i32* %var_2, align 4
  %1525 = sdiv i32 %1524, 2
  store i32 %1525, i32* %var_2, align 4
  %1526 = load i32, i32* %var_3, align 4
  %1527 = load i32, i32* %var_3, align 4
  %1528 = sdiv i32 %1527, 2
  store i32 %1528, i32* %var_3, align 4
  %1529 = load i32, i32* %var_1, align 4
  %1530 = load i32, i32* %var_1, align 4
  %1531 = add i32 %1530, 1
  store i32 %1531, i32* %var_1, align 4
  br label %w_c162
w_n162:
  %1532 = load i32, i32* %var_55, align 4
  %1533 = load i32, i32* %var_0, align 4
  store i32 %1533, i32* %var_55, align 4
  %1534 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %1535 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %1536 = load i32, i32* %var_2, align 4
  %1537 = load i32, i32* %var_53, align 4
  store i32 %1537, i32* %var_2, align 4
  %1538 = load i32, i32* %var_3, align 4
  %1539 = load i32, i32* %var_54, align 4
  store i32 %1539, i32* %var_3, align 4
  br label %w_c166
w_c166:
  %1540 = load i32, i32* %var_1, align 4
  %1541 = icmp slt i32 %1540, 16
  br i1 %1541, label %w_b166, label %w_n166
w_b166:
  %1542 = load i32, i32* %var_2, align 4
  %1543 = srem i32 %1542, 2
  %1544 = icmp ne i32 %1543, 0
  br i1 %1544, label %and_next_168, label %if_n167
and_next_168:
  %1545 = load i32, i32* %var_3, align 4
  %1546 = srem i32 %1545, 2
  %1547 = icmp ne i32 %1546, 0
  br i1 %1547, label %if_t167, label %if_n167
if_t167:
  %1548 = load i32, i32* %var_0, align 4
  %1549 = load i32, i32* %var_0, align 4
  %1550 = load i32, i32* %var_1, align 4
  %1551 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1550
  %1552 = load i32, i32* %1551, align 4
  %1553 = mul i32 1, %1552
  %1554 = add i32 %1549, %1553
  store i32 %1554, i32* %var_0, align 4
  br label %if_n167
if_n167:
  %1555 = load i32, i32* %var_2, align 4
  %1556 = load i32, i32* %var_2, align 4
  %1557 = sdiv i32 %1556, 2
  store i32 %1557, i32* %var_2, align 4
  %1558 = load i32, i32* %var_3, align 4
  %1559 = load i32, i32* %var_3, align 4
  %1560 = sdiv i32 %1559, 2
  store i32 %1560, i32* %var_3, align 4
  %1561 = load i32, i32* %var_1, align 4
  %1562 = load i32, i32* %var_1, align 4
  %1563 = add i32 %1562, 1
  store i32 %1563, i32* %var_1, align 4
  br label %w_c166
w_n166:
  %1564 = load i32, i32* %var_54, align 4
  %1565 = load i32, i32* %var_0, align 4
  store i32 %1565, i32* %var_54, align 4
  %1566 = icmp sgt i32 1, 15
  br i1 %1566, label %if_t169, label %if_f169
if_t169:
  %1567 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  br label %if_n169
if_f169:
  %1568 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %1569 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %1570 = load i32, i32* %var_2, align 4
  %1571 = load i32, i32* %var_54, align 4
  %1572 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %1573 = load i32, i32* %1572, align 4
  %1574 = mul i32 %1571, %1573
  store i32 %1574, i32* %var_2, align 4
  %1575 = load i32, i32* %var_3, align 4
  store i32 65535, i32* %var_3, align 4
  br label %w_c170
w_c170:
  %1576 = load i32, i32* %var_1, align 4
  %1577 = icmp slt i32 %1576, 16
  br i1 %1577, label %w_b170, label %w_n170
w_b170:
  %1578 = load i32, i32* %var_2, align 4
  %1579 = srem i32 %1578, 2
  %1580 = icmp ne i32 %1579, 0
  br i1 %1580, label %and_next_172, label %if_n171
and_next_172:
  %1581 = load i32, i32* %var_3, align 4
  %1582 = srem i32 %1581, 2
  %1583 = icmp ne i32 %1582, 0
  br i1 %1583, label %if_t171, label %if_n171
if_t171:
  %1584 = load i32, i32* %var_0, align 4
  %1585 = load i32, i32* %var_0, align 4
  %1586 = load i32, i32* %var_1, align 4
  %1587 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1586
  %1588 = load i32, i32* %1587, align 4
  %1589 = mul i32 1, %1588
  %1590 = add i32 %1585, %1589
  store i32 %1590, i32* %var_0, align 4
  br label %if_n171
if_n171:
  %1591 = load i32, i32* %var_2, align 4
  %1592 = load i32, i32* %var_2, align 4
  %1593 = sdiv i32 %1592, 2
  store i32 %1593, i32* %var_2, align 4
  %1594 = load i32, i32* %var_3, align 4
  %1595 = load i32, i32* %var_3, align 4
  %1596 = sdiv i32 %1595, 2
  store i32 %1596, i32* %var_3, align 4
  %1597 = load i32, i32* %var_1, align 4
  %1598 = load i32, i32* %var_1, align 4
  %1599 = add i32 %1598, 1
  store i32 %1599, i32* %var_1, align 4
  br label %w_c170
w_n170:
  br label %if_n169
if_n169:
  %1600 = load i32, i32* %var_54, align 4
  %1601 = load i32, i32* %var_0, align 4
  store i32 %1601, i32* %var_54, align 4
  %1602 = load i32, i32* %var_53, align 4
  %1603 = load i32, i32* %var_55, align 4
  store i32 %1603, i32* %var_53, align 4
  br label %w_c161
w_n161:
  %1604 = load i32, i32* %var_0, align 4
  %1605 = load i32, i32* %var_53, align 4
  store i32 %1605, i32* %var_0, align 4
  %1606 = load i32, i32* %var_52, align 4
  %1607 = load i32, i32* %var_0, align 4
  store i32 %1607, i32* %var_52, align 4
  br label %if_n160
if_n160:
  %var_56 = alloca i32, align 4
  %1608 = load i32, i32* %var_50, align 4
  store i32 %1608, i32* %var_56, align 4
  %var_57 = alloca i32, align 4
  %1609 = load i32, i32* %var_50, align 4
  store i32 %1609, i32* %var_57, align 4
  %var_58 = alloca i32, align 4
  br label %w_c173
w_c173:
  %1610 = load i32, i32* %var_57, align 4
  %1611 = icmp ne i32 %1610, 0
  br i1 %1611, label %w_b173, label %w_n173
w_b173:
  %1612 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %1613 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %1614 = load i32, i32* %var_2, align 4
  %1615 = load i32, i32* %var_56, align 4
  store i32 %1615, i32* %var_2, align 4
  %1616 = load i32, i32* %var_3, align 4
  %1617 = load i32, i32* %var_57, align 4
  store i32 %1617, i32* %var_3, align 4
  br label %w_c174
w_c174:
  %1618 = load i32, i32* %var_1, align 4
  %1619 = icmp slt i32 %1618, 16
  br i1 %1619, label %w_b174, label %w_n174
w_b174:
  %1620 = load i32, i32* %var_2, align 4
  %1621 = srem i32 %1620, 2
  %1622 = icmp ne i32 %1621, 0
  br i1 %1622, label %if_t175, label %if_f175
if_t175:
  %1623 = load i32, i32* %var_3, align 4
  %1624 = srem i32 %1623, 2
  %1625 = icmp eq i32 %1624, 0
  br i1 %1625, label %if_t176, label %if_n176
if_t176:
  %1626 = load i32, i32* %var_0, align 4
  %1627 = load i32, i32* %var_0, align 4
  %1628 = load i32, i32* %var_1, align 4
  %1629 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1628
  %1630 = load i32, i32* %1629, align 4
  %1631 = mul i32 1, %1630
  %1632 = add i32 %1627, %1631
  store i32 %1632, i32* %var_0, align 4
  br label %if_n176
if_n176:
  br label %if_n175
if_f175:
  %1633 = load i32, i32* %var_3, align 4
  %1634 = srem i32 %1633, 2
  %1635 = icmp ne i32 %1634, 0
  br i1 %1635, label %if_t177, label %if_n177
if_t177:
  %1636 = load i32, i32* %var_0, align 4
  %1637 = load i32, i32* %var_0, align 4
  %1638 = load i32, i32* %var_1, align 4
  %1639 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1638
  %1640 = load i32, i32* %1639, align 4
  %1641 = mul i32 1, %1640
  %1642 = add i32 %1637, %1641
  store i32 %1642, i32* %var_0, align 4
  br label %if_n177
if_n177:
  br label %if_n175
if_n175:
  %1643 = load i32, i32* %var_2, align 4
  %1644 = load i32, i32* %var_2, align 4
  %1645 = sdiv i32 %1644, 2
  store i32 %1645, i32* %var_2, align 4
  %1646 = load i32, i32* %var_3, align 4
  %1647 = load i32, i32* %var_3, align 4
  %1648 = sdiv i32 %1647, 2
  store i32 %1648, i32* %var_3, align 4
  %1649 = load i32, i32* %var_1, align 4
  %1650 = load i32, i32* %var_1, align 4
  %1651 = add i32 %1650, 1
  store i32 %1651, i32* %var_1, align 4
  br label %w_c174
w_n174:
  %1652 = load i32, i32* %var_58, align 4
  %1653 = load i32, i32* %var_0, align 4
  store i32 %1653, i32* %var_58, align 4
  %1654 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %1655 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %1656 = load i32, i32* %var_2, align 4
  %1657 = load i32, i32* %var_56, align 4
  store i32 %1657, i32* %var_2, align 4
  %1658 = load i32, i32* %var_3, align 4
  %1659 = load i32, i32* %var_57, align 4
  store i32 %1659, i32* %var_3, align 4
  br label %w_c178
w_c178:
  %1660 = load i32, i32* %var_1, align 4
  %1661 = icmp slt i32 %1660, 16
  br i1 %1661, label %w_b178, label %w_n178
w_b178:
  %1662 = load i32, i32* %var_2, align 4
  %1663 = srem i32 %1662, 2
  %1664 = icmp ne i32 %1663, 0
  br i1 %1664, label %and_next_180, label %if_n179
and_next_180:
  %1665 = load i32, i32* %var_3, align 4
  %1666 = srem i32 %1665, 2
  %1667 = icmp ne i32 %1666, 0
  br i1 %1667, label %if_t179, label %if_n179
if_t179:
  %1668 = load i32, i32* %var_0, align 4
  %1669 = load i32, i32* %var_0, align 4
  %1670 = load i32, i32* %var_1, align 4
  %1671 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1670
  %1672 = load i32, i32* %1671, align 4
  %1673 = mul i32 1, %1672
  %1674 = add i32 %1669, %1673
  store i32 %1674, i32* %var_0, align 4
  br label %if_n179
if_n179:
  %1675 = load i32, i32* %var_2, align 4
  %1676 = load i32, i32* %var_2, align 4
  %1677 = sdiv i32 %1676, 2
  store i32 %1677, i32* %var_2, align 4
  %1678 = load i32, i32* %var_3, align 4
  %1679 = load i32, i32* %var_3, align 4
  %1680 = sdiv i32 %1679, 2
  store i32 %1680, i32* %var_3, align 4
  %1681 = load i32, i32* %var_1, align 4
  %1682 = load i32, i32* %var_1, align 4
  %1683 = add i32 %1682, 1
  store i32 %1683, i32* %var_1, align 4
  br label %w_c178
w_n178:
  %1684 = load i32, i32* %var_57, align 4
  %1685 = load i32, i32* %var_0, align 4
  store i32 %1685, i32* %var_57, align 4
  %1686 = icmp sgt i32 1, 15
  br i1 %1686, label %if_t181, label %if_f181
if_t181:
  %1687 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  br label %if_n181
if_f181:
  %1688 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %1689 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %1690 = load i32, i32* %var_2, align 4
  %1691 = load i32, i32* %var_57, align 4
  %1692 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %1693 = load i32, i32* %1692, align 4
  %1694 = mul i32 %1691, %1693
  store i32 %1694, i32* %var_2, align 4
  %1695 = load i32, i32* %var_3, align 4
  store i32 65535, i32* %var_3, align 4
  br label %w_c182
w_c182:
  %1696 = load i32, i32* %var_1, align 4
  %1697 = icmp slt i32 %1696, 16
  br i1 %1697, label %w_b182, label %w_n182
w_b182:
  %1698 = load i32, i32* %var_2, align 4
  %1699 = srem i32 %1698, 2
  %1700 = icmp ne i32 %1699, 0
  br i1 %1700, label %and_next_184, label %if_n183
and_next_184:
  %1701 = load i32, i32* %var_3, align 4
  %1702 = srem i32 %1701, 2
  %1703 = icmp ne i32 %1702, 0
  br i1 %1703, label %if_t183, label %if_n183
if_t183:
  %1704 = load i32, i32* %var_0, align 4
  %1705 = load i32, i32* %var_0, align 4
  %1706 = load i32, i32* %var_1, align 4
  %1707 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1706
  %1708 = load i32, i32* %1707, align 4
  %1709 = mul i32 1, %1708
  %1710 = add i32 %1705, %1709
  store i32 %1710, i32* %var_0, align 4
  br label %if_n183
if_n183:
  %1711 = load i32, i32* %var_2, align 4
  %1712 = load i32, i32* %var_2, align 4
  %1713 = sdiv i32 %1712, 2
  store i32 %1713, i32* %var_2, align 4
  %1714 = load i32, i32* %var_3, align 4
  %1715 = load i32, i32* %var_3, align 4
  %1716 = sdiv i32 %1715, 2
  store i32 %1716, i32* %var_3, align 4
  %1717 = load i32, i32* %var_1, align 4
  %1718 = load i32, i32* %var_1, align 4
  %1719 = add i32 %1718, 1
  store i32 %1719, i32* %var_1, align 4
  br label %w_c182
w_n182:
  br label %if_n181
if_n181:
  %1720 = load i32, i32* %var_57, align 4
  %1721 = load i32, i32* %var_0, align 4
  store i32 %1721, i32* %var_57, align 4
  %1722 = load i32, i32* %var_56, align 4
  %1723 = load i32, i32* %var_58, align 4
  store i32 %1723, i32* %var_56, align 4
  br label %w_c173
w_n173:
  %1724 = load i32, i32* %var_0, align 4
  %1725 = load i32, i32* %var_56, align 4
  store i32 %1725, i32* %var_0, align 4
  %1726 = load i32, i32* %var_50, align 4
  %1727 = load i32, i32* %var_0, align 4
  store i32 %1727, i32* %var_50, align 4
  %1728 = load i32, i32* %var_2, align 4
  %1729 = load i32, i32* %var_51, align 4
  store i32 %1729, i32* %var_2, align 4
  %1730 = load i32, i32* %var_3, align 4
  store i32 1, i32* %var_3, align 4
  %1731 = load i32, i32* %var_3, align 4
  %1732 = icmp sge i32 %1731, 15
  br i1 %1732, label %if_t185, label %if_f185
if_t185:
  %1733 = load i32, i32* %var_2, align 4
  %1734 = icmp slt i32 %1733, 0
  br i1 %1734, label %if_t186, label %if_f186
if_t186:
  %1735 = load i32, i32* %var_0, align 4
  store i32 65535, i32* %var_0, align 4
  br label %if_n186
if_f186:
  %1736 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  br label %if_n186
if_n186:
  br label %if_n185
if_f185:
  %1737 = load i32, i32* %var_3, align 4
  %1738 = icmp sgt i32 %1737, 0
  br i1 %1738, label %if_t187, label %if_f187
if_t187:
  %1739 = load i32, i32* %var_2, align 4
  %1740 = icmp sgt i32 %1739, 32767
  br i1 %1740, label %if_t188, label %if_f188
if_t188:
  %1741 = load i32, i32* %var_2, align 4
  %1742 = load i32, i32* %var_2, align 4
  %1743 = load i32, i32* %var_3, align 4
  %1744 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1743
  %1745 = load i32, i32* %1744, align 4
  %1746 = sdiv i32 %1742, %1745
  store i32 %1746, i32* %var_2, align 4
  %1747 = load i32, i32* %var_0, align 4
  %1748 = load i32, i32* %var_2, align 4
  %1749 = add i32 %1748, 65536
  %1750 = load i32, i32* %var_3, align 4
  %1751 = sub i32 15, %1750
  %1752 = add i32 %1751, 1
  %1753 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1752
  %1754 = load i32, i32* %1753, align 4
  %1755 = sub i32 %1749, %1754
  store i32 %1755, i32* %var_0, align 4
  br label %if_n188
if_f188:
  %1756 = load i32, i32* %var_0, align 4
  %1757 = load i32, i32* %var_2, align 4
  %1758 = load i32, i32* %var_3, align 4
  %1759 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1758
  %1760 = load i32, i32* %1759, align 4
  %1761 = sdiv i32 %1757, %1760
  store i32 %1761, i32* %var_0, align 4
  br label %if_n188
if_n188:
  br label %if_n187
if_f187:
  %1762 = load i32, i32* %var_0, align 4
  %1763 = load i32, i32* %var_2, align 4
  store i32 %1763, i32* %var_0, align 4
  br label %if_n187
if_n187:
  br label %if_n185
if_n185:
  %1764 = load i32, i32* %var_51, align 4
  %1765 = load i32, i32* %var_0, align 4
  store i32 %1765, i32* %var_51, align 4
  br label %w_c156
w_n156:
  %1766 = load i32, i32* %var_0, align 4
  %1767 = load i32, i32* %var_52, align 4
  store i32 %1767, i32* %var_0, align 4
  %1768 = load i32, i32* %var_49, align 4
  %1769 = load i32, i32* %var_0, align 4
  store i32 %1769, i32* %var_49, align 4
  br label %if_n155
if_n155:
  %var_59 = alloca i32, align 4
  %1770 = load i32, i32* %var_47, align 4
  store i32 %1770, i32* %var_59, align 4
  %var_60 = alloca i32, align 4
  %1771 = load i32, i32* %var_47, align 4
  store i32 %1771, i32* %var_60, align 4
  %var_61 = alloca i32, align 4
  store i32 0, i32* %var_61, align 4
  br label %w_c189
w_c189:
  %1772 = load i32, i32* %var_60, align 4
  %1773 = icmp ne i32 %1772, 0
  br i1 %1773, label %w_b189, label %w_n189
w_b189:
  %1774 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %1775 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %1776 = load i32, i32* %var_2, align 4
  %1777 = load i32, i32* %var_60, align 4
  store i32 %1777, i32* %var_2, align 4
  %1778 = load i32, i32* %var_3, align 4
  store i32 1, i32* %var_3, align 4
  br label %w_c190
w_c190:
  %1779 = load i32, i32* %var_1, align 4
  %1780 = icmp slt i32 %1779, 16
  br i1 %1780, label %w_b190, label %w_n190
w_b190:
  %1781 = load i32, i32* %var_2, align 4
  %1782 = srem i32 %1781, 2
  %1783 = icmp ne i32 %1782, 0
  br i1 %1783, label %and_next_192, label %if_n191
and_next_192:
  %1784 = load i32, i32* %var_3, align 4
  %1785 = srem i32 %1784, 2
  %1786 = icmp ne i32 %1785, 0
  br i1 %1786, label %if_t191, label %if_n191
if_t191:
  %1787 = load i32, i32* %var_0, align 4
  %1788 = load i32, i32* %var_0, align 4
  %1789 = load i32, i32* %var_1, align 4
  %1790 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1789
  %1791 = load i32, i32* %1790, align 4
  %1792 = mul i32 1, %1791
  %1793 = add i32 %1788, %1792
  store i32 %1793, i32* %var_0, align 4
  br label %if_n191
if_n191:
  %1794 = load i32, i32* %var_2, align 4
  %1795 = load i32, i32* %var_2, align 4
  %1796 = sdiv i32 %1795, 2
  store i32 %1796, i32* %var_2, align 4
  %1797 = load i32, i32* %var_3, align 4
  %1798 = load i32, i32* %var_3, align 4
  %1799 = sdiv i32 %1798, 2
  store i32 %1799, i32* %var_3, align 4
  %1800 = load i32, i32* %var_1, align 4
  %1801 = load i32, i32* %var_1, align 4
  %1802 = add i32 %1801, 1
  store i32 %1802, i32* %var_1, align 4
  br label %w_c190
w_n190:
  %1803 = load i32, i32* %var_0, align 4
  %1804 = icmp ne i32 %1803, 0
  br i1 %1804, label %if_t193, label %if_n193
if_t193:
  %var_62 = alloca i32, align 4
  %1805 = load i32, i32* %var_61, align 4
  store i32 %1805, i32* %var_62, align 4
  %var_63 = alloca i32, align 4
  %1806 = load i32, i32* %var_59, align 4
  store i32 %1806, i32* %var_63, align 4
  %var_64 = alloca i32, align 4
  br label %w_c194
w_c194:
  %1807 = load i32, i32* %var_63, align 4
  %1808 = icmp ne i32 %1807, 0
  br i1 %1808, label %w_b194, label %w_n194
w_b194:
  %1809 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %1810 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %1811 = load i32, i32* %var_2, align 4
  %1812 = load i32, i32* %var_62, align 4
  store i32 %1812, i32* %var_2, align 4
  %1813 = load i32, i32* %var_3, align 4
  %1814 = load i32, i32* %var_63, align 4
  store i32 %1814, i32* %var_3, align 4
  br label %w_c195
w_c195:
  %1815 = load i32, i32* %var_1, align 4
  %1816 = icmp slt i32 %1815, 16
  br i1 %1816, label %w_b195, label %w_n195
w_b195:
  %1817 = load i32, i32* %var_2, align 4
  %1818 = srem i32 %1817, 2
  %1819 = icmp ne i32 %1818, 0
  br i1 %1819, label %if_t196, label %if_f196
if_t196:
  %1820 = load i32, i32* %var_3, align 4
  %1821 = srem i32 %1820, 2
  %1822 = icmp eq i32 %1821, 0
  br i1 %1822, label %if_t197, label %if_n197
if_t197:
  %1823 = load i32, i32* %var_0, align 4
  %1824 = load i32, i32* %var_0, align 4
  %1825 = load i32, i32* %var_1, align 4
  %1826 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1825
  %1827 = load i32, i32* %1826, align 4
  %1828 = mul i32 1, %1827
  %1829 = add i32 %1824, %1828
  store i32 %1829, i32* %var_0, align 4
  br label %if_n197
if_n197:
  br label %if_n196
if_f196:
  %1830 = load i32, i32* %var_3, align 4
  %1831 = srem i32 %1830, 2
  %1832 = icmp ne i32 %1831, 0
  br i1 %1832, label %if_t198, label %if_n198
if_t198:
  %1833 = load i32, i32* %var_0, align 4
  %1834 = load i32, i32* %var_0, align 4
  %1835 = load i32, i32* %var_1, align 4
  %1836 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1835
  %1837 = load i32, i32* %1836, align 4
  %1838 = mul i32 1, %1837
  %1839 = add i32 %1834, %1838
  store i32 %1839, i32* %var_0, align 4
  br label %if_n198
if_n198:
  br label %if_n196
if_n196:
  %1840 = load i32, i32* %var_2, align 4
  %1841 = load i32, i32* %var_2, align 4
  %1842 = sdiv i32 %1841, 2
  store i32 %1842, i32* %var_2, align 4
  %1843 = load i32, i32* %var_3, align 4
  %1844 = load i32, i32* %var_3, align 4
  %1845 = sdiv i32 %1844, 2
  store i32 %1845, i32* %var_3, align 4
  %1846 = load i32, i32* %var_1, align 4
  %1847 = load i32, i32* %var_1, align 4
  %1848 = add i32 %1847, 1
  store i32 %1848, i32* %var_1, align 4
  br label %w_c195
w_n195:
  %1849 = load i32, i32* %var_64, align 4
  %1850 = load i32, i32* %var_0, align 4
  store i32 %1850, i32* %var_64, align 4
  %1851 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %1852 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %1853 = load i32, i32* %var_2, align 4
  %1854 = load i32, i32* %var_62, align 4
  store i32 %1854, i32* %var_2, align 4
  %1855 = load i32, i32* %var_3, align 4
  %1856 = load i32, i32* %var_63, align 4
  store i32 %1856, i32* %var_3, align 4
  br label %w_c199
w_c199:
  %1857 = load i32, i32* %var_1, align 4
  %1858 = icmp slt i32 %1857, 16
  br i1 %1858, label %w_b199, label %w_n199
w_b199:
  %1859 = load i32, i32* %var_2, align 4
  %1860 = srem i32 %1859, 2
  %1861 = icmp ne i32 %1860, 0
  br i1 %1861, label %and_next_201, label %if_n200
and_next_201:
  %1862 = load i32, i32* %var_3, align 4
  %1863 = srem i32 %1862, 2
  %1864 = icmp ne i32 %1863, 0
  br i1 %1864, label %if_t200, label %if_n200
if_t200:
  %1865 = load i32, i32* %var_0, align 4
  %1866 = load i32, i32* %var_0, align 4
  %1867 = load i32, i32* %var_1, align 4
  %1868 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1867
  %1869 = load i32, i32* %1868, align 4
  %1870 = mul i32 1, %1869
  %1871 = add i32 %1866, %1870
  store i32 %1871, i32* %var_0, align 4
  br label %if_n200
if_n200:
  %1872 = load i32, i32* %var_2, align 4
  %1873 = load i32, i32* %var_2, align 4
  %1874 = sdiv i32 %1873, 2
  store i32 %1874, i32* %var_2, align 4
  %1875 = load i32, i32* %var_3, align 4
  %1876 = load i32, i32* %var_3, align 4
  %1877 = sdiv i32 %1876, 2
  store i32 %1877, i32* %var_3, align 4
  %1878 = load i32, i32* %var_1, align 4
  %1879 = load i32, i32* %var_1, align 4
  %1880 = add i32 %1879, 1
  store i32 %1880, i32* %var_1, align 4
  br label %w_c199
w_n199:
  %1881 = load i32, i32* %var_63, align 4
  %1882 = load i32, i32* %var_0, align 4
  store i32 %1882, i32* %var_63, align 4
  %1883 = icmp sgt i32 1, 15
  br i1 %1883, label %if_t202, label %if_f202
if_t202:
  %1884 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  br label %if_n202
if_f202:
  %1885 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %1886 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %1887 = load i32, i32* %var_2, align 4
  %1888 = load i32, i32* %var_63, align 4
  %1889 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %1890 = load i32, i32* %1889, align 4
  %1891 = mul i32 %1888, %1890
  store i32 %1891, i32* %var_2, align 4
  %1892 = load i32, i32* %var_3, align 4
  store i32 65535, i32* %var_3, align 4
  br label %w_c203
w_c203:
  %1893 = load i32, i32* %var_1, align 4
  %1894 = icmp slt i32 %1893, 16
  br i1 %1894, label %w_b203, label %w_n203
w_b203:
  %1895 = load i32, i32* %var_2, align 4
  %1896 = srem i32 %1895, 2
  %1897 = icmp ne i32 %1896, 0
  br i1 %1897, label %and_next_205, label %if_n204
and_next_205:
  %1898 = load i32, i32* %var_3, align 4
  %1899 = srem i32 %1898, 2
  %1900 = icmp ne i32 %1899, 0
  br i1 %1900, label %if_t204, label %if_n204
if_t204:
  %1901 = load i32, i32* %var_0, align 4
  %1902 = load i32, i32* %var_0, align 4
  %1903 = load i32, i32* %var_1, align 4
  %1904 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1903
  %1905 = load i32, i32* %1904, align 4
  %1906 = mul i32 1, %1905
  %1907 = add i32 %1902, %1906
  store i32 %1907, i32* %var_0, align 4
  br label %if_n204
if_n204:
  %1908 = load i32, i32* %var_2, align 4
  %1909 = load i32, i32* %var_2, align 4
  %1910 = sdiv i32 %1909, 2
  store i32 %1910, i32* %var_2, align 4
  %1911 = load i32, i32* %var_3, align 4
  %1912 = load i32, i32* %var_3, align 4
  %1913 = sdiv i32 %1912, 2
  store i32 %1913, i32* %var_3, align 4
  %1914 = load i32, i32* %var_1, align 4
  %1915 = load i32, i32* %var_1, align 4
  %1916 = add i32 %1915, 1
  store i32 %1916, i32* %var_1, align 4
  br label %w_c203
w_n203:
  br label %if_n202
if_n202:
  %1917 = load i32, i32* %var_63, align 4
  %1918 = load i32, i32* %var_0, align 4
  store i32 %1918, i32* %var_63, align 4
  %1919 = load i32, i32* %var_62, align 4
  %1920 = load i32, i32* %var_64, align 4
  store i32 %1920, i32* %var_62, align 4
  br label %w_c194
w_n194:
  %1921 = load i32, i32* %var_0, align 4
  %1922 = load i32, i32* %var_62, align 4
  store i32 %1922, i32* %var_0, align 4
  %1923 = load i32, i32* %var_61, align 4
  %1924 = load i32, i32* %var_0, align 4
  store i32 %1924, i32* %var_61, align 4
  br label %if_n193
if_n193:
  %var_65 = alloca i32, align 4
  %1925 = load i32, i32* %var_59, align 4
  store i32 %1925, i32* %var_65, align 4
  %var_66 = alloca i32, align 4
  %1926 = load i32, i32* %var_59, align 4
  store i32 %1926, i32* %var_66, align 4
  %var_67 = alloca i32, align 4
  br label %w_c206
w_c206:
  %1927 = load i32, i32* %var_66, align 4
  %1928 = icmp ne i32 %1927, 0
  br i1 %1928, label %w_b206, label %w_n206
w_b206:
  %1929 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %1930 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %1931 = load i32, i32* %var_2, align 4
  %1932 = load i32, i32* %var_65, align 4
  store i32 %1932, i32* %var_2, align 4
  %1933 = load i32, i32* %var_3, align 4
  %1934 = load i32, i32* %var_66, align 4
  store i32 %1934, i32* %var_3, align 4
  br label %w_c207
w_c207:
  %1935 = load i32, i32* %var_1, align 4
  %1936 = icmp slt i32 %1935, 16
  br i1 %1936, label %w_b207, label %w_n207
w_b207:
  %1937 = load i32, i32* %var_2, align 4
  %1938 = srem i32 %1937, 2
  %1939 = icmp ne i32 %1938, 0
  br i1 %1939, label %if_t208, label %if_f208
if_t208:
  %1940 = load i32, i32* %var_3, align 4
  %1941 = srem i32 %1940, 2
  %1942 = icmp eq i32 %1941, 0
  br i1 %1942, label %if_t209, label %if_n209
if_t209:
  %1943 = load i32, i32* %var_0, align 4
  %1944 = load i32, i32* %var_0, align 4
  %1945 = load i32, i32* %var_1, align 4
  %1946 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1945
  %1947 = load i32, i32* %1946, align 4
  %1948 = mul i32 1, %1947
  %1949 = add i32 %1944, %1948
  store i32 %1949, i32* %var_0, align 4
  br label %if_n209
if_n209:
  br label %if_n208
if_f208:
  %1950 = load i32, i32* %var_3, align 4
  %1951 = srem i32 %1950, 2
  %1952 = icmp ne i32 %1951, 0
  br i1 %1952, label %if_t210, label %if_n210
if_t210:
  %1953 = load i32, i32* %var_0, align 4
  %1954 = load i32, i32* %var_0, align 4
  %1955 = load i32, i32* %var_1, align 4
  %1956 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1955
  %1957 = load i32, i32* %1956, align 4
  %1958 = mul i32 1, %1957
  %1959 = add i32 %1954, %1958
  store i32 %1959, i32* %var_0, align 4
  br label %if_n210
if_n210:
  br label %if_n208
if_n208:
  %1960 = load i32, i32* %var_2, align 4
  %1961 = load i32, i32* %var_2, align 4
  %1962 = sdiv i32 %1961, 2
  store i32 %1962, i32* %var_2, align 4
  %1963 = load i32, i32* %var_3, align 4
  %1964 = load i32, i32* %var_3, align 4
  %1965 = sdiv i32 %1964, 2
  store i32 %1965, i32* %var_3, align 4
  %1966 = load i32, i32* %var_1, align 4
  %1967 = load i32, i32* %var_1, align 4
  %1968 = add i32 %1967, 1
  store i32 %1968, i32* %var_1, align 4
  br label %w_c207
w_n207:
  %1969 = load i32, i32* %var_67, align 4
  %1970 = load i32, i32* %var_0, align 4
  store i32 %1970, i32* %var_67, align 4
  %1971 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %1972 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %1973 = load i32, i32* %var_2, align 4
  %1974 = load i32, i32* %var_65, align 4
  store i32 %1974, i32* %var_2, align 4
  %1975 = load i32, i32* %var_3, align 4
  %1976 = load i32, i32* %var_66, align 4
  store i32 %1976, i32* %var_3, align 4
  br label %w_c211
w_c211:
  %1977 = load i32, i32* %var_1, align 4
  %1978 = icmp slt i32 %1977, 16
  br i1 %1978, label %w_b211, label %w_n211
w_b211:
  %1979 = load i32, i32* %var_2, align 4
  %1980 = srem i32 %1979, 2
  %1981 = icmp ne i32 %1980, 0
  br i1 %1981, label %and_next_213, label %if_n212
and_next_213:
  %1982 = load i32, i32* %var_3, align 4
  %1983 = srem i32 %1982, 2
  %1984 = icmp ne i32 %1983, 0
  br i1 %1984, label %if_t212, label %if_n212
if_t212:
  %1985 = load i32, i32* %var_0, align 4
  %1986 = load i32, i32* %var_0, align 4
  %1987 = load i32, i32* %var_1, align 4
  %1988 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1987
  %1989 = load i32, i32* %1988, align 4
  %1990 = mul i32 1, %1989
  %1991 = add i32 %1986, %1990
  store i32 %1991, i32* %var_0, align 4
  br label %if_n212
if_n212:
  %1992 = load i32, i32* %var_2, align 4
  %1993 = load i32, i32* %var_2, align 4
  %1994 = sdiv i32 %1993, 2
  store i32 %1994, i32* %var_2, align 4
  %1995 = load i32, i32* %var_3, align 4
  %1996 = load i32, i32* %var_3, align 4
  %1997 = sdiv i32 %1996, 2
  store i32 %1997, i32* %var_3, align 4
  %1998 = load i32, i32* %var_1, align 4
  %1999 = load i32, i32* %var_1, align 4
  %2000 = add i32 %1999, 1
  store i32 %2000, i32* %var_1, align 4
  br label %w_c211
w_n211:
  %2001 = load i32, i32* %var_66, align 4
  %2002 = load i32, i32* %var_0, align 4
  store i32 %2002, i32* %var_66, align 4
  %2003 = icmp sgt i32 1, 15
  br i1 %2003, label %if_t214, label %if_f214
if_t214:
  %2004 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  br label %if_n214
if_f214:
  %2005 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %2006 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %2007 = load i32, i32* %var_2, align 4
  %2008 = load i32, i32* %var_66, align 4
  %2009 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %2010 = load i32, i32* %2009, align 4
  %2011 = mul i32 %2008, %2010
  store i32 %2011, i32* %var_2, align 4
  %2012 = load i32, i32* %var_3, align 4
  store i32 65535, i32* %var_3, align 4
  br label %w_c215
w_c215:
  %2013 = load i32, i32* %var_1, align 4
  %2014 = icmp slt i32 %2013, 16
  br i1 %2014, label %w_b215, label %w_n215
w_b215:
  %2015 = load i32, i32* %var_2, align 4
  %2016 = srem i32 %2015, 2
  %2017 = icmp ne i32 %2016, 0
  br i1 %2017, label %and_next_217, label %if_n216
and_next_217:
  %2018 = load i32, i32* %var_3, align 4
  %2019 = srem i32 %2018, 2
  %2020 = icmp ne i32 %2019, 0
  br i1 %2020, label %if_t216, label %if_n216
if_t216:
  %2021 = load i32, i32* %var_0, align 4
  %2022 = load i32, i32* %var_0, align 4
  %2023 = load i32, i32* %var_1, align 4
  %2024 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2023
  %2025 = load i32, i32* %2024, align 4
  %2026 = mul i32 1, %2025
  %2027 = add i32 %2022, %2026
  store i32 %2027, i32* %var_0, align 4
  br label %if_n216
if_n216:
  %2028 = load i32, i32* %var_2, align 4
  %2029 = load i32, i32* %var_2, align 4
  %2030 = sdiv i32 %2029, 2
  store i32 %2030, i32* %var_2, align 4
  %2031 = load i32, i32* %var_3, align 4
  %2032 = load i32, i32* %var_3, align 4
  %2033 = sdiv i32 %2032, 2
  store i32 %2033, i32* %var_3, align 4
  %2034 = load i32, i32* %var_1, align 4
  %2035 = load i32, i32* %var_1, align 4
  %2036 = add i32 %2035, 1
  store i32 %2036, i32* %var_1, align 4
  br label %w_c215
w_n215:
  br label %if_n214
if_n214:
  %2037 = load i32, i32* %var_66, align 4
  %2038 = load i32, i32* %var_0, align 4
  store i32 %2038, i32* %var_66, align 4
  %2039 = load i32, i32* %var_65, align 4
  %2040 = load i32, i32* %var_67, align 4
  store i32 %2040, i32* %var_65, align 4
  br label %w_c206
w_n206:
  %2041 = load i32, i32* %var_0, align 4
  %2042 = load i32, i32* %var_65, align 4
  store i32 %2042, i32* %var_0, align 4
  %2043 = load i32, i32* %var_59, align 4
  %2044 = load i32, i32* %var_0, align 4
  store i32 %2044, i32* %var_59, align 4
  %2045 = load i32, i32* %var_2, align 4
  %2046 = load i32, i32* %var_60, align 4
  store i32 %2046, i32* %var_2, align 4
  %2047 = load i32, i32* %var_3, align 4
  store i32 1, i32* %var_3, align 4
  %2048 = load i32, i32* %var_3, align 4
  %2049 = icmp sge i32 %2048, 15
  br i1 %2049, label %if_t218, label %if_f218
if_t218:
  %2050 = load i32, i32* %var_2, align 4
  %2051 = icmp slt i32 %2050, 0
  br i1 %2051, label %if_t219, label %if_f219
if_t219:
  %2052 = load i32, i32* %var_0, align 4
  store i32 65535, i32* %var_0, align 4
  br label %if_n219
if_f219:
  %2053 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  br label %if_n219
if_n219:
  br label %if_n218
if_f218:
  %2054 = load i32, i32* %var_3, align 4
  %2055 = icmp sgt i32 %2054, 0
  br i1 %2055, label %if_t220, label %if_f220
if_t220:
  %2056 = load i32, i32* %var_2, align 4
  %2057 = icmp sgt i32 %2056, 32767
  br i1 %2057, label %if_t221, label %if_f221
if_t221:
  %2058 = load i32, i32* %var_2, align 4
  %2059 = load i32, i32* %var_2, align 4
  %2060 = load i32, i32* %var_3, align 4
  %2061 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2060
  %2062 = load i32, i32* %2061, align 4
  %2063 = sdiv i32 %2059, %2062
  store i32 %2063, i32* %var_2, align 4
  %2064 = load i32, i32* %var_0, align 4
  %2065 = load i32, i32* %var_2, align 4
  %2066 = add i32 %2065, 65536
  %2067 = load i32, i32* %var_3, align 4
  %2068 = sub i32 15, %2067
  %2069 = add i32 %2068, 1
  %2070 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2069
  %2071 = load i32, i32* %2070, align 4
  %2072 = sub i32 %2066, %2071
  store i32 %2072, i32* %var_0, align 4
  br label %if_n221
if_f221:
  %2073 = load i32, i32* %var_0, align 4
  %2074 = load i32, i32* %var_2, align 4
  %2075 = load i32, i32* %var_3, align 4
  %2076 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2075
  %2077 = load i32, i32* %2076, align 4
  %2078 = sdiv i32 %2074, %2077
  store i32 %2078, i32* %var_0, align 4
  br label %if_n221
if_n221:
  br label %if_n220
if_f220:
  %2079 = load i32, i32* %var_0, align 4
  %2080 = load i32, i32* %var_2, align 4
  store i32 %2080, i32* %var_0, align 4
  br label %if_n220
if_n220:
  br label %if_n218
if_n218:
  %2081 = load i32, i32* %var_60, align 4
  %2082 = load i32, i32* %var_0, align 4
  store i32 %2082, i32* %var_60, align 4
  br label %w_c189
w_n189:
  %2083 = load i32, i32* %var_0, align 4
  %2084 = load i32, i32* %var_61, align 4
  store i32 %2084, i32* %var_0, align 4
  %2085 = load i32, i32* %var_47, align 4
  %2086 = load i32, i32* %var_0, align 4
  store i32 %2086, i32* %var_47, align 4
  %2087 = load i32, i32* %var_2, align 4
  %2088 = load i32, i32* %var_48, align 4
  store i32 %2088, i32* %var_2, align 4
  %2089 = load i32, i32* %var_3, align 4
  store i32 1, i32* %var_3, align 4
  %2090 = load i32, i32* %var_3, align 4
  %2091 = icmp sge i32 %2090, 15
  br i1 %2091, label %if_t222, label %if_f222
if_t222:
  %2092 = load i32, i32* %var_2, align 4
  %2093 = icmp slt i32 %2092, 0
  br i1 %2093, label %if_t223, label %if_f223
if_t223:
  %2094 = load i32, i32* %var_0, align 4
  store i32 65535, i32* %var_0, align 4
  br label %if_n223
if_f223:
  %2095 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  br label %if_n223
if_n223:
  br label %if_n222
if_f222:
  %2096 = load i32, i32* %var_3, align 4
  %2097 = icmp sgt i32 %2096, 0
  br i1 %2097, label %if_t224, label %if_f224
if_t224:
  %2098 = load i32, i32* %var_2, align 4
  %2099 = icmp sgt i32 %2098, 32767
  br i1 %2099, label %if_t225, label %if_f225
if_t225:
  %2100 = load i32, i32* %var_2, align 4
  %2101 = load i32, i32* %var_2, align 4
  %2102 = load i32, i32* %var_3, align 4
  %2103 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2102
  %2104 = load i32, i32* %2103, align 4
  %2105 = sdiv i32 %2101, %2104
  store i32 %2105, i32* %var_2, align 4
  %2106 = load i32, i32* %var_0, align 4
  %2107 = load i32, i32* %var_2, align 4
  %2108 = add i32 %2107, 65536
  %2109 = load i32, i32* %var_3, align 4
  %2110 = sub i32 15, %2109
  %2111 = add i32 %2110, 1
  %2112 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2111
  %2113 = load i32, i32* %2112, align 4
  %2114 = sub i32 %2108, %2113
  store i32 %2114, i32* %var_0, align 4
  br label %if_n225
if_f225:
  %2115 = load i32, i32* %var_0, align 4
  %2116 = load i32, i32* %var_2, align 4
  %2117 = load i32, i32* %var_3, align 4
  %2118 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2117
  %2119 = load i32, i32* %2118, align 4
  %2120 = sdiv i32 %2116, %2119
  store i32 %2120, i32* %var_0, align 4
  br label %if_n225
if_n225:
  br label %if_n224
if_f224:
  %2121 = load i32, i32* %var_0, align 4
  %2122 = load i32, i32* %var_2, align 4
  store i32 %2122, i32* %var_0, align 4
  br label %if_n224
if_n224:
  br label %if_n222
if_n222:
  %2123 = load i32, i32* %var_48, align 4
  %2124 = load i32, i32* %var_0, align 4
  store i32 %2124, i32* %var_48, align 4
  br label %w_c151
w_n151:
  %2125 = load i32, i32* %var_0, align 4
  %2126 = load i32, i32* %var_49, align 4
  store i32 %2126, i32* %var_0, align 4
  %2127 = load i32, i32* %var_0, align 4
  call void @putint(i32 %2127)
  call void @putch(i32 10)
  %2128 = load i32, i32* %var_4, align 4
  %2129 = load i32, i32* %var_4, align 4
  %2130 = add i32 %2129, 1
  store i32 %2130, i32* %var_4, align 4
  br label %w_c150
w_n150:
  %2131 = load i32, i32* %var_4, align 4
  store i32 0, i32* %var_4, align 4
  br label %w_c226
w_c226:
  %2132 = load i32, i32* %var_4, align 4
  %2133 = icmp slt i32 %2132, 16
  br i1 %2133, label %w_b226, label %w_n226
w_b226:
  %var_68 = alloca i32, align 4
  store i32 2, i32* %var_68, align 4
  %var_69 = alloca i32, align 4
  %2134 = load i32, i32* %var_4, align 4
  store i32 %2134, i32* %var_69, align 4
  %var_70 = alloca i32, align 4
  store i32 1, i32* %var_70, align 4
  br label %w_c227
w_c227:
  %2135 = load i32, i32* %var_69, align 4
  %2136 = icmp sgt i32 %2135, 0
  br i1 %2136, label %w_b227, label %w_n227
w_b227:
  %2137 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %2138 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %2139 = load i32, i32* %var_2, align 4
  %2140 = load i32, i32* %var_69, align 4
  store i32 %2140, i32* %var_2, align 4
  %2141 = load i32, i32* %var_3, align 4
  store i32 1, i32* %var_3, align 4
  br label %w_c228
w_c228:
  %2142 = load i32, i32* %var_1, align 4
  %2143 = icmp slt i32 %2142, 16
  br i1 %2143, label %w_b228, label %w_n228
w_b228:
  %2144 = load i32, i32* %var_2, align 4
  %2145 = srem i32 %2144, 2
  %2146 = icmp ne i32 %2145, 0
  br i1 %2146, label %and_next_230, label %if_n229
and_next_230:
  %2147 = load i32, i32* %var_3, align 4
  %2148 = srem i32 %2147, 2
  %2149 = icmp ne i32 %2148, 0
  br i1 %2149, label %if_t229, label %if_n229
if_t229:
  %2150 = load i32, i32* %var_0, align 4
  %2151 = load i32, i32* %var_0, align 4
  %2152 = load i32, i32* %var_1, align 4
  %2153 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2152
  %2154 = load i32, i32* %2153, align 4
  %2155 = mul i32 1, %2154
  %2156 = add i32 %2151, %2155
  store i32 %2156, i32* %var_0, align 4
  br label %if_n229
if_n229:
  %2157 = load i32, i32* %var_2, align 4
  %2158 = load i32, i32* %var_2, align 4
  %2159 = sdiv i32 %2158, 2
  store i32 %2159, i32* %var_2, align 4
  %2160 = load i32, i32* %var_3, align 4
  %2161 = load i32, i32* %var_3, align 4
  %2162 = sdiv i32 %2161, 2
  store i32 %2162, i32* %var_3, align 4
  %2163 = load i32, i32* %var_1, align 4
  %2164 = load i32, i32* %var_1, align 4
  %2165 = add i32 %2164, 1
  store i32 %2165, i32* %var_1, align 4
  br label %w_c228
w_n228:
  %2166 = load i32, i32* %var_0, align 4
  %2167 = icmp ne i32 %2166, 0
  br i1 %2167, label %if_t231, label %if_n231
if_t231:
  %var_71 = alloca i32, align 4
  %2168 = load i32, i32* %var_70, align 4
  store i32 %2168, i32* %var_71, align 4
  %var_72 = alloca i32, align 4
  %2169 = load i32, i32* %var_68, align 4
  store i32 %2169, i32* %var_72, align 4
  %var_73 = alloca i32, align 4
  store i32 0, i32* %var_73, align 4
  br label %w_c232
w_c232:
  %2170 = load i32, i32* %var_72, align 4
  %2171 = icmp ne i32 %2170, 0
  br i1 %2171, label %w_b232, label %w_n232
w_b232:
  %2172 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %2173 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %2174 = load i32, i32* %var_2, align 4
  %2175 = load i32, i32* %var_72, align 4
  store i32 %2175, i32* %var_2, align 4
  %2176 = load i32, i32* %var_3, align 4
  store i32 1, i32* %var_3, align 4
  br label %w_c233
w_c233:
  %2177 = load i32, i32* %var_1, align 4
  %2178 = icmp slt i32 %2177, 16
  br i1 %2178, label %w_b233, label %w_n233
w_b233:
  %2179 = load i32, i32* %var_2, align 4
  %2180 = srem i32 %2179, 2
  %2181 = icmp ne i32 %2180, 0
  br i1 %2181, label %and_next_235, label %if_n234
and_next_235:
  %2182 = load i32, i32* %var_3, align 4
  %2183 = srem i32 %2182, 2
  %2184 = icmp ne i32 %2183, 0
  br i1 %2184, label %if_t234, label %if_n234
if_t234:
  %2185 = load i32, i32* %var_0, align 4
  %2186 = load i32, i32* %var_0, align 4
  %2187 = load i32, i32* %var_1, align 4
  %2188 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2187
  %2189 = load i32, i32* %2188, align 4
  %2190 = mul i32 1, %2189
  %2191 = add i32 %2186, %2190
  store i32 %2191, i32* %var_0, align 4
  br label %if_n234
if_n234:
  %2192 = load i32, i32* %var_2, align 4
  %2193 = load i32, i32* %var_2, align 4
  %2194 = sdiv i32 %2193, 2
  store i32 %2194, i32* %var_2, align 4
  %2195 = load i32, i32* %var_3, align 4
  %2196 = load i32, i32* %var_3, align 4
  %2197 = sdiv i32 %2196, 2
  store i32 %2197, i32* %var_3, align 4
  %2198 = load i32, i32* %var_1, align 4
  %2199 = load i32, i32* %var_1, align 4
  %2200 = add i32 %2199, 1
  store i32 %2200, i32* %var_1, align 4
  br label %w_c233
w_n233:
  %2201 = load i32, i32* %var_0, align 4
  %2202 = icmp ne i32 %2201, 0
  br i1 %2202, label %if_t236, label %if_n236
if_t236:
  %var_74 = alloca i32, align 4
  %2203 = load i32, i32* %var_73, align 4
  store i32 %2203, i32* %var_74, align 4
  %var_75 = alloca i32, align 4
  %2204 = load i32, i32* %var_71, align 4
  store i32 %2204, i32* %var_75, align 4
  %var_76 = alloca i32, align 4
  br label %w_c237
w_c237:
  %2205 = load i32, i32* %var_75, align 4
  %2206 = icmp ne i32 %2205, 0
  br i1 %2206, label %w_b237, label %w_n237
w_b237:
  %2207 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %2208 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %2209 = load i32, i32* %var_2, align 4
  %2210 = load i32, i32* %var_74, align 4
  store i32 %2210, i32* %var_2, align 4
  %2211 = load i32, i32* %var_3, align 4
  %2212 = load i32, i32* %var_75, align 4
  store i32 %2212, i32* %var_3, align 4
  br label %w_c238
w_c238:
  %2213 = load i32, i32* %var_1, align 4
  %2214 = icmp slt i32 %2213, 16
  br i1 %2214, label %w_b238, label %w_n238
w_b238:
  %2215 = load i32, i32* %var_2, align 4
  %2216 = srem i32 %2215, 2
  %2217 = icmp ne i32 %2216, 0
  br i1 %2217, label %if_t239, label %if_f239
if_t239:
  %2218 = load i32, i32* %var_3, align 4
  %2219 = srem i32 %2218, 2
  %2220 = icmp eq i32 %2219, 0
  br i1 %2220, label %if_t240, label %if_n240
if_t240:
  %2221 = load i32, i32* %var_0, align 4
  %2222 = load i32, i32* %var_0, align 4
  %2223 = load i32, i32* %var_1, align 4
  %2224 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2223
  %2225 = load i32, i32* %2224, align 4
  %2226 = mul i32 1, %2225
  %2227 = add i32 %2222, %2226
  store i32 %2227, i32* %var_0, align 4
  br label %if_n240
if_n240:
  br label %if_n239
if_f239:
  %2228 = load i32, i32* %var_3, align 4
  %2229 = srem i32 %2228, 2
  %2230 = icmp ne i32 %2229, 0
  br i1 %2230, label %if_t241, label %if_n241
if_t241:
  %2231 = load i32, i32* %var_0, align 4
  %2232 = load i32, i32* %var_0, align 4
  %2233 = load i32, i32* %var_1, align 4
  %2234 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2233
  %2235 = load i32, i32* %2234, align 4
  %2236 = mul i32 1, %2235
  %2237 = add i32 %2232, %2236
  store i32 %2237, i32* %var_0, align 4
  br label %if_n241
if_n241:
  br label %if_n239
if_n239:
  %2238 = load i32, i32* %var_2, align 4
  %2239 = load i32, i32* %var_2, align 4
  %2240 = sdiv i32 %2239, 2
  store i32 %2240, i32* %var_2, align 4
  %2241 = load i32, i32* %var_3, align 4
  %2242 = load i32, i32* %var_3, align 4
  %2243 = sdiv i32 %2242, 2
  store i32 %2243, i32* %var_3, align 4
  %2244 = load i32, i32* %var_1, align 4
  %2245 = load i32, i32* %var_1, align 4
  %2246 = add i32 %2245, 1
  store i32 %2246, i32* %var_1, align 4
  br label %w_c238
w_n238:
  %2247 = load i32, i32* %var_76, align 4
  %2248 = load i32, i32* %var_0, align 4
  store i32 %2248, i32* %var_76, align 4
  %2249 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %2250 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %2251 = load i32, i32* %var_2, align 4
  %2252 = load i32, i32* %var_74, align 4
  store i32 %2252, i32* %var_2, align 4
  %2253 = load i32, i32* %var_3, align 4
  %2254 = load i32, i32* %var_75, align 4
  store i32 %2254, i32* %var_3, align 4
  br label %w_c242
w_c242:
  %2255 = load i32, i32* %var_1, align 4
  %2256 = icmp slt i32 %2255, 16
  br i1 %2256, label %w_b242, label %w_n242
w_b242:
  %2257 = load i32, i32* %var_2, align 4
  %2258 = srem i32 %2257, 2
  %2259 = icmp ne i32 %2258, 0
  br i1 %2259, label %and_next_244, label %if_n243
and_next_244:
  %2260 = load i32, i32* %var_3, align 4
  %2261 = srem i32 %2260, 2
  %2262 = icmp ne i32 %2261, 0
  br i1 %2262, label %if_t243, label %if_n243
if_t243:
  %2263 = load i32, i32* %var_0, align 4
  %2264 = load i32, i32* %var_0, align 4
  %2265 = load i32, i32* %var_1, align 4
  %2266 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2265
  %2267 = load i32, i32* %2266, align 4
  %2268 = mul i32 1, %2267
  %2269 = add i32 %2264, %2268
  store i32 %2269, i32* %var_0, align 4
  br label %if_n243
if_n243:
  %2270 = load i32, i32* %var_2, align 4
  %2271 = load i32, i32* %var_2, align 4
  %2272 = sdiv i32 %2271, 2
  store i32 %2272, i32* %var_2, align 4
  %2273 = load i32, i32* %var_3, align 4
  %2274 = load i32, i32* %var_3, align 4
  %2275 = sdiv i32 %2274, 2
  store i32 %2275, i32* %var_3, align 4
  %2276 = load i32, i32* %var_1, align 4
  %2277 = load i32, i32* %var_1, align 4
  %2278 = add i32 %2277, 1
  store i32 %2278, i32* %var_1, align 4
  br label %w_c242
w_n242:
  %2279 = load i32, i32* %var_75, align 4
  %2280 = load i32, i32* %var_0, align 4
  store i32 %2280, i32* %var_75, align 4
  %2281 = icmp sgt i32 1, 15
  br i1 %2281, label %if_t245, label %if_f245
if_t245:
  %2282 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  br label %if_n245
if_f245:
  %2283 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %2284 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %2285 = load i32, i32* %var_2, align 4
  %2286 = load i32, i32* %var_75, align 4
  %2287 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %2288 = load i32, i32* %2287, align 4
  %2289 = mul i32 %2286, %2288
  store i32 %2289, i32* %var_2, align 4
  %2290 = load i32, i32* %var_3, align 4
  store i32 65535, i32* %var_3, align 4
  br label %w_c246
w_c246:
  %2291 = load i32, i32* %var_1, align 4
  %2292 = icmp slt i32 %2291, 16
  br i1 %2292, label %w_b246, label %w_n246
w_b246:
  %2293 = load i32, i32* %var_2, align 4
  %2294 = srem i32 %2293, 2
  %2295 = icmp ne i32 %2294, 0
  br i1 %2295, label %and_next_248, label %if_n247
and_next_248:
  %2296 = load i32, i32* %var_3, align 4
  %2297 = srem i32 %2296, 2
  %2298 = icmp ne i32 %2297, 0
  br i1 %2298, label %if_t247, label %if_n247
if_t247:
  %2299 = load i32, i32* %var_0, align 4
  %2300 = load i32, i32* %var_0, align 4
  %2301 = load i32, i32* %var_1, align 4
  %2302 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2301
  %2303 = load i32, i32* %2302, align 4
  %2304 = mul i32 1, %2303
  %2305 = add i32 %2300, %2304
  store i32 %2305, i32* %var_0, align 4
  br label %if_n247
if_n247:
  %2306 = load i32, i32* %var_2, align 4
  %2307 = load i32, i32* %var_2, align 4
  %2308 = sdiv i32 %2307, 2
  store i32 %2308, i32* %var_2, align 4
  %2309 = load i32, i32* %var_3, align 4
  %2310 = load i32, i32* %var_3, align 4
  %2311 = sdiv i32 %2310, 2
  store i32 %2311, i32* %var_3, align 4
  %2312 = load i32, i32* %var_1, align 4
  %2313 = load i32, i32* %var_1, align 4
  %2314 = add i32 %2313, 1
  store i32 %2314, i32* %var_1, align 4
  br label %w_c246
w_n246:
  br label %if_n245
if_n245:
  %2315 = load i32, i32* %var_75, align 4
  %2316 = load i32, i32* %var_0, align 4
  store i32 %2316, i32* %var_75, align 4
  %2317 = load i32, i32* %var_74, align 4
  %2318 = load i32, i32* %var_76, align 4
  store i32 %2318, i32* %var_74, align 4
  br label %w_c237
w_n237:
  %2319 = load i32, i32* %var_0, align 4
  %2320 = load i32, i32* %var_74, align 4
  store i32 %2320, i32* %var_0, align 4
  %2321 = load i32, i32* %var_73, align 4
  %2322 = load i32, i32* %var_0, align 4
  store i32 %2322, i32* %var_73, align 4
  br label %if_n236
if_n236:
  %var_77 = alloca i32, align 4
  %2323 = load i32, i32* %var_71, align 4
  store i32 %2323, i32* %var_77, align 4
  %var_78 = alloca i32, align 4
  %2324 = load i32, i32* %var_71, align 4
  store i32 %2324, i32* %var_78, align 4
  %var_79 = alloca i32, align 4
  br label %w_c249
w_c249:
  %2325 = load i32, i32* %var_78, align 4
  %2326 = icmp ne i32 %2325, 0
  br i1 %2326, label %w_b249, label %w_n249
w_b249:
  %2327 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %2328 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %2329 = load i32, i32* %var_2, align 4
  %2330 = load i32, i32* %var_77, align 4
  store i32 %2330, i32* %var_2, align 4
  %2331 = load i32, i32* %var_3, align 4
  %2332 = load i32, i32* %var_78, align 4
  store i32 %2332, i32* %var_3, align 4
  br label %w_c250
w_c250:
  %2333 = load i32, i32* %var_1, align 4
  %2334 = icmp slt i32 %2333, 16
  br i1 %2334, label %w_b250, label %w_n250
w_b250:
  %2335 = load i32, i32* %var_2, align 4
  %2336 = srem i32 %2335, 2
  %2337 = icmp ne i32 %2336, 0
  br i1 %2337, label %if_t251, label %if_f251
if_t251:
  %2338 = load i32, i32* %var_3, align 4
  %2339 = srem i32 %2338, 2
  %2340 = icmp eq i32 %2339, 0
  br i1 %2340, label %if_t252, label %if_n252
if_t252:
  %2341 = load i32, i32* %var_0, align 4
  %2342 = load i32, i32* %var_0, align 4
  %2343 = load i32, i32* %var_1, align 4
  %2344 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2343
  %2345 = load i32, i32* %2344, align 4
  %2346 = mul i32 1, %2345
  %2347 = add i32 %2342, %2346
  store i32 %2347, i32* %var_0, align 4
  br label %if_n252
if_n252:
  br label %if_n251
if_f251:
  %2348 = load i32, i32* %var_3, align 4
  %2349 = srem i32 %2348, 2
  %2350 = icmp ne i32 %2349, 0
  br i1 %2350, label %if_t253, label %if_n253
if_t253:
  %2351 = load i32, i32* %var_0, align 4
  %2352 = load i32, i32* %var_0, align 4
  %2353 = load i32, i32* %var_1, align 4
  %2354 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2353
  %2355 = load i32, i32* %2354, align 4
  %2356 = mul i32 1, %2355
  %2357 = add i32 %2352, %2356
  store i32 %2357, i32* %var_0, align 4
  br label %if_n253
if_n253:
  br label %if_n251
if_n251:
  %2358 = load i32, i32* %var_2, align 4
  %2359 = load i32, i32* %var_2, align 4
  %2360 = sdiv i32 %2359, 2
  store i32 %2360, i32* %var_2, align 4
  %2361 = load i32, i32* %var_3, align 4
  %2362 = load i32, i32* %var_3, align 4
  %2363 = sdiv i32 %2362, 2
  store i32 %2363, i32* %var_3, align 4
  %2364 = load i32, i32* %var_1, align 4
  %2365 = load i32, i32* %var_1, align 4
  %2366 = add i32 %2365, 1
  store i32 %2366, i32* %var_1, align 4
  br label %w_c250
w_n250:
  %2367 = load i32, i32* %var_79, align 4
  %2368 = load i32, i32* %var_0, align 4
  store i32 %2368, i32* %var_79, align 4
  %2369 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %2370 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %2371 = load i32, i32* %var_2, align 4
  %2372 = load i32, i32* %var_77, align 4
  store i32 %2372, i32* %var_2, align 4
  %2373 = load i32, i32* %var_3, align 4
  %2374 = load i32, i32* %var_78, align 4
  store i32 %2374, i32* %var_3, align 4
  br label %w_c254
w_c254:
  %2375 = load i32, i32* %var_1, align 4
  %2376 = icmp slt i32 %2375, 16
  br i1 %2376, label %w_b254, label %w_n254
w_b254:
  %2377 = load i32, i32* %var_2, align 4
  %2378 = srem i32 %2377, 2
  %2379 = icmp ne i32 %2378, 0
  br i1 %2379, label %and_next_256, label %if_n255
and_next_256:
  %2380 = load i32, i32* %var_3, align 4
  %2381 = srem i32 %2380, 2
  %2382 = icmp ne i32 %2381, 0
  br i1 %2382, label %if_t255, label %if_n255
if_t255:
  %2383 = load i32, i32* %var_0, align 4
  %2384 = load i32, i32* %var_0, align 4
  %2385 = load i32, i32* %var_1, align 4
  %2386 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2385
  %2387 = load i32, i32* %2386, align 4
  %2388 = mul i32 1, %2387
  %2389 = add i32 %2384, %2388
  store i32 %2389, i32* %var_0, align 4
  br label %if_n255
if_n255:
  %2390 = load i32, i32* %var_2, align 4
  %2391 = load i32, i32* %var_2, align 4
  %2392 = sdiv i32 %2391, 2
  store i32 %2392, i32* %var_2, align 4
  %2393 = load i32, i32* %var_3, align 4
  %2394 = load i32, i32* %var_3, align 4
  %2395 = sdiv i32 %2394, 2
  store i32 %2395, i32* %var_3, align 4
  %2396 = load i32, i32* %var_1, align 4
  %2397 = load i32, i32* %var_1, align 4
  %2398 = add i32 %2397, 1
  store i32 %2398, i32* %var_1, align 4
  br label %w_c254
w_n254:
  %2399 = load i32, i32* %var_78, align 4
  %2400 = load i32, i32* %var_0, align 4
  store i32 %2400, i32* %var_78, align 4
  %2401 = icmp sgt i32 1, 15
  br i1 %2401, label %if_t257, label %if_f257
if_t257:
  %2402 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  br label %if_n257
if_f257:
  %2403 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %2404 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %2405 = load i32, i32* %var_2, align 4
  %2406 = load i32, i32* %var_78, align 4
  %2407 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %2408 = load i32, i32* %2407, align 4
  %2409 = mul i32 %2406, %2408
  store i32 %2409, i32* %var_2, align 4
  %2410 = load i32, i32* %var_3, align 4
  store i32 65535, i32* %var_3, align 4
  br label %w_c258
w_c258:
  %2411 = load i32, i32* %var_1, align 4
  %2412 = icmp slt i32 %2411, 16
  br i1 %2412, label %w_b258, label %w_n258
w_b258:
  %2413 = load i32, i32* %var_2, align 4
  %2414 = srem i32 %2413, 2
  %2415 = icmp ne i32 %2414, 0
  br i1 %2415, label %and_next_260, label %if_n259
and_next_260:
  %2416 = load i32, i32* %var_3, align 4
  %2417 = srem i32 %2416, 2
  %2418 = icmp ne i32 %2417, 0
  br i1 %2418, label %if_t259, label %if_n259
if_t259:
  %2419 = load i32, i32* %var_0, align 4
  %2420 = load i32, i32* %var_0, align 4
  %2421 = load i32, i32* %var_1, align 4
  %2422 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2421
  %2423 = load i32, i32* %2422, align 4
  %2424 = mul i32 1, %2423
  %2425 = add i32 %2420, %2424
  store i32 %2425, i32* %var_0, align 4
  br label %if_n259
if_n259:
  %2426 = load i32, i32* %var_2, align 4
  %2427 = load i32, i32* %var_2, align 4
  %2428 = sdiv i32 %2427, 2
  store i32 %2428, i32* %var_2, align 4
  %2429 = load i32, i32* %var_3, align 4
  %2430 = load i32, i32* %var_3, align 4
  %2431 = sdiv i32 %2430, 2
  store i32 %2431, i32* %var_3, align 4
  %2432 = load i32, i32* %var_1, align 4
  %2433 = load i32, i32* %var_1, align 4
  %2434 = add i32 %2433, 1
  store i32 %2434, i32* %var_1, align 4
  br label %w_c258
w_n258:
  br label %if_n257
if_n257:
  %2435 = load i32, i32* %var_78, align 4
  %2436 = load i32, i32* %var_0, align 4
  store i32 %2436, i32* %var_78, align 4
  %2437 = load i32, i32* %var_77, align 4
  %2438 = load i32, i32* %var_79, align 4
  store i32 %2438, i32* %var_77, align 4
  br label %w_c249
w_n249:
  %2439 = load i32, i32* %var_0, align 4
  %2440 = load i32, i32* %var_77, align 4
  store i32 %2440, i32* %var_0, align 4
  %2441 = load i32, i32* %var_71, align 4
  %2442 = load i32, i32* %var_0, align 4
  store i32 %2442, i32* %var_71, align 4
  %2443 = load i32, i32* %var_2, align 4
  %2444 = load i32, i32* %var_72, align 4
  store i32 %2444, i32* %var_2, align 4
  %2445 = load i32, i32* %var_3, align 4
  store i32 1, i32* %var_3, align 4
  %2446 = load i32, i32* %var_3, align 4
  %2447 = icmp sge i32 %2446, 15
  br i1 %2447, label %if_t261, label %if_f261
if_t261:
  %2448 = load i32, i32* %var_2, align 4
  %2449 = icmp slt i32 %2448, 0
  br i1 %2449, label %if_t262, label %if_f262
if_t262:
  %2450 = load i32, i32* %var_0, align 4
  store i32 65535, i32* %var_0, align 4
  br label %if_n262
if_f262:
  %2451 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  br label %if_n262
if_n262:
  br label %if_n261
if_f261:
  %2452 = load i32, i32* %var_3, align 4
  %2453 = icmp sgt i32 %2452, 0
  br i1 %2453, label %if_t263, label %if_f263
if_t263:
  %2454 = load i32, i32* %var_2, align 4
  %2455 = icmp sgt i32 %2454, 32767
  br i1 %2455, label %if_t264, label %if_f264
if_t264:
  %2456 = load i32, i32* %var_2, align 4
  %2457 = load i32, i32* %var_2, align 4
  %2458 = load i32, i32* %var_3, align 4
  %2459 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2458
  %2460 = load i32, i32* %2459, align 4
  %2461 = sdiv i32 %2457, %2460
  store i32 %2461, i32* %var_2, align 4
  %2462 = load i32, i32* %var_0, align 4
  %2463 = load i32, i32* %var_2, align 4
  %2464 = add i32 %2463, 65536
  %2465 = load i32, i32* %var_3, align 4
  %2466 = sub i32 15, %2465
  %2467 = add i32 %2466, 1
  %2468 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2467
  %2469 = load i32, i32* %2468, align 4
  %2470 = sub i32 %2464, %2469
  store i32 %2470, i32* %var_0, align 4
  br label %if_n264
if_f264:
  %2471 = load i32, i32* %var_0, align 4
  %2472 = load i32, i32* %var_2, align 4
  %2473 = load i32, i32* %var_3, align 4
  %2474 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2473
  %2475 = load i32, i32* %2474, align 4
  %2476 = sdiv i32 %2472, %2475
  store i32 %2476, i32* %var_0, align 4
  br label %if_n264
if_n264:
  br label %if_n263
if_f263:
  %2477 = load i32, i32* %var_0, align 4
  %2478 = load i32, i32* %var_2, align 4
  store i32 %2478, i32* %var_0, align 4
  br label %if_n263
if_n263:
  br label %if_n261
if_n261:
  %2479 = load i32, i32* %var_72, align 4
  %2480 = load i32, i32* %var_0, align 4
  store i32 %2480, i32* %var_72, align 4
  br label %w_c232
w_n232:
  %2481 = load i32, i32* %var_0, align 4
  %2482 = load i32, i32* %var_73, align 4
  store i32 %2482, i32* %var_0, align 4
  %2483 = load i32, i32* %var_70, align 4
  %2484 = load i32, i32* %var_0, align 4
  store i32 %2484, i32* %var_70, align 4
  br label %if_n231
if_n231:
  %var_80 = alloca i32, align 4
  %2485 = load i32, i32* %var_68, align 4
  store i32 %2485, i32* %var_80, align 4
  %var_81 = alloca i32, align 4
  %2486 = load i32, i32* %var_68, align 4
  store i32 %2486, i32* %var_81, align 4
  %var_82 = alloca i32, align 4
  store i32 0, i32* %var_82, align 4
  br label %w_c265
w_c265:
  %2487 = load i32, i32* %var_81, align 4
  %2488 = icmp ne i32 %2487, 0
  br i1 %2488, label %w_b265, label %w_n265
w_b265:
  %2489 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %2490 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %2491 = load i32, i32* %var_2, align 4
  %2492 = load i32, i32* %var_81, align 4
  store i32 %2492, i32* %var_2, align 4
  %2493 = load i32, i32* %var_3, align 4
  store i32 1, i32* %var_3, align 4
  br label %w_c266
w_c266:
  %2494 = load i32, i32* %var_1, align 4
  %2495 = icmp slt i32 %2494, 16
  br i1 %2495, label %w_b266, label %w_n266
w_b266:
  %2496 = load i32, i32* %var_2, align 4
  %2497 = srem i32 %2496, 2
  %2498 = icmp ne i32 %2497, 0
  br i1 %2498, label %and_next_268, label %if_n267
and_next_268:
  %2499 = load i32, i32* %var_3, align 4
  %2500 = srem i32 %2499, 2
  %2501 = icmp ne i32 %2500, 0
  br i1 %2501, label %if_t267, label %if_n267
if_t267:
  %2502 = load i32, i32* %var_0, align 4
  %2503 = load i32, i32* %var_0, align 4
  %2504 = load i32, i32* %var_1, align 4
  %2505 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2504
  %2506 = load i32, i32* %2505, align 4
  %2507 = mul i32 1, %2506
  %2508 = add i32 %2503, %2507
  store i32 %2508, i32* %var_0, align 4
  br label %if_n267
if_n267:
  %2509 = load i32, i32* %var_2, align 4
  %2510 = load i32, i32* %var_2, align 4
  %2511 = sdiv i32 %2510, 2
  store i32 %2511, i32* %var_2, align 4
  %2512 = load i32, i32* %var_3, align 4
  %2513 = load i32, i32* %var_3, align 4
  %2514 = sdiv i32 %2513, 2
  store i32 %2514, i32* %var_3, align 4
  %2515 = load i32, i32* %var_1, align 4
  %2516 = load i32, i32* %var_1, align 4
  %2517 = add i32 %2516, 1
  store i32 %2517, i32* %var_1, align 4
  br label %w_c266
w_n266:
  %2518 = load i32, i32* %var_0, align 4
  %2519 = icmp ne i32 %2518, 0
  br i1 %2519, label %if_t269, label %if_n269
if_t269:
  %var_83 = alloca i32, align 4
  %2520 = load i32, i32* %var_82, align 4
  store i32 %2520, i32* %var_83, align 4
  %var_84 = alloca i32, align 4
  %2521 = load i32, i32* %var_80, align 4
  store i32 %2521, i32* %var_84, align 4
  %var_85 = alloca i32, align 4
  br label %w_c270
w_c270:
  %2522 = load i32, i32* %var_84, align 4
  %2523 = icmp ne i32 %2522, 0
  br i1 %2523, label %w_b270, label %w_n270
w_b270:
  %2524 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %2525 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %2526 = load i32, i32* %var_2, align 4
  %2527 = load i32, i32* %var_83, align 4
  store i32 %2527, i32* %var_2, align 4
  %2528 = load i32, i32* %var_3, align 4
  %2529 = load i32, i32* %var_84, align 4
  store i32 %2529, i32* %var_3, align 4
  br label %w_c271
w_c271:
  %2530 = load i32, i32* %var_1, align 4
  %2531 = icmp slt i32 %2530, 16
  br i1 %2531, label %w_b271, label %w_n271
w_b271:
  %2532 = load i32, i32* %var_2, align 4
  %2533 = srem i32 %2532, 2
  %2534 = icmp ne i32 %2533, 0
  br i1 %2534, label %if_t272, label %if_f272
if_t272:
  %2535 = load i32, i32* %var_3, align 4
  %2536 = srem i32 %2535, 2
  %2537 = icmp eq i32 %2536, 0
  br i1 %2537, label %if_t273, label %if_n273
if_t273:
  %2538 = load i32, i32* %var_0, align 4
  %2539 = load i32, i32* %var_0, align 4
  %2540 = load i32, i32* %var_1, align 4
  %2541 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2540
  %2542 = load i32, i32* %2541, align 4
  %2543 = mul i32 1, %2542
  %2544 = add i32 %2539, %2543
  store i32 %2544, i32* %var_0, align 4
  br label %if_n273
if_n273:
  br label %if_n272
if_f272:
  %2545 = load i32, i32* %var_3, align 4
  %2546 = srem i32 %2545, 2
  %2547 = icmp ne i32 %2546, 0
  br i1 %2547, label %if_t274, label %if_n274
if_t274:
  %2548 = load i32, i32* %var_0, align 4
  %2549 = load i32, i32* %var_0, align 4
  %2550 = load i32, i32* %var_1, align 4
  %2551 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2550
  %2552 = load i32, i32* %2551, align 4
  %2553 = mul i32 1, %2552
  %2554 = add i32 %2549, %2553
  store i32 %2554, i32* %var_0, align 4
  br label %if_n274
if_n274:
  br label %if_n272
if_n272:
  %2555 = load i32, i32* %var_2, align 4
  %2556 = load i32, i32* %var_2, align 4
  %2557 = sdiv i32 %2556, 2
  store i32 %2557, i32* %var_2, align 4
  %2558 = load i32, i32* %var_3, align 4
  %2559 = load i32, i32* %var_3, align 4
  %2560 = sdiv i32 %2559, 2
  store i32 %2560, i32* %var_3, align 4
  %2561 = load i32, i32* %var_1, align 4
  %2562 = load i32, i32* %var_1, align 4
  %2563 = add i32 %2562, 1
  store i32 %2563, i32* %var_1, align 4
  br label %w_c271
w_n271:
  %2564 = load i32, i32* %var_85, align 4
  %2565 = load i32, i32* %var_0, align 4
  store i32 %2565, i32* %var_85, align 4
  %2566 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %2567 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %2568 = load i32, i32* %var_2, align 4
  %2569 = load i32, i32* %var_83, align 4
  store i32 %2569, i32* %var_2, align 4
  %2570 = load i32, i32* %var_3, align 4
  %2571 = load i32, i32* %var_84, align 4
  store i32 %2571, i32* %var_3, align 4
  br label %w_c275
w_c275:
  %2572 = load i32, i32* %var_1, align 4
  %2573 = icmp slt i32 %2572, 16
  br i1 %2573, label %w_b275, label %w_n275
w_b275:
  %2574 = load i32, i32* %var_2, align 4
  %2575 = srem i32 %2574, 2
  %2576 = icmp ne i32 %2575, 0
  br i1 %2576, label %and_next_277, label %if_n276
and_next_277:
  %2577 = load i32, i32* %var_3, align 4
  %2578 = srem i32 %2577, 2
  %2579 = icmp ne i32 %2578, 0
  br i1 %2579, label %if_t276, label %if_n276
if_t276:
  %2580 = load i32, i32* %var_0, align 4
  %2581 = load i32, i32* %var_0, align 4
  %2582 = load i32, i32* %var_1, align 4
  %2583 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2582
  %2584 = load i32, i32* %2583, align 4
  %2585 = mul i32 1, %2584
  %2586 = add i32 %2581, %2585
  store i32 %2586, i32* %var_0, align 4
  br label %if_n276
if_n276:
  %2587 = load i32, i32* %var_2, align 4
  %2588 = load i32, i32* %var_2, align 4
  %2589 = sdiv i32 %2588, 2
  store i32 %2589, i32* %var_2, align 4
  %2590 = load i32, i32* %var_3, align 4
  %2591 = load i32, i32* %var_3, align 4
  %2592 = sdiv i32 %2591, 2
  store i32 %2592, i32* %var_3, align 4
  %2593 = load i32, i32* %var_1, align 4
  %2594 = load i32, i32* %var_1, align 4
  %2595 = add i32 %2594, 1
  store i32 %2595, i32* %var_1, align 4
  br label %w_c275
w_n275:
  %2596 = load i32, i32* %var_84, align 4
  %2597 = load i32, i32* %var_0, align 4
  store i32 %2597, i32* %var_84, align 4
  %2598 = icmp sgt i32 1, 15
  br i1 %2598, label %if_t278, label %if_f278
if_t278:
  %2599 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  br label %if_n278
if_f278:
  %2600 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %2601 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %2602 = load i32, i32* %var_2, align 4
  %2603 = load i32, i32* %var_84, align 4
  %2604 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %2605 = load i32, i32* %2604, align 4
  %2606 = mul i32 %2603, %2605
  store i32 %2606, i32* %var_2, align 4
  %2607 = load i32, i32* %var_3, align 4
  store i32 65535, i32* %var_3, align 4
  br label %w_c279
w_c279:
  %2608 = load i32, i32* %var_1, align 4
  %2609 = icmp slt i32 %2608, 16
  br i1 %2609, label %w_b279, label %w_n279
w_b279:
  %2610 = load i32, i32* %var_2, align 4
  %2611 = srem i32 %2610, 2
  %2612 = icmp ne i32 %2611, 0
  br i1 %2612, label %and_next_281, label %if_n280
and_next_281:
  %2613 = load i32, i32* %var_3, align 4
  %2614 = srem i32 %2613, 2
  %2615 = icmp ne i32 %2614, 0
  br i1 %2615, label %if_t280, label %if_n280
if_t280:
  %2616 = load i32, i32* %var_0, align 4
  %2617 = load i32, i32* %var_0, align 4
  %2618 = load i32, i32* %var_1, align 4
  %2619 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2618
  %2620 = load i32, i32* %2619, align 4
  %2621 = mul i32 1, %2620
  %2622 = add i32 %2617, %2621
  store i32 %2622, i32* %var_0, align 4
  br label %if_n280
if_n280:
  %2623 = load i32, i32* %var_2, align 4
  %2624 = load i32, i32* %var_2, align 4
  %2625 = sdiv i32 %2624, 2
  store i32 %2625, i32* %var_2, align 4
  %2626 = load i32, i32* %var_3, align 4
  %2627 = load i32, i32* %var_3, align 4
  %2628 = sdiv i32 %2627, 2
  store i32 %2628, i32* %var_3, align 4
  %2629 = load i32, i32* %var_1, align 4
  %2630 = load i32, i32* %var_1, align 4
  %2631 = add i32 %2630, 1
  store i32 %2631, i32* %var_1, align 4
  br label %w_c279
w_n279:
  br label %if_n278
if_n278:
  %2632 = load i32, i32* %var_84, align 4
  %2633 = load i32, i32* %var_0, align 4
  store i32 %2633, i32* %var_84, align 4
  %2634 = load i32, i32* %var_83, align 4
  %2635 = load i32, i32* %var_85, align 4
  store i32 %2635, i32* %var_83, align 4
  br label %w_c270
w_n270:
  %2636 = load i32, i32* %var_0, align 4
  %2637 = load i32, i32* %var_83, align 4
  store i32 %2637, i32* %var_0, align 4
  %2638 = load i32, i32* %var_82, align 4
  %2639 = load i32, i32* %var_0, align 4
  store i32 %2639, i32* %var_82, align 4
  br label %if_n269
if_n269:
  %var_86 = alloca i32, align 4
  %2640 = load i32, i32* %var_80, align 4
  store i32 %2640, i32* %var_86, align 4
  %var_87 = alloca i32, align 4
  %2641 = load i32, i32* %var_80, align 4
  store i32 %2641, i32* %var_87, align 4
  %var_88 = alloca i32, align 4
  br label %w_c282
w_c282:
  %2642 = load i32, i32* %var_87, align 4
  %2643 = icmp ne i32 %2642, 0
  br i1 %2643, label %w_b282, label %w_n282
w_b282:
  %2644 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %2645 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %2646 = load i32, i32* %var_2, align 4
  %2647 = load i32, i32* %var_86, align 4
  store i32 %2647, i32* %var_2, align 4
  %2648 = load i32, i32* %var_3, align 4
  %2649 = load i32, i32* %var_87, align 4
  store i32 %2649, i32* %var_3, align 4
  br label %w_c283
w_c283:
  %2650 = load i32, i32* %var_1, align 4
  %2651 = icmp slt i32 %2650, 16
  br i1 %2651, label %w_b283, label %w_n283
w_b283:
  %2652 = load i32, i32* %var_2, align 4
  %2653 = srem i32 %2652, 2
  %2654 = icmp ne i32 %2653, 0
  br i1 %2654, label %if_t284, label %if_f284
if_t284:
  %2655 = load i32, i32* %var_3, align 4
  %2656 = srem i32 %2655, 2
  %2657 = icmp eq i32 %2656, 0
  br i1 %2657, label %if_t285, label %if_n285
if_t285:
  %2658 = load i32, i32* %var_0, align 4
  %2659 = load i32, i32* %var_0, align 4
  %2660 = load i32, i32* %var_1, align 4
  %2661 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2660
  %2662 = load i32, i32* %2661, align 4
  %2663 = mul i32 1, %2662
  %2664 = add i32 %2659, %2663
  store i32 %2664, i32* %var_0, align 4
  br label %if_n285
if_n285:
  br label %if_n284
if_f284:
  %2665 = load i32, i32* %var_3, align 4
  %2666 = srem i32 %2665, 2
  %2667 = icmp ne i32 %2666, 0
  br i1 %2667, label %if_t286, label %if_n286
if_t286:
  %2668 = load i32, i32* %var_0, align 4
  %2669 = load i32, i32* %var_0, align 4
  %2670 = load i32, i32* %var_1, align 4
  %2671 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2670
  %2672 = load i32, i32* %2671, align 4
  %2673 = mul i32 1, %2672
  %2674 = add i32 %2669, %2673
  store i32 %2674, i32* %var_0, align 4
  br label %if_n286
if_n286:
  br label %if_n284
if_n284:
  %2675 = load i32, i32* %var_2, align 4
  %2676 = load i32, i32* %var_2, align 4
  %2677 = sdiv i32 %2676, 2
  store i32 %2677, i32* %var_2, align 4
  %2678 = load i32, i32* %var_3, align 4
  %2679 = load i32, i32* %var_3, align 4
  %2680 = sdiv i32 %2679, 2
  store i32 %2680, i32* %var_3, align 4
  %2681 = load i32, i32* %var_1, align 4
  %2682 = load i32, i32* %var_1, align 4
  %2683 = add i32 %2682, 1
  store i32 %2683, i32* %var_1, align 4
  br label %w_c283
w_n283:
  %2684 = load i32, i32* %var_88, align 4
  %2685 = load i32, i32* %var_0, align 4
  store i32 %2685, i32* %var_88, align 4
  %2686 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %2687 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %2688 = load i32, i32* %var_2, align 4
  %2689 = load i32, i32* %var_86, align 4
  store i32 %2689, i32* %var_2, align 4
  %2690 = load i32, i32* %var_3, align 4
  %2691 = load i32, i32* %var_87, align 4
  store i32 %2691, i32* %var_3, align 4
  br label %w_c287
w_c287:
  %2692 = load i32, i32* %var_1, align 4
  %2693 = icmp slt i32 %2692, 16
  br i1 %2693, label %w_b287, label %w_n287
w_b287:
  %2694 = load i32, i32* %var_2, align 4
  %2695 = srem i32 %2694, 2
  %2696 = icmp ne i32 %2695, 0
  br i1 %2696, label %and_next_289, label %if_n288
and_next_289:
  %2697 = load i32, i32* %var_3, align 4
  %2698 = srem i32 %2697, 2
  %2699 = icmp ne i32 %2698, 0
  br i1 %2699, label %if_t288, label %if_n288
if_t288:
  %2700 = load i32, i32* %var_0, align 4
  %2701 = load i32, i32* %var_0, align 4
  %2702 = load i32, i32* %var_1, align 4
  %2703 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2702
  %2704 = load i32, i32* %2703, align 4
  %2705 = mul i32 1, %2704
  %2706 = add i32 %2701, %2705
  store i32 %2706, i32* %var_0, align 4
  br label %if_n288
if_n288:
  %2707 = load i32, i32* %var_2, align 4
  %2708 = load i32, i32* %var_2, align 4
  %2709 = sdiv i32 %2708, 2
  store i32 %2709, i32* %var_2, align 4
  %2710 = load i32, i32* %var_3, align 4
  %2711 = load i32, i32* %var_3, align 4
  %2712 = sdiv i32 %2711, 2
  store i32 %2712, i32* %var_3, align 4
  %2713 = load i32, i32* %var_1, align 4
  %2714 = load i32, i32* %var_1, align 4
  %2715 = add i32 %2714, 1
  store i32 %2715, i32* %var_1, align 4
  br label %w_c287
w_n287:
  %2716 = load i32, i32* %var_87, align 4
  %2717 = load i32, i32* %var_0, align 4
  store i32 %2717, i32* %var_87, align 4
  %2718 = icmp sgt i32 1, 15
  br i1 %2718, label %if_t290, label %if_f290
if_t290:
  %2719 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  br label %if_n290
if_f290:
  %2720 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %2721 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %2722 = load i32, i32* %var_2, align 4
  %2723 = load i32, i32* %var_87, align 4
  %2724 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %2725 = load i32, i32* %2724, align 4
  %2726 = mul i32 %2723, %2725
  store i32 %2726, i32* %var_2, align 4
  %2727 = load i32, i32* %var_3, align 4
  store i32 65535, i32* %var_3, align 4
  br label %w_c291
w_c291:
  %2728 = load i32, i32* %var_1, align 4
  %2729 = icmp slt i32 %2728, 16
  br i1 %2729, label %w_b291, label %w_n291
w_b291:
  %2730 = load i32, i32* %var_2, align 4
  %2731 = srem i32 %2730, 2
  %2732 = icmp ne i32 %2731, 0
  br i1 %2732, label %and_next_293, label %if_n292
and_next_293:
  %2733 = load i32, i32* %var_3, align 4
  %2734 = srem i32 %2733, 2
  %2735 = icmp ne i32 %2734, 0
  br i1 %2735, label %if_t292, label %if_n292
if_t292:
  %2736 = load i32, i32* %var_0, align 4
  %2737 = load i32, i32* %var_0, align 4
  %2738 = load i32, i32* %var_1, align 4
  %2739 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2738
  %2740 = load i32, i32* %2739, align 4
  %2741 = mul i32 1, %2740
  %2742 = add i32 %2737, %2741
  store i32 %2742, i32* %var_0, align 4
  br label %if_n292
if_n292:
  %2743 = load i32, i32* %var_2, align 4
  %2744 = load i32, i32* %var_2, align 4
  %2745 = sdiv i32 %2744, 2
  store i32 %2745, i32* %var_2, align 4
  %2746 = load i32, i32* %var_3, align 4
  %2747 = load i32, i32* %var_3, align 4
  %2748 = sdiv i32 %2747, 2
  store i32 %2748, i32* %var_3, align 4
  %2749 = load i32, i32* %var_1, align 4
  %2750 = load i32, i32* %var_1, align 4
  %2751 = add i32 %2750, 1
  store i32 %2751, i32* %var_1, align 4
  br label %w_c291
w_n291:
  br label %if_n290
if_n290:
  %2752 = load i32, i32* %var_87, align 4
  %2753 = load i32, i32* %var_0, align 4
  store i32 %2753, i32* %var_87, align 4
  %2754 = load i32, i32* %var_86, align 4
  %2755 = load i32, i32* %var_88, align 4
  store i32 %2755, i32* %var_86, align 4
  br label %w_c282
w_n282:
  %2756 = load i32, i32* %var_0, align 4
  %2757 = load i32, i32* %var_86, align 4
  store i32 %2757, i32* %var_0, align 4
  %2758 = load i32, i32* %var_80, align 4
  %2759 = load i32, i32* %var_0, align 4
  store i32 %2759, i32* %var_80, align 4
  %2760 = load i32, i32* %var_2, align 4
  %2761 = load i32, i32* %var_81, align 4
  store i32 %2761, i32* %var_2, align 4
  %2762 = load i32, i32* %var_3, align 4
  store i32 1, i32* %var_3, align 4
  %2763 = load i32, i32* %var_3, align 4
  %2764 = icmp sge i32 %2763, 15
  br i1 %2764, label %if_t294, label %if_f294
if_t294:
  %2765 = load i32, i32* %var_2, align 4
  %2766 = icmp slt i32 %2765, 0
  br i1 %2766, label %if_t295, label %if_f295
if_t295:
  %2767 = load i32, i32* %var_0, align 4
  store i32 65535, i32* %var_0, align 4
  br label %if_n295
if_f295:
  %2768 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  br label %if_n295
if_n295:
  br label %if_n294
if_f294:
  %2769 = load i32, i32* %var_3, align 4
  %2770 = icmp sgt i32 %2769, 0
  br i1 %2770, label %if_t296, label %if_f296
if_t296:
  %2771 = load i32, i32* %var_2, align 4
  %2772 = icmp sgt i32 %2771, 32767
  br i1 %2772, label %if_t297, label %if_f297
if_t297:
  %2773 = load i32, i32* %var_2, align 4
  %2774 = load i32, i32* %var_2, align 4
  %2775 = load i32, i32* %var_3, align 4
  %2776 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2775
  %2777 = load i32, i32* %2776, align 4
  %2778 = sdiv i32 %2774, %2777
  store i32 %2778, i32* %var_2, align 4
  %2779 = load i32, i32* %var_0, align 4
  %2780 = load i32, i32* %var_2, align 4
  %2781 = add i32 %2780, 65536
  %2782 = load i32, i32* %var_3, align 4
  %2783 = sub i32 15, %2782
  %2784 = add i32 %2783, 1
  %2785 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2784
  %2786 = load i32, i32* %2785, align 4
  %2787 = sub i32 %2781, %2786
  store i32 %2787, i32* %var_0, align 4
  br label %if_n297
if_f297:
  %2788 = load i32, i32* %var_0, align 4
  %2789 = load i32, i32* %var_2, align 4
  %2790 = load i32, i32* %var_3, align 4
  %2791 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2790
  %2792 = load i32, i32* %2791, align 4
  %2793 = sdiv i32 %2789, %2792
  store i32 %2793, i32* %var_0, align 4
  br label %if_n297
if_n297:
  br label %if_n296
if_f296:
  %2794 = load i32, i32* %var_0, align 4
  %2795 = load i32, i32* %var_2, align 4
  store i32 %2795, i32* %var_0, align 4
  br label %if_n296
if_n296:
  br label %if_n294
if_n294:
  %2796 = load i32, i32* %var_81, align 4
  %2797 = load i32, i32* %var_0, align 4
  store i32 %2797, i32* %var_81, align 4
  br label %w_c265
w_n265:
  %2798 = load i32, i32* %var_0, align 4
  %2799 = load i32, i32* %var_82, align 4
  store i32 %2799, i32* %var_0, align 4
  %2800 = load i32, i32* %var_68, align 4
  %2801 = load i32, i32* %var_0, align 4
  store i32 %2801, i32* %var_68, align 4
  %2802 = load i32, i32* %var_2, align 4
  %2803 = load i32, i32* %var_69, align 4
  store i32 %2803, i32* %var_2, align 4
  %2804 = load i32, i32* %var_3, align 4
  store i32 1, i32* %var_3, align 4
  %2805 = load i32, i32* %var_3, align 4
  %2806 = icmp sge i32 %2805, 15
  br i1 %2806, label %if_t298, label %if_f298
if_t298:
  %2807 = load i32, i32* %var_2, align 4
  %2808 = icmp slt i32 %2807, 0
  br i1 %2808, label %if_t299, label %if_f299
if_t299:
  %2809 = load i32, i32* %var_0, align 4
  store i32 65535, i32* %var_0, align 4
  br label %if_n299
if_f299:
  %2810 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  br label %if_n299
if_n299:
  br label %if_n298
if_f298:
  %2811 = load i32, i32* %var_3, align 4
  %2812 = icmp sgt i32 %2811, 0
  br i1 %2812, label %if_t300, label %if_f300
if_t300:
  %2813 = load i32, i32* %var_2, align 4
  %2814 = icmp sgt i32 %2813, 32767
  br i1 %2814, label %if_t301, label %if_f301
if_t301:
  %2815 = load i32, i32* %var_2, align 4
  %2816 = load i32, i32* %var_2, align 4
  %2817 = load i32, i32* %var_3, align 4
  %2818 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2817
  %2819 = load i32, i32* %2818, align 4
  %2820 = sdiv i32 %2816, %2819
  store i32 %2820, i32* %var_2, align 4
  %2821 = load i32, i32* %var_0, align 4
  %2822 = load i32, i32* %var_2, align 4
  %2823 = add i32 %2822, 65536
  %2824 = load i32, i32* %var_3, align 4
  %2825 = sub i32 15, %2824
  %2826 = add i32 %2825, 1
  %2827 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2826
  %2828 = load i32, i32* %2827, align 4
  %2829 = sub i32 %2823, %2828
  store i32 %2829, i32* %var_0, align 4
  br label %if_n301
if_f301:
  %2830 = load i32, i32* %var_0, align 4
  %2831 = load i32, i32* %var_2, align 4
  %2832 = load i32, i32* %var_3, align 4
  %2833 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2832
  %2834 = load i32, i32* %2833, align 4
  %2835 = sdiv i32 %2831, %2834
  store i32 %2835, i32* %var_0, align 4
  br label %if_n301
if_n301:
  br label %if_n300
if_f300:
  %2836 = load i32, i32* %var_0, align 4
  %2837 = load i32, i32* %var_2, align 4
  store i32 %2837, i32* %var_0, align 4
  br label %if_n300
if_n300:
  br label %if_n298
if_n298:
  %2838 = load i32, i32* %var_69, align 4
  %2839 = load i32, i32* %var_0, align 4
  store i32 %2839, i32* %var_69, align 4
  br label %w_c227
w_n227:
  %2840 = load i32, i32* %var_0, align 4
  %2841 = load i32, i32* %var_70, align 4
  store i32 %2841, i32* %var_0, align 4
  %2842 = load i32, i32* %var_4, align 4
  %2843 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2842
  %2844 = load i32, i32* %2843, align 4
  %2845 = load i32, i32* %var_0, align 4
  %2846 = icmp ne i32 %2844, %2845
  br i1 %2846, label %if_t302, label %if_n302
if_t302:
  ret i32 1
if_n302:
  %2847 = load i32, i32* %var_4, align 4
  %2848 = load i32, i32* %var_4, align 4
  %2849 = add i32 %2848, 1
  store i32 %2849, i32* %var_4, align 4
  br label %w_c226
w_n226:
  ret i32 0
}

declare void @putint(i32)

declare void @putch(i32)

define i32 @main() {
entry:
  %0 = call i32 @long_func()
  ret i32 %0
}

