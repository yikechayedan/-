; ModuleID = 'moudle'
source_filename = "moudle"

@SHIFT_TABLE = global [16 x i32] [i32 1, i32 2, i32 4, i32 8, i32 16, i32 32, i32 64, i32 128, i32 256, i32 512, i32 1024, i32 2048, i32 4096, i32 8192, i32 16384, i32 32768], align 4

define i32 @long_func() {
entry:
  %ans_0 = alloca i32, align 4
  %i_1 = alloca i32, align 4
  %x_2 = alloca i32, align 4
  %y_3 = alloca i32, align 4
  %cur_4 = alloca i32, align 4
  %pl_5 = alloca i32, align 4
  store i32 2, i32* %pl_5, align 4
  %pr_6 = alloca i32, align 4
  store i32 0, i32* %pr_6, align 4
  %pres_7 = alloca i32, align 4
  store i32 1, i32* %pres_7, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %pr_6, align 4
  %1 = icmp sgt i32 %0, 0
  br i1 %1, label %w_b0, label %w_n0
w_b0:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %2 = load i32, i32* %pr_6, align 4
  store i32 %2, i32* %x_2, align 4
  store i32 1, i32* %y_3, align 4
  br label %w_c1
w_c1:
  %3 = load i32, i32* %i_1, align 4
  %4 = icmp slt i32 %3, 16
  br i1 %4, label %w_b1, label %w_n1
w_b1:
  %5 = load i32, i32* %x_2, align 4
  %6 = srem i32 %5, 2
  %7 = icmp ne i32 %6, 0
  br i1 %7, label %and_next_3, label %if_n2
and_next_3:
  %8 = load i32, i32* %y_3, align 4
  %9 = srem i32 %8, 2
  %10 = icmp ne i32 %9, 0
  br i1 %10, label %if_t2, label %if_n2
if_t2:
  %11 = load i32, i32* %ans_0, align 4
  %12 = load i32, i32* %i_1, align 4
  %13 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %12
  %14 = load i32, i32* %13, align 4
  %15 = mul i32 1, %14
  %16 = add i32 %11, %15
  store i32 %16, i32* %ans_0, align 4
  br label %if_n2
if_n2:
  %17 = load i32, i32* %x_2, align 4
  %18 = sdiv i32 %17, 2
  store i32 %18, i32* %x_2, align 4
  %19 = load i32, i32* %y_3, align 4
  %20 = sdiv i32 %19, 2
  store i32 %20, i32* %y_3, align 4
  %21 = load i32, i32* %i_1, align 4
  %22 = add i32 %21, 1
  store i32 %22, i32* %i_1, align 4
  br label %w_c1
w_n1:
  %23 = load i32, i32* %ans_0, align 4
  %24 = icmp ne i32 %23, 0
  br i1 %24, label %if_t4, label %if_n4
if_t4:
  %ml_8 = alloca i32, align 4
  %25 = load i32, i32* %pres_7, align 4
  store i32 %25, i32* %ml_8, align 4
  %mr_9 = alloca i32, align 4
  %26 = load i32, i32* %pl_5, align 4
  store i32 %26, i32* %mr_9, align 4
  %mres_10 = alloca i32, align 4
  store i32 0, i32* %mres_10, align 4
  br label %w_c5
w_c5:
  %27 = load i32, i32* %mr_9, align 4
  %28 = icmp ne i32 %27, 0
  br i1 %28, label %w_b5, label %w_n5
w_b5:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %29 = load i32, i32* %mr_9, align 4
  store i32 %29, i32* %x_2, align 4
  store i32 1, i32* %y_3, align 4
  br label %w_c6
w_c6:
  %30 = load i32, i32* %i_1, align 4
  %31 = icmp slt i32 %30, 16
  br i1 %31, label %w_b6, label %w_n6
w_b6:
  %32 = load i32, i32* %x_2, align 4
  %33 = srem i32 %32, 2
  %34 = icmp ne i32 %33, 0
  br i1 %34, label %and_next_8, label %if_n7
and_next_8:
  %35 = load i32, i32* %y_3, align 4
  %36 = srem i32 %35, 2
  %37 = icmp ne i32 %36, 0
  br i1 %37, label %if_t7, label %if_n7
if_t7:
  %38 = load i32, i32* %ans_0, align 4
  %39 = load i32, i32* %i_1, align 4
  %40 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %39
  %41 = load i32, i32* %40, align 4
  %42 = mul i32 1, %41
  %43 = add i32 %38, %42
  store i32 %43, i32* %ans_0, align 4
  br label %if_n7
if_n7:
  %44 = load i32, i32* %x_2, align 4
  %45 = sdiv i32 %44, 2
  store i32 %45, i32* %x_2, align 4
  %46 = load i32, i32* %y_3, align 4
  %47 = sdiv i32 %46, 2
  store i32 %47, i32* %y_3, align 4
  %48 = load i32, i32* %i_1, align 4
  %49 = add i32 %48, 1
  store i32 %49, i32* %i_1, align 4
  br label %w_c6
w_n6:
  %50 = load i32, i32* %ans_0, align 4
  %51 = icmp ne i32 %50, 0
  br i1 %51, label %if_t9, label %if_n9
if_t9:
  %al_11 = alloca i32, align 4
  %52 = load i32, i32* %mres_10, align 4
  store i32 %52, i32* %al_11, align 4
  %c_12 = alloca i32, align 4
  %53 = load i32, i32* %ml_8, align 4
  store i32 %53, i32* %c_12, align 4
  %sum_13 = alloca i32, align 4
  br label %w_c10
w_c10:
  %54 = load i32, i32* %c_12, align 4
  %55 = icmp ne i32 %54, 0
  br i1 %55, label %w_b10, label %w_n10
w_b10:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %56 = load i32, i32* %al_11, align 4
  store i32 %56, i32* %x_2, align 4
  %57 = load i32, i32* %c_12, align 4
  store i32 %57, i32* %y_3, align 4
  br label %w_c11
w_c11:
  %58 = load i32, i32* %i_1, align 4
  %59 = icmp slt i32 %58, 16
  br i1 %59, label %w_b11, label %w_n11
w_b11:
  %60 = load i32, i32* %x_2, align 4
  %61 = srem i32 %60, 2
  %62 = icmp ne i32 %61, 0
  br i1 %62, label %if_t12, label %if_f12
if_t12:
  %63 = load i32, i32* %y_3, align 4
  %64 = srem i32 %63, 2
  %65 = icmp eq i32 %64, 0
  br i1 %65, label %if_t13, label %if_n13
if_t13:
  %66 = load i32, i32* %ans_0, align 4
  %67 = load i32, i32* %i_1, align 4
  %68 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %67
  %69 = load i32, i32* %68, align 4
  %70 = mul i32 1, %69
  %71 = add i32 %66, %70
  store i32 %71, i32* %ans_0, align 4
  br label %if_n13
if_n13:
  br label %if_n12
if_f12:
  %72 = load i32, i32* %y_3, align 4
  %73 = srem i32 %72, 2
  %74 = icmp ne i32 %73, 0
  br i1 %74, label %if_t14, label %if_n14
if_t14:
  %75 = load i32, i32* %ans_0, align 4
  %76 = load i32, i32* %i_1, align 4
  %77 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %76
  %78 = load i32, i32* %77, align 4
  %79 = mul i32 1, %78
  %80 = add i32 %75, %79
  store i32 %80, i32* %ans_0, align 4
  br label %if_n14
if_n14:
  br label %if_n12
if_n12:
  %81 = load i32, i32* %x_2, align 4
  %82 = sdiv i32 %81, 2
  store i32 %82, i32* %x_2, align 4
  %83 = load i32, i32* %y_3, align 4
  %84 = sdiv i32 %83, 2
  store i32 %84, i32* %y_3, align 4
  %85 = load i32, i32* %i_1, align 4
  %86 = add i32 %85, 1
  store i32 %86, i32* %i_1, align 4
  br label %w_c11
w_n11:
  %87 = load i32, i32* %ans_0, align 4
  store i32 %87, i32* %sum_13, align 4
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %88 = load i32, i32* %al_11, align 4
  store i32 %88, i32* %x_2, align 4
  %89 = load i32, i32* %c_12, align 4
  store i32 %89, i32* %y_3, align 4
  br label %w_c15
w_c15:
  %90 = load i32, i32* %i_1, align 4
  %91 = icmp slt i32 %90, 16
  br i1 %91, label %w_b15, label %w_n15
w_b15:
  %92 = load i32, i32* %x_2, align 4
  %93 = srem i32 %92, 2
  %94 = icmp ne i32 %93, 0
  br i1 %94, label %and_next_17, label %if_n16
and_next_17:
  %95 = load i32, i32* %y_3, align 4
  %96 = srem i32 %95, 2
  %97 = icmp ne i32 %96, 0
  br i1 %97, label %if_t16, label %if_n16
if_t16:
  %98 = load i32, i32* %ans_0, align 4
  %99 = load i32, i32* %i_1, align 4
  %100 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %99
  %101 = load i32, i32* %100, align 4
  %102 = mul i32 1, %101
  %103 = add i32 %98, %102
  store i32 %103, i32* %ans_0, align 4
  br label %if_n16
if_n16:
  %104 = load i32, i32* %x_2, align 4
  %105 = sdiv i32 %104, 2
  store i32 %105, i32* %x_2, align 4
  %106 = load i32, i32* %y_3, align 4
  %107 = sdiv i32 %106, 2
  store i32 %107, i32* %y_3, align 4
  %108 = load i32, i32* %i_1, align 4
  %109 = add i32 %108, 1
  store i32 %109, i32* %i_1, align 4
  br label %w_c15
w_n15:
  %110 = load i32, i32* %ans_0, align 4
  store i32 %110, i32* %c_12, align 4
  %111 = icmp sgt i32 1, 15
  br i1 %111, label %if_t18, label %if_f18
if_t18:
  store i32 0, i32* %ans_0, align 4
  br label %if_n18
if_f18:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %112 = load i32, i32* %c_12, align 4
  %113 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %114 = load i32, i32* %113, align 4
  %115 = mul i32 %112, %114
  store i32 %115, i32* %x_2, align 4
  store i32 65535, i32* %y_3, align 4
  br label %w_c19
w_c19:
  %116 = load i32, i32* %i_1, align 4
  %117 = icmp slt i32 %116, 16
  br i1 %117, label %w_b19, label %w_n19
w_b19:
  %118 = load i32, i32* %x_2, align 4
  %119 = srem i32 %118, 2
  %120 = icmp ne i32 %119, 0
  br i1 %120, label %and_next_21, label %if_n20
and_next_21:
  %121 = load i32, i32* %y_3, align 4
  %122 = srem i32 %121, 2
  %123 = icmp ne i32 %122, 0
  br i1 %123, label %if_t20, label %if_n20
if_t20:
  %124 = load i32, i32* %ans_0, align 4
  %125 = load i32, i32* %i_1, align 4
  %126 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %125
  %127 = load i32, i32* %126, align 4
  %128 = mul i32 1, %127
  %129 = add i32 %124, %128
  store i32 %129, i32* %ans_0, align 4
  br label %if_n20
if_n20:
  %130 = load i32, i32* %x_2, align 4
  %131 = sdiv i32 %130, 2
  store i32 %131, i32* %x_2, align 4
  %132 = load i32, i32* %y_3, align 4
  %133 = sdiv i32 %132, 2
  store i32 %133, i32* %y_3, align 4
  %134 = load i32, i32* %i_1, align 4
  %135 = add i32 %134, 1
  store i32 %135, i32* %i_1, align 4
  br label %w_c19
w_n19:
  br label %if_n18
if_n18:
  %136 = load i32, i32* %ans_0, align 4
  store i32 %136, i32* %c_12, align 4
  %137 = load i32, i32* %sum_13, align 4
  store i32 %137, i32* %al_11, align 4
  br label %w_c10
w_n10:
  %138 = load i32, i32* %al_11, align 4
  store i32 %138, i32* %ans_0, align 4
  %139 = load i32, i32* %ans_0, align 4
  store i32 %139, i32* %mres_10, align 4
  br label %if_n9
if_n9:
  %al_14 = alloca i32, align 4
  %140 = load i32, i32* %ml_8, align 4
  store i32 %140, i32* %al_14, align 4
  %c_15 = alloca i32, align 4
  %141 = load i32, i32* %ml_8, align 4
  store i32 %141, i32* %c_15, align 4
  %sum_16 = alloca i32, align 4
  br label %w_c22
w_c22:
  %142 = load i32, i32* %c_15, align 4
  %143 = icmp ne i32 %142, 0
  br i1 %143, label %w_b22, label %w_n22
w_b22:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %144 = load i32, i32* %al_14, align 4
  store i32 %144, i32* %x_2, align 4
  %145 = load i32, i32* %c_15, align 4
  store i32 %145, i32* %y_3, align 4
  br label %w_c23
w_c23:
  %146 = load i32, i32* %i_1, align 4
  %147 = icmp slt i32 %146, 16
  br i1 %147, label %w_b23, label %w_n23
w_b23:
  %148 = load i32, i32* %x_2, align 4
  %149 = srem i32 %148, 2
  %150 = icmp ne i32 %149, 0
  br i1 %150, label %if_t24, label %if_f24
if_t24:
  %151 = load i32, i32* %y_3, align 4
  %152 = srem i32 %151, 2
  %153 = icmp eq i32 %152, 0
  br i1 %153, label %if_t25, label %if_n25
if_t25:
  %154 = load i32, i32* %ans_0, align 4
  %155 = load i32, i32* %i_1, align 4
  %156 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %155
  %157 = load i32, i32* %156, align 4
  %158 = mul i32 1, %157
  %159 = add i32 %154, %158
  store i32 %159, i32* %ans_0, align 4
  br label %if_n25
if_n25:
  br label %if_n24
if_f24:
  %160 = load i32, i32* %y_3, align 4
  %161 = srem i32 %160, 2
  %162 = icmp ne i32 %161, 0
  br i1 %162, label %if_t26, label %if_n26
if_t26:
  %163 = load i32, i32* %ans_0, align 4
  %164 = load i32, i32* %i_1, align 4
  %165 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %164
  %166 = load i32, i32* %165, align 4
  %167 = mul i32 1, %166
  %168 = add i32 %163, %167
  store i32 %168, i32* %ans_0, align 4
  br label %if_n26
if_n26:
  br label %if_n24
if_n24:
  %169 = load i32, i32* %x_2, align 4
  %170 = sdiv i32 %169, 2
  store i32 %170, i32* %x_2, align 4
  %171 = load i32, i32* %y_3, align 4
  %172 = sdiv i32 %171, 2
  store i32 %172, i32* %y_3, align 4
  %173 = load i32, i32* %i_1, align 4
  %174 = add i32 %173, 1
  store i32 %174, i32* %i_1, align 4
  br label %w_c23
w_n23:
  %175 = load i32, i32* %ans_0, align 4
  store i32 %175, i32* %sum_16, align 4
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %176 = load i32, i32* %al_14, align 4
  store i32 %176, i32* %x_2, align 4
  %177 = load i32, i32* %c_15, align 4
  store i32 %177, i32* %y_3, align 4
  br label %w_c27
w_c27:
  %178 = load i32, i32* %i_1, align 4
  %179 = icmp slt i32 %178, 16
  br i1 %179, label %w_b27, label %w_n27
w_b27:
  %180 = load i32, i32* %x_2, align 4
  %181 = srem i32 %180, 2
  %182 = icmp ne i32 %181, 0
  br i1 %182, label %and_next_29, label %if_n28
and_next_29:
  %183 = load i32, i32* %y_3, align 4
  %184 = srem i32 %183, 2
  %185 = icmp ne i32 %184, 0
  br i1 %185, label %if_t28, label %if_n28
if_t28:
  %186 = load i32, i32* %ans_0, align 4
  %187 = load i32, i32* %i_1, align 4
  %188 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %187
  %189 = load i32, i32* %188, align 4
  %190 = mul i32 1, %189
  %191 = add i32 %186, %190
  store i32 %191, i32* %ans_0, align 4
  br label %if_n28
if_n28:
  %192 = load i32, i32* %x_2, align 4
  %193 = sdiv i32 %192, 2
  store i32 %193, i32* %x_2, align 4
  %194 = load i32, i32* %y_3, align 4
  %195 = sdiv i32 %194, 2
  store i32 %195, i32* %y_3, align 4
  %196 = load i32, i32* %i_1, align 4
  %197 = add i32 %196, 1
  store i32 %197, i32* %i_1, align 4
  br label %w_c27
w_n27:
  %198 = load i32, i32* %ans_0, align 4
  store i32 %198, i32* %c_15, align 4
  %199 = icmp sgt i32 1, 15
  br i1 %199, label %if_t30, label %if_f30
if_t30:
  store i32 0, i32* %ans_0, align 4
  br label %if_n30
if_f30:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %200 = load i32, i32* %c_15, align 4
  %201 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %202 = load i32, i32* %201, align 4
  %203 = mul i32 %200, %202
  store i32 %203, i32* %x_2, align 4
  store i32 65535, i32* %y_3, align 4
  br label %w_c31
w_c31:
  %204 = load i32, i32* %i_1, align 4
  %205 = icmp slt i32 %204, 16
  br i1 %205, label %w_b31, label %w_n31
w_b31:
  %206 = load i32, i32* %x_2, align 4
  %207 = srem i32 %206, 2
  %208 = icmp ne i32 %207, 0
  br i1 %208, label %and_next_33, label %if_n32
and_next_33:
  %209 = load i32, i32* %y_3, align 4
  %210 = srem i32 %209, 2
  %211 = icmp ne i32 %210, 0
  br i1 %211, label %if_t32, label %if_n32
if_t32:
  %212 = load i32, i32* %ans_0, align 4
  %213 = load i32, i32* %i_1, align 4
  %214 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %213
  %215 = load i32, i32* %214, align 4
  %216 = mul i32 1, %215
  %217 = add i32 %212, %216
  store i32 %217, i32* %ans_0, align 4
  br label %if_n32
if_n32:
  %218 = load i32, i32* %x_2, align 4
  %219 = sdiv i32 %218, 2
  store i32 %219, i32* %x_2, align 4
  %220 = load i32, i32* %y_3, align 4
  %221 = sdiv i32 %220, 2
  store i32 %221, i32* %y_3, align 4
  %222 = load i32, i32* %i_1, align 4
  %223 = add i32 %222, 1
  store i32 %223, i32* %i_1, align 4
  br label %w_c31
w_n31:
  br label %if_n30
if_n30:
  %224 = load i32, i32* %ans_0, align 4
  store i32 %224, i32* %c_15, align 4
  %225 = load i32, i32* %sum_16, align 4
  store i32 %225, i32* %al_14, align 4
  br label %w_c22
w_n22:
  %226 = load i32, i32* %al_14, align 4
  store i32 %226, i32* %ans_0, align 4
  %227 = load i32, i32* %ans_0, align 4
  store i32 %227, i32* %ml_8, align 4
  %228 = load i32, i32* %mr_9, align 4
  store i32 %228, i32* %x_2, align 4
  store i32 1, i32* %y_3, align 4
  %229 = load i32, i32* %y_3, align 4
  %230 = icmp sge i32 %229, 15
  br i1 %230, label %if_t34, label %if_f34
if_t34:
  %231 = load i32, i32* %x_2, align 4
  %232 = icmp slt i32 %231, 0
  br i1 %232, label %if_t35, label %if_f35
if_t35:
  store i32 65535, i32* %ans_0, align 4
  br label %if_n35
if_f35:
  store i32 0, i32* %ans_0, align 4
  br label %if_n35
if_n35:
  br label %if_n34
if_f34:
  %233 = load i32, i32* %y_3, align 4
  %234 = icmp sgt i32 %233, 0
  br i1 %234, label %if_t36, label %if_f36
if_t36:
  %235 = load i32, i32* %x_2, align 4
  %236 = icmp sgt i32 %235, 32767
  br i1 %236, label %if_t37, label %if_f37
if_t37:
  %237 = load i32, i32* %x_2, align 4
  %238 = load i32, i32* %y_3, align 4
  %239 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %238
  %240 = load i32, i32* %239, align 4
  %241 = sdiv i32 %237, %240
  store i32 %241, i32* %x_2, align 4
  %242 = load i32, i32* %x_2, align 4
  %243 = add i32 %242, 65536
  %244 = load i32, i32* %y_3, align 4
  %245 = sub i32 15, %244
  %246 = add i32 %245, 1
  %247 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %246
  %248 = load i32, i32* %247, align 4
  %249 = sub i32 %243, %248
  store i32 %249, i32* %ans_0, align 4
  br label %if_n37
if_f37:
  %250 = load i32, i32* %x_2, align 4
  %251 = load i32, i32* %y_3, align 4
  %252 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %251
  %253 = load i32, i32* %252, align 4
  %254 = sdiv i32 %250, %253
  store i32 %254, i32* %ans_0, align 4
  br label %if_n37
if_n37:
  br label %if_n36
if_f36:
  %255 = load i32, i32* %x_2, align 4
  store i32 %255, i32* %ans_0, align 4
  br label %if_n36
if_n36:
  br label %if_n34
if_n34:
  %256 = load i32, i32* %ans_0, align 4
  store i32 %256, i32* %mr_9, align 4
  br label %w_c5
w_n5:
  %257 = load i32, i32* %mres_10, align 4
  store i32 %257, i32* %ans_0, align 4
  %258 = load i32, i32* %ans_0, align 4
  store i32 %258, i32* %pres_7, align 4
  br label %if_n4
if_n4:
  %ml_17 = alloca i32, align 4
  %259 = load i32, i32* %pl_5, align 4
  store i32 %259, i32* %ml_17, align 4
  %mr_18 = alloca i32, align 4
  %260 = load i32, i32* %pl_5, align 4
  store i32 %260, i32* %mr_18, align 4
  %mres_19 = alloca i32, align 4
  store i32 0, i32* %mres_19, align 4
  br label %w_c38
w_c38:
  %261 = load i32, i32* %mr_18, align 4
  %262 = icmp ne i32 %261, 0
  br i1 %262, label %w_b38, label %w_n38
w_b38:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %263 = load i32, i32* %mr_18, align 4
  store i32 %263, i32* %x_2, align 4
  store i32 1, i32* %y_3, align 4
  br label %w_c39
w_c39:
  %264 = load i32, i32* %i_1, align 4
  %265 = icmp slt i32 %264, 16
  br i1 %265, label %w_b39, label %w_n39
w_b39:
  %266 = load i32, i32* %x_2, align 4
  %267 = srem i32 %266, 2
  %268 = icmp ne i32 %267, 0
  br i1 %268, label %and_next_41, label %if_n40
and_next_41:
  %269 = load i32, i32* %y_3, align 4
  %270 = srem i32 %269, 2
  %271 = icmp ne i32 %270, 0
  br i1 %271, label %if_t40, label %if_n40
if_t40:
  %272 = load i32, i32* %ans_0, align 4
  %273 = load i32, i32* %i_1, align 4
  %274 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %273
  %275 = load i32, i32* %274, align 4
  %276 = mul i32 1, %275
  %277 = add i32 %272, %276
  store i32 %277, i32* %ans_0, align 4
  br label %if_n40
if_n40:
  %278 = load i32, i32* %x_2, align 4
  %279 = sdiv i32 %278, 2
  store i32 %279, i32* %x_2, align 4
  %280 = load i32, i32* %y_3, align 4
  %281 = sdiv i32 %280, 2
  store i32 %281, i32* %y_3, align 4
  %282 = load i32, i32* %i_1, align 4
  %283 = add i32 %282, 1
  store i32 %283, i32* %i_1, align 4
  br label %w_c39
w_n39:
  %284 = load i32, i32* %ans_0, align 4
  %285 = icmp ne i32 %284, 0
  br i1 %285, label %if_t42, label %if_n42
if_t42:
  %al_20 = alloca i32, align 4
  %286 = load i32, i32* %mres_19, align 4
  store i32 %286, i32* %al_20, align 4
  %c_21 = alloca i32, align 4
  %287 = load i32, i32* %ml_17, align 4
  store i32 %287, i32* %c_21, align 4
  %sum_22 = alloca i32, align 4
  br label %w_c43
w_c43:
  %288 = load i32, i32* %c_21, align 4
  %289 = icmp ne i32 %288, 0
  br i1 %289, label %w_b43, label %w_n43
w_b43:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %290 = load i32, i32* %al_20, align 4
  store i32 %290, i32* %x_2, align 4
  %291 = load i32, i32* %c_21, align 4
  store i32 %291, i32* %y_3, align 4
  br label %w_c44
w_c44:
  %292 = load i32, i32* %i_1, align 4
  %293 = icmp slt i32 %292, 16
  br i1 %293, label %w_b44, label %w_n44
w_b44:
  %294 = load i32, i32* %x_2, align 4
  %295 = srem i32 %294, 2
  %296 = icmp ne i32 %295, 0
  br i1 %296, label %if_t45, label %if_f45
if_t45:
  %297 = load i32, i32* %y_3, align 4
  %298 = srem i32 %297, 2
  %299 = icmp eq i32 %298, 0
  br i1 %299, label %if_t46, label %if_n46
if_t46:
  %300 = load i32, i32* %ans_0, align 4
  %301 = load i32, i32* %i_1, align 4
  %302 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %301
  %303 = load i32, i32* %302, align 4
  %304 = mul i32 1, %303
  %305 = add i32 %300, %304
  store i32 %305, i32* %ans_0, align 4
  br label %if_n46
if_n46:
  br label %if_n45
if_f45:
  %306 = load i32, i32* %y_3, align 4
  %307 = srem i32 %306, 2
  %308 = icmp ne i32 %307, 0
  br i1 %308, label %if_t47, label %if_n47
if_t47:
  %309 = load i32, i32* %ans_0, align 4
  %310 = load i32, i32* %i_1, align 4
  %311 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %310
  %312 = load i32, i32* %311, align 4
  %313 = mul i32 1, %312
  %314 = add i32 %309, %313
  store i32 %314, i32* %ans_0, align 4
  br label %if_n47
if_n47:
  br label %if_n45
if_n45:
  %315 = load i32, i32* %x_2, align 4
  %316 = sdiv i32 %315, 2
  store i32 %316, i32* %x_2, align 4
  %317 = load i32, i32* %y_3, align 4
  %318 = sdiv i32 %317, 2
  store i32 %318, i32* %y_3, align 4
  %319 = load i32, i32* %i_1, align 4
  %320 = add i32 %319, 1
  store i32 %320, i32* %i_1, align 4
  br label %w_c44
w_n44:
  %321 = load i32, i32* %ans_0, align 4
  store i32 %321, i32* %sum_22, align 4
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %322 = load i32, i32* %al_20, align 4
  store i32 %322, i32* %x_2, align 4
  %323 = load i32, i32* %c_21, align 4
  store i32 %323, i32* %y_3, align 4
  br label %w_c48
w_c48:
  %324 = load i32, i32* %i_1, align 4
  %325 = icmp slt i32 %324, 16
  br i1 %325, label %w_b48, label %w_n48
w_b48:
  %326 = load i32, i32* %x_2, align 4
  %327 = srem i32 %326, 2
  %328 = icmp ne i32 %327, 0
  br i1 %328, label %and_next_50, label %if_n49
and_next_50:
  %329 = load i32, i32* %y_3, align 4
  %330 = srem i32 %329, 2
  %331 = icmp ne i32 %330, 0
  br i1 %331, label %if_t49, label %if_n49
if_t49:
  %332 = load i32, i32* %ans_0, align 4
  %333 = load i32, i32* %i_1, align 4
  %334 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %333
  %335 = load i32, i32* %334, align 4
  %336 = mul i32 1, %335
  %337 = add i32 %332, %336
  store i32 %337, i32* %ans_0, align 4
  br label %if_n49
if_n49:
  %338 = load i32, i32* %x_2, align 4
  %339 = sdiv i32 %338, 2
  store i32 %339, i32* %x_2, align 4
  %340 = load i32, i32* %y_3, align 4
  %341 = sdiv i32 %340, 2
  store i32 %341, i32* %y_3, align 4
  %342 = load i32, i32* %i_1, align 4
  %343 = add i32 %342, 1
  store i32 %343, i32* %i_1, align 4
  br label %w_c48
w_n48:
  %344 = load i32, i32* %ans_0, align 4
  store i32 %344, i32* %c_21, align 4
  %345 = icmp sgt i32 1, 15
  br i1 %345, label %if_t51, label %if_f51
if_t51:
  store i32 0, i32* %ans_0, align 4
  br label %if_n51
if_f51:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %346 = load i32, i32* %c_21, align 4
  %347 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %348 = load i32, i32* %347, align 4
  %349 = mul i32 %346, %348
  store i32 %349, i32* %x_2, align 4
  store i32 65535, i32* %y_3, align 4
  br label %w_c52
w_c52:
  %350 = load i32, i32* %i_1, align 4
  %351 = icmp slt i32 %350, 16
  br i1 %351, label %w_b52, label %w_n52
w_b52:
  %352 = load i32, i32* %x_2, align 4
  %353 = srem i32 %352, 2
  %354 = icmp ne i32 %353, 0
  br i1 %354, label %and_next_54, label %if_n53
and_next_54:
  %355 = load i32, i32* %y_3, align 4
  %356 = srem i32 %355, 2
  %357 = icmp ne i32 %356, 0
  br i1 %357, label %if_t53, label %if_n53
if_t53:
  %358 = load i32, i32* %ans_0, align 4
  %359 = load i32, i32* %i_1, align 4
  %360 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %359
  %361 = load i32, i32* %360, align 4
  %362 = mul i32 1, %361
  %363 = add i32 %358, %362
  store i32 %363, i32* %ans_0, align 4
  br label %if_n53
if_n53:
  %364 = load i32, i32* %x_2, align 4
  %365 = sdiv i32 %364, 2
  store i32 %365, i32* %x_2, align 4
  %366 = load i32, i32* %y_3, align 4
  %367 = sdiv i32 %366, 2
  store i32 %367, i32* %y_3, align 4
  %368 = load i32, i32* %i_1, align 4
  %369 = add i32 %368, 1
  store i32 %369, i32* %i_1, align 4
  br label %w_c52
w_n52:
  br label %if_n51
if_n51:
  %370 = load i32, i32* %ans_0, align 4
  store i32 %370, i32* %c_21, align 4
  %371 = load i32, i32* %sum_22, align 4
  store i32 %371, i32* %al_20, align 4
  br label %w_c43
w_n43:
  %372 = load i32, i32* %al_20, align 4
  store i32 %372, i32* %ans_0, align 4
  %373 = load i32, i32* %ans_0, align 4
  store i32 %373, i32* %mres_19, align 4
  br label %if_n42
if_n42:
  %al_23 = alloca i32, align 4
  %374 = load i32, i32* %ml_17, align 4
  store i32 %374, i32* %al_23, align 4
  %c_24 = alloca i32, align 4
  %375 = load i32, i32* %ml_17, align 4
  store i32 %375, i32* %c_24, align 4
  %sum_25 = alloca i32, align 4
  br label %w_c55
w_c55:
  %376 = load i32, i32* %c_24, align 4
  %377 = icmp ne i32 %376, 0
  br i1 %377, label %w_b55, label %w_n55
w_b55:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %378 = load i32, i32* %al_23, align 4
  store i32 %378, i32* %x_2, align 4
  %379 = load i32, i32* %c_24, align 4
  store i32 %379, i32* %y_3, align 4
  br label %w_c56
w_c56:
  %380 = load i32, i32* %i_1, align 4
  %381 = icmp slt i32 %380, 16
  br i1 %381, label %w_b56, label %w_n56
w_b56:
  %382 = load i32, i32* %x_2, align 4
  %383 = srem i32 %382, 2
  %384 = icmp ne i32 %383, 0
  br i1 %384, label %if_t57, label %if_f57
if_t57:
  %385 = load i32, i32* %y_3, align 4
  %386 = srem i32 %385, 2
  %387 = icmp eq i32 %386, 0
  br i1 %387, label %if_t58, label %if_n58
if_t58:
  %388 = load i32, i32* %ans_0, align 4
  %389 = load i32, i32* %i_1, align 4
  %390 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %389
  %391 = load i32, i32* %390, align 4
  %392 = mul i32 1, %391
  %393 = add i32 %388, %392
  store i32 %393, i32* %ans_0, align 4
  br label %if_n58
if_n58:
  br label %if_n57
if_f57:
  %394 = load i32, i32* %y_3, align 4
  %395 = srem i32 %394, 2
  %396 = icmp ne i32 %395, 0
  br i1 %396, label %if_t59, label %if_n59
if_t59:
  %397 = load i32, i32* %ans_0, align 4
  %398 = load i32, i32* %i_1, align 4
  %399 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %398
  %400 = load i32, i32* %399, align 4
  %401 = mul i32 1, %400
  %402 = add i32 %397, %401
  store i32 %402, i32* %ans_0, align 4
  br label %if_n59
if_n59:
  br label %if_n57
if_n57:
  %403 = load i32, i32* %x_2, align 4
  %404 = sdiv i32 %403, 2
  store i32 %404, i32* %x_2, align 4
  %405 = load i32, i32* %y_3, align 4
  %406 = sdiv i32 %405, 2
  store i32 %406, i32* %y_3, align 4
  %407 = load i32, i32* %i_1, align 4
  %408 = add i32 %407, 1
  store i32 %408, i32* %i_1, align 4
  br label %w_c56
w_n56:
  %409 = load i32, i32* %ans_0, align 4
  store i32 %409, i32* %sum_25, align 4
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %410 = load i32, i32* %al_23, align 4
  store i32 %410, i32* %x_2, align 4
  %411 = load i32, i32* %c_24, align 4
  store i32 %411, i32* %y_3, align 4
  br label %w_c60
w_c60:
  %412 = load i32, i32* %i_1, align 4
  %413 = icmp slt i32 %412, 16
  br i1 %413, label %w_b60, label %w_n60
w_b60:
  %414 = load i32, i32* %x_2, align 4
  %415 = srem i32 %414, 2
  %416 = icmp ne i32 %415, 0
  br i1 %416, label %and_next_62, label %if_n61
and_next_62:
  %417 = load i32, i32* %y_3, align 4
  %418 = srem i32 %417, 2
  %419 = icmp ne i32 %418, 0
  br i1 %419, label %if_t61, label %if_n61
if_t61:
  %420 = load i32, i32* %ans_0, align 4
  %421 = load i32, i32* %i_1, align 4
  %422 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %421
  %423 = load i32, i32* %422, align 4
  %424 = mul i32 1, %423
  %425 = add i32 %420, %424
  store i32 %425, i32* %ans_0, align 4
  br label %if_n61
if_n61:
  %426 = load i32, i32* %x_2, align 4
  %427 = sdiv i32 %426, 2
  store i32 %427, i32* %x_2, align 4
  %428 = load i32, i32* %y_3, align 4
  %429 = sdiv i32 %428, 2
  store i32 %429, i32* %y_3, align 4
  %430 = load i32, i32* %i_1, align 4
  %431 = add i32 %430, 1
  store i32 %431, i32* %i_1, align 4
  br label %w_c60
w_n60:
  %432 = load i32, i32* %ans_0, align 4
  store i32 %432, i32* %c_24, align 4
  %433 = icmp sgt i32 1, 15
  br i1 %433, label %if_t63, label %if_f63
if_t63:
  store i32 0, i32* %ans_0, align 4
  br label %if_n63
if_f63:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %434 = load i32, i32* %c_24, align 4
  %435 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %436 = load i32, i32* %435, align 4
  %437 = mul i32 %434, %436
  store i32 %437, i32* %x_2, align 4
  store i32 65535, i32* %y_3, align 4
  br label %w_c64
w_c64:
  %438 = load i32, i32* %i_1, align 4
  %439 = icmp slt i32 %438, 16
  br i1 %439, label %w_b64, label %w_n64
w_b64:
  %440 = load i32, i32* %x_2, align 4
  %441 = srem i32 %440, 2
  %442 = icmp ne i32 %441, 0
  br i1 %442, label %and_next_66, label %if_n65
and_next_66:
  %443 = load i32, i32* %y_3, align 4
  %444 = srem i32 %443, 2
  %445 = icmp ne i32 %444, 0
  br i1 %445, label %if_t65, label %if_n65
if_t65:
  %446 = load i32, i32* %ans_0, align 4
  %447 = load i32, i32* %i_1, align 4
  %448 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %447
  %449 = load i32, i32* %448, align 4
  %450 = mul i32 1, %449
  %451 = add i32 %446, %450
  store i32 %451, i32* %ans_0, align 4
  br label %if_n65
if_n65:
  %452 = load i32, i32* %x_2, align 4
  %453 = sdiv i32 %452, 2
  store i32 %453, i32* %x_2, align 4
  %454 = load i32, i32* %y_3, align 4
  %455 = sdiv i32 %454, 2
  store i32 %455, i32* %y_3, align 4
  %456 = load i32, i32* %i_1, align 4
  %457 = add i32 %456, 1
  store i32 %457, i32* %i_1, align 4
  br label %w_c64
w_n64:
  br label %if_n63
if_n63:
  %458 = load i32, i32* %ans_0, align 4
  store i32 %458, i32* %c_24, align 4
  %459 = load i32, i32* %sum_25, align 4
  store i32 %459, i32* %al_23, align 4
  br label %w_c55
w_n55:
  %460 = load i32, i32* %al_23, align 4
  store i32 %460, i32* %ans_0, align 4
  %461 = load i32, i32* %ans_0, align 4
  store i32 %461, i32* %ml_17, align 4
  %462 = load i32, i32* %mr_18, align 4
  store i32 %462, i32* %x_2, align 4
  store i32 1, i32* %y_3, align 4
  %463 = load i32, i32* %y_3, align 4
  %464 = icmp sge i32 %463, 15
  br i1 %464, label %if_t67, label %if_f67
if_t67:
  %465 = load i32, i32* %x_2, align 4
  %466 = icmp slt i32 %465, 0
  br i1 %466, label %if_t68, label %if_f68
if_t68:
  store i32 65535, i32* %ans_0, align 4
  br label %if_n68
if_f68:
  store i32 0, i32* %ans_0, align 4
  br label %if_n68
if_n68:
  br label %if_n67
if_f67:
  %467 = load i32, i32* %y_3, align 4
  %468 = icmp sgt i32 %467, 0
  br i1 %468, label %if_t69, label %if_f69
if_t69:
  %469 = load i32, i32* %x_2, align 4
  %470 = icmp sgt i32 %469, 32767
  br i1 %470, label %if_t70, label %if_f70
if_t70:
  %471 = load i32, i32* %x_2, align 4
  %472 = load i32, i32* %y_3, align 4
  %473 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %472
  %474 = load i32, i32* %473, align 4
  %475 = sdiv i32 %471, %474
  store i32 %475, i32* %x_2, align 4
  %476 = load i32, i32* %x_2, align 4
  %477 = add i32 %476, 65536
  %478 = load i32, i32* %y_3, align 4
  %479 = sub i32 15, %478
  %480 = add i32 %479, 1
  %481 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %480
  %482 = load i32, i32* %481, align 4
  %483 = sub i32 %477, %482
  store i32 %483, i32* %ans_0, align 4
  br label %if_n70
if_f70:
  %484 = load i32, i32* %x_2, align 4
  %485 = load i32, i32* %y_3, align 4
  %486 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %485
  %487 = load i32, i32* %486, align 4
  %488 = sdiv i32 %484, %487
  store i32 %488, i32* %ans_0, align 4
  br label %if_n70
if_n70:
  br label %if_n69
if_f69:
  %489 = load i32, i32* %x_2, align 4
  store i32 %489, i32* %ans_0, align 4
  br label %if_n69
if_n69:
  br label %if_n67
if_n67:
  %490 = load i32, i32* %ans_0, align 4
  store i32 %490, i32* %mr_18, align 4
  br label %w_c38
w_n38:
  %491 = load i32, i32* %mres_19, align 4
  store i32 %491, i32* %ans_0, align 4
  %492 = load i32, i32* %ans_0, align 4
  store i32 %492, i32* %pl_5, align 4
  %493 = load i32, i32* %pr_6, align 4
  store i32 %493, i32* %x_2, align 4
  store i32 1, i32* %y_3, align 4
  %494 = load i32, i32* %y_3, align 4
  %495 = icmp sge i32 %494, 15
  br i1 %495, label %if_t71, label %if_f71
if_t71:
  %496 = load i32, i32* %x_2, align 4
  %497 = icmp slt i32 %496, 0
  br i1 %497, label %if_t72, label %if_f72
if_t72:
  store i32 65535, i32* %ans_0, align 4
  br label %if_n72
if_f72:
  store i32 0, i32* %ans_0, align 4
  br label %if_n72
if_n72:
  br label %if_n71
if_f71:
  %498 = load i32, i32* %y_3, align 4
  %499 = icmp sgt i32 %498, 0
  br i1 %499, label %if_t73, label %if_f73
if_t73:
  %500 = load i32, i32* %x_2, align 4
  %501 = icmp sgt i32 %500, 32767
  br i1 %501, label %if_t74, label %if_f74
if_t74:
  %502 = load i32, i32* %x_2, align 4
  %503 = load i32, i32* %y_3, align 4
  %504 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %503
  %505 = load i32, i32* %504, align 4
  %506 = sdiv i32 %502, %505
  store i32 %506, i32* %x_2, align 4
  %507 = load i32, i32* %x_2, align 4
  %508 = add i32 %507, 65536
  %509 = load i32, i32* %y_3, align 4
  %510 = sub i32 15, %509
  %511 = add i32 %510, 1
  %512 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %511
  %513 = load i32, i32* %512, align 4
  %514 = sub i32 %508, %513
  store i32 %514, i32* %ans_0, align 4
  br label %if_n74
if_f74:
  %515 = load i32, i32* %x_2, align 4
  %516 = load i32, i32* %y_3, align 4
  %517 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %516
  %518 = load i32, i32* %517, align 4
  %519 = sdiv i32 %515, %518
  store i32 %519, i32* %ans_0, align 4
  br label %if_n74
if_n74:
  br label %if_n73
if_f73:
  %520 = load i32, i32* %x_2, align 4
  store i32 %520, i32* %ans_0, align 4
  br label %if_n73
if_n73:
  br label %if_n71
if_n71:
  %521 = load i32, i32* %ans_0, align 4
  store i32 %521, i32* %pr_6, align 4
  br label %w_c0
w_n0:
  %522 = load i32, i32* %pres_7, align 4
  store i32 %522, i32* %ans_0, align 4
  %523 = load i32, i32* %ans_0, align 4
  call void @putint(i32 %523)
  call void @putch(i32 10)
  %pl_26 = alloca i32, align 4
  store i32 2, i32* %pl_26, align 4
  %pr_27 = alloca i32, align 4
  store i32 1, i32* %pr_27, align 4
  %pres_28 = alloca i32, align 4
  store i32 1, i32* %pres_28, align 4
  br label %w_c75
w_c75:
  %524 = load i32, i32* %pr_27, align 4
  %525 = icmp sgt i32 %524, 0
  br i1 %525, label %w_b75, label %w_n75
w_b75:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %526 = load i32, i32* %pr_27, align 4
  store i32 %526, i32* %x_2, align 4
  store i32 1, i32* %y_3, align 4
  br label %w_c76
w_c76:
  %527 = load i32, i32* %i_1, align 4
  %528 = icmp slt i32 %527, 16
  br i1 %528, label %w_b76, label %w_n76
w_b76:
  %529 = load i32, i32* %x_2, align 4
  %530 = srem i32 %529, 2
  %531 = icmp ne i32 %530, 0
  br i1 %531, label %and_next_78, label %if_n77
and_next_78:
  %532 = load i32, i32* %y_3, align 4
  %533 = srem i32 %532, 2
  %534 = icmp ne i32 %533, 0
  br i1 %534, label %if_t77, label %if_n77
if_t77:
  %535 = load i32, i32* %ans_0, align 4
  %536 = load i32, i32* %i_1, align 4
  %537 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %536
  %538 = load i32, i32* %537, align 4
  %539 = mul i32 1, %538
  %540 = add i32 %535, %539
  store i32 %540, i32* %ans_0, align 4
  br label %if_n77
if_n77:
  %541 = load i32, i32* %x_2, align 4
  %542 = sdiv i32 %541, 2
  store i32 %542, i32* %x_2, align 4
  %543 = load i32, i32* %y_3, align 4
  %544 = sdiv i32 %543, 2
  store i32 %544, i32* %y_3, align 4
  %545 = load i32, i32* %i_1, align 4
  %546 = add i32 %545, 1
  store i32 %546, i32* %i_1, align 4
  br label %w_c76
w_n76:
  %547 = load i32, i32* %ans_0, align 4
  %548 = icmp ne i32 %547, 0
  br i1 %548, label %if_t79, label %if_n79
if_t79:
  %ml_29 = alloca i32, align 4
  %549 = load i32, i32* %pres_28, align 4
  store i32 %549, i32* %ml_29, align 4
  %mr_30 = alloca i32, align 4
  %550 = load i32, i32* %pl_26, align 4
  store i32 %550, i32* %mr_30, align 4
  %mres_31 = alloca i32, align 4
  store i32 0, i32* %mres_31, align 4
  br label %w_c80
w_c80:
  %551 = load i32, i32* %mr_30, align 4
  %552 = icmp ne i32 %551, 0
  br i1 %552, label %w_b80, label %w_n80
w_b80:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %553 = load i32, i32* %mr_30, align 4
  store i32 %553, i32* %x_2, align 4
  store i32 1, i32* %y_3, align 4
  br label %w_c81
w_c81:
  %554 = load i32, i32* %i_1, align 4
  %555 = icmp slt i32 %554, 16
  br i1 %555, label %w_b81, label %w_n81
w_b81:
  %556 = load i32, i32* %x_2, align 4
  %557 = srem i32 %556, 2
  %558 = icmp ne i32 %557, 0
  br i1 %558, label %and_next_83, label %if_n82
and_next_83:
  %559 = load i32, i32* %y_3, align 4
  %560 = srem i32 %559, 2
  %561 = icmp ne i32 %560, 0
  br i1 %561, label %if_t82, label %if_n82
if_t82:
  %562 = load i32, i32* %ans_0, align 4
  %563 = load i32, i32* %i_1, align 4
  %564 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %563
  %565 = load i32, i32* %564, align 4
  %566 = mul i32 1, %565
  %567 = add i32 %562, %566
  store i32 %567, i32* %ans_0, align 4
  br label %if_n82
if_n82:
  %568 = load i32, i32* %x_2, align 4
  %569 = sdiv i32 %568, 2
  store i32 %569, i32* %x_2, align 4
  %570 = load i32, i32* %y_3, align 4
  %571 = sdiv i32 %570, 2
  store i32 %571, i32* %y_3, align 4
  %572 = load i32, i32* %i_1, align 4
  %573 = add i32 %572, 1
  store i32 %573, i32* %i_1, align 4
  br label %w_c81
w_n81:
  %574 = load i32, i32* %ans_0, align 4
  %575 = icmp ne i32 %574, 0
  br i1 %575, label %if_t84, label %if_n84
if_t84:
  %al_32 = alloca i32, align 4
  %576 = load i32, i32* %mres_31, align 4
  store i32 %576, i32* %al_32, align 4
  %c_33 = alloca i32, align 4
  %577 = load i32, i32* %ml_29, align 4
  store i32 %577, i32* %c_33, align 4
  %sum_34 = alloca i32, align 4
  br label %w_c85
w_c85:
  %578 = load i32, i32* %c_33, align 4
  %579 = icmp ne i32 %578, 0
  br i1 %579, label %w_b85, label %w_n85
w_b85:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %580 = load i32, i32* %al_32, align 4
  store i32 %580, i32* %x_2, align 4
  %581 = load i32, i32* %c_33, align 4
  store i32 %581, i32* %y_3, align 4
  br label %w_c86
w_c86:
  %582 = load i32, i32* %i_1, align 4
  %583 = icmp slt i32 %582, 16
  br i1 %583, label %w_b86, label %w_n86
w_b86:
  %584 = load i32, i32* %x_2, align 4
  %585 = srem i32 %584, 2
  %586 = icmp ne i32 %585, 0
  br i1 %586, label %if_t87, label %if_f87
if_t87:
  %587 = load i32, i32* %y_3, align 4
  %588 = srem i32 %587, 2
  %589 = icmp eq i32 %588, 0
  br i1 %589, label %if_t88, label %if_n88
if_t88:
  %590 = load i32, i32* %ans_0, align 4
  %591 = load i32, i32* %i_1, align 4
  %592 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %591
  %593 = load i32, i32* %592, align 4
  %594 = mul i32 1, %593
  %595 = add i32 %590, %594
  store i32 %595, i32* %ans_0, align 4
  br label %if_n88
if_n88:
  br label %if_n87
if_f87:
  %596 = load i32, i32* %y_3, align 4
  %597 = srem i32 %596, 2
  %598 = icmp ne i32 %597, 0
  br i1 %598, label %if_t89, label %if_n89
if_t89:
  %599 = load i32, i32* %ans_0, align 4
  %600 = load i32, i32* %i_1, align 4
  %601 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %600
  %602 = load i32, i32* %601, align 4
  %603 = mul i32 1, %602
  %604 = add i32 %599, %603
  store i32 %604, i32* %ans_0, align 4
  br label %if_n89
if_n89:
  br label %if_n87
if_n87:
  %605 = load i32, i32* %x_2, align 4
  %606 = sdiv i32 %605, 2
  store i32 %606, i32* %x_2, align 4
  %607 = load i32, i32* %y_3, align 4
  %608 = sdiv i32 %607, 2
  store i32 %608, i32* %y_3, align 4
  %609 = load i32, i32* %i_1, align 4
  %610 = add i32 %609, 1
  store i32 %610, i32* %i_1, align 4
  br label %w_c86
w_n86:
  %611 = load i32, i32* %ans_0, align 4
  store i32 %611, i32* %sum_34, align 4
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %612 = load i32, i32* %al_32, align 4
  store i32 %612, i32* %x_2, align 4
  %613 = load i32, i32* %c_33, align 4
  store i32 %613, i32* %y_3, align 4
  br label %w_c90
w_c90:
  %614 = load i32, i32* %i_1, align 4
  %615 = icmp slt i32 %614, 16
  br i1 %615, label %w_b90, label %w_n90
w_b90:
  %616 = load i32, i32* %x_2, align 4
  %617 = srem i32 %616, 2
  %618 = icmp ne i32 %617, 0
  br i1 %618, label %and_next_92, label %if_n91
and_next_92:
  %619 = load i32, i32* %y_3, align 4
  %620 = srem i32 %619, 2
  %621 = icmp ne i32 %620, 0
  br i1 %621, label %if_t91, label %if_n91
if_t91:
  %622 = load i32, i32* %ans_0, align 4
  %623 = load i32, i32* %i_1, align 4
  %624 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %623
  %625 = load i32, i32* %624, align 4
  %626 = mul i32 1, %625
  %627 = add i32 %622, %626
  store i32 %627, i32* %ans_0, align 4
  br label %if_n91
if_n91:
  %628 = load i32, i32* %x_2, align 4
  %629 = sdiv i32 %628, 2
  store i32 %629, i32* %x_2, align 4
  %630 = load i32, i32* %y_3, align 4
  %631 = sdiv i32 %630, 2
  store i32 %631, i32* %y_3, align 4
  %632 = load i32, i32* %i_1, align 4
  %633 = add i32 %632, 1
  store i32 %633, i32* %i_1, align 4
  br label %w_c90
w_n90:
  %634 = load i32, i32* %ans_0, align 4
  store i32 %634, i32* %c_33, align 4
  %635 = icmp sgt i32 1, 15
  br i1 %635, label %if_t93, label %if_f93
if_t93:
  store i32 0, i32* %ans_0, align 4
  br label %if_n93
if_f93:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %636 = load i32, i32* %c_33, align 4
  %637 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %638 = load i32, i32* %637, align 4
  %639 = mul i32 %636, %638
  store i32 %639, i32* %x_2, align 4
  store i32 65535, i32* %y_3, align 4
  br label %w_c94
w_c94:
  %640 = load i32, i32* %i_1, align 4
  %641 = icmp slt i32 %640, 16
  br i1 %641, label %w_b94, label %w_n94
w_b94:
  %642 = load i32, i32* %x_2, align 4
  %643 = srem i32 %642, 2
  %644 = icmp ne i32 %643, 0
  br i1 %644, label %and_next_96, label %if_n95
and_next_96:
  %645 = load i32, i32* %y_3, align 4
  %646 = srem i32 %645, 2
  %647 = icmp ne i32 %646, 0
  br i1 %647, label %if_t95, label %if_n95
if_t95:
  %648 = load i32, i32* %ans_0, align 4
  %649 = load i32, i32* %i_1, align 4
  %650 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %649
  %651 = load i32, i32* %650, align 4
  %652 = mul i32 1, %651
  %653 = add i32 %648, %652
  store i32 %653, i32* %ans_0, align 4
  br label %if_n95
if_n95:
  %654 = load i32, i32* %x_2, align 4
  %655 = sdiv i32 %654, 2
  store i32 %655, i32* %x_2, align 4
  %656 = load i32, i32* %y_3, align 4
  %657 = sdiv i32 %656, 2
  store i32 %657, i32* %y_3, align 4
  %658 = load i32, i32* %i_1, align 4
  %659 = add i32 %658, 1
  store i32 %659, i32* %i_1, align 4
  br label %w_c94
w_n94:
  br label %if_n93
if_n93:
  %660 = load i32, i32* %ans_0, align 4
  store i32 %660, i32* %c_33, align 4
  %661 = load i32, i32* %sum_34, align 4
  store i32 %661, i32* %al_32, align 4
  br label %w_c85
w_n85:
  %662 = load i32, i32* %al_32, align 4
  store i32 %662, i32* %ans_0, align 4
  %663 = load i32, i32* %ans_0, align 4
  store i32 %663, i32* %mres_31, align 4
  br label %if_n84
if_n84:
  %al_35 = alloca i32, align 4
  %664 = load i32, i32* %ml_29, align 4
  store i32 %664, i32* %al_35, align 4
  %c_36 = alloca i32, align 4
  %665 = load i32, i32* %ml_29, align 4
  store i32 %665, i32* %c_36, align 4
  %sum_37 = alloca i32, align 4
  br label %w_c97
w_c97:
  %666 = load i32, i32* %c_36, align 4
  %667 = icmp ne i32 %666, 0
  br i1 %667, label %w_b97, label %w_n97
w_b97:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %668 = load i32, i32* %al_35, align 4
  store i32 %668, i32* %x_2, align 4
  %669 = load i32, i32* %c_36, align 4
  store i32 %669, i32* %y_3, align 4
  br label %w_c98
w_c98:
  %670 = load i32, i32* %i_1, align 4
  %671 = icmp slt i32 %670, 16
  br i1 %671, label %w_b98, label %w_n98
w_b98:
  %672 = load i32, i32* %x_2, align 4
  %673 = srem i32 %672, 2
  %674 = icmp ne i32 %673, 0
  br i1 %674, label %if_t99, label %if_f99
if_t99:
  %675 = load i32, i32* %y_3, align 4
  %676 = srem i32 %675, 2
  %677 = icmp eq i32 %676, 0
  br i1 %677, label %if_t100, label %if_n100
if_t100:
  %678 = load i32, i32* %ans_0, align 4
  %679 = load i32, i32* %i_1, align 4
  %680 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %679
  %681 = load i32, i32* %680, align 4
  %682 = mul i32 1, %681
  %683 = add i32 %678, %682
  store i32 %683, i32* %ans_0, align 4
  br label %if_n100
if_n100:
  br label %if_n99
if_f99:
  %684 = load i32, i32* %y_3, align 4
  %685 = srem i32 %684, 2
  %686 = icmp ne i32 %685, 0
  br i1 %686, label %if_t101, label %if_n101
if_t101:
  %687 = load i32, i32* %ans_0, align 4
  %688 = load i32, i32* %i_1, align 4
  %689 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %688
  %690 = load i32, i32* %689, align 4
  %691 = mul i32 1, %690
  %692 = add i32 %687, %691
  store i32 %692, i32* %ans_0, align 4
  br label %if_n101
if_n101:
  br label %if_n99
if_n99:
  %693 = load i32, i32* %x_2, align 4
  %694 = sdiv i32 %693, 2
  store i32 %694, i32* %x_2, align 4
  %695 = load i32, i32* %y_3, align 4
  %696 = sdiv i32 %695, 2
  store i32 %696, i32* %y_3, align 4
  %697 = load i32, i32* %i_1, align 4
  %698 = add i32 %697, 1
  store i32 %698, i32* %i_1, align 4
  br label %w_c98
w_n98:
  %699 = load i32, i32* %ans_0, align 4
  store i32 %699, i32* %sum_37, align 4
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %700 = load i32, i32* %al_35, align 4
  store i32 %700, i32* %x_2, align 4
  %701 = load i32, i32* %c_36, align 4
  store i32 %701, i32* %y_3, align 4
  br label %w_c102
w_c102:
  %702 = load i32, i32* %i_1, align 4
  %703 = icmp slt i32 %702, 16
  br i1 %703, label %w_b102, label %w_n102
w_b102:
  %704 = load i32, i32* %x_2, align 4
  %705 = srem i32 %704, 2
  %706 = icmp ne i32 %705, 0
  br i1 %706, label %and_next_104, label %if_n103
and_next_104:
  %707 = load i32, i32* %y_3, align 4
  %708 = srem i32 %707, 2
  %709 = icmp ne i32 %708, 0
  br i1 %709, label %if_t103, label %if_n103
if_t103:
  %710 = load i32, i32* %ans_0, align 4
  %711 = load i32, i32* %i_1, align 4
  %712 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %711
  %713 = load i32, i32* %712, align 4
  %714 = mul i32 1, %713
  %715 = add i32 %710, %714
  store i32 %715, i32* %ans_0, align 4
  br label %if_n103
if_n103:
  %716 = load i32, i32* %x_2, align 4
  %717 = sdiv i32 %716, 2
  store i32 %717, i32* %x_2, align 4
  %718 = load i32, i32* %y_3, align 4
  %719 = sdiv i32 %718, 2
  store i32 %719, i32* %y_3, align 4
  %720 = load i32, i32* %i_1, align 4
  %721 = add i32 %720, 1
  store i32 %721, i32* %i_1, align 4
  br label %w_c102
w_n102:
  %722 = load i32, i32* %ans_0, align 4
  store i32 %722, i32* %c_36, align 4
  %723 = icmp sgt i32 1, 15
  br i1 %723, label %if_t105, label %if_f105
if_t105:
  store i32 0, i32* %ans_0, align 4
  br label %if_n105
if_f105:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %724 = load i32, i32* %c_36, align 4
  %725 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %726 = load i32, i32* %725, align 4
  %727 = mul i32 %724, %726
  store i32 %727, i32* %x_2, align 4
  store i32 65535, i32* %y_3, align 4
  br label %w_c106
w_c106:
  %728 = load i32, i32* %i_1, align 4
  %729 = icmp slt i32 %728, 16
  br i1 %729, label %w_b106, label %w_n106
w_b106:
  %730 = load i32, i32* %x_2, align 4
  %731 = srem i32 %730, 2
  %732 = icmp ne i32 %731, 0
  br i1 %732, label %and_next_108, label %if_n107
and_next_108:
  %733 = load i32, i32* %y_3, align 4
  %734 = srem i32 %733, 2
  %735 = icmp ne i32 %734, 0
  br i1 %735, label %if_t107, label %if_n107
if_t107:
  %736 = load i32, i32* %ans_0, align 4
  %737 = load i32, i32* %i_1, align 4
  %738 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %737
  %739 = load i32, i32* %738, align 4
  %740 = mul i32 1, %739
  %741 = add i32 %736, %740
  store i32 %741, i32* %ans_0, align 4
  br label %if_n107
if_n107:
  %742 = load i32, i32* %x_2, align 4
  %743 = sdiv i32 %742, 2
  store i32 %743, i32* %x_2, align 4
  %744 = load i32, i32* %y_3, align 4
  %745 = sdiv i32 %744, 2
  store i32 %745, i32* %y_3, align 4
  %746 = load i32, i32* %i_1, align 4
  %747 = add i32 %746, 1
  store i32 %747, i32* %i_1, align 4
  br label %w_c106
w_n106:
  br label %if_n105
if_n105:
  %748 = load i32, i32* %ans_0, align 4
  store i32 %748, i32* %c_36, align 4
  %749 = load i32, i32* %sum_37, align 4
  store i32 %749, i32* %al_35, align 4
  br label %w_c97
w_n97:
  %750 = load i32, i32* %al_35, align 4
  store i32 %750, i32* %ans_0, align 4
  %751 = load i32, i32* %ans_0, align 4
  store i32 %751, i32* %ml_29, align 4
  %752 = load i32, i32* %mr_30, align 4
  store i32 %752, i32* %x_2, align 4
  store i32 1, i32* %y_3, align 4
  %753 = load i32, i32* %y_3, align 4
  %754 = icmp sge i32 %753, 15
  br i1 %754, label %if_t109, label %if_f109
if_t109:
  %755 = load i32, i32* %x_2, align 4
  %756 = icmp slt i32 %755, 0
  br i1 %756, label %if_t110, label %if_f110
if_t110:
  store i32 65535, i32* %ans_0, align 4
  br label %if_n110
if_f110:
  store i32 0, i32* %ans_0, align 4
  br label %if_n110
if_n110:
  br label %if_n109
if_f109:
  %757 = load i32, i32* %y_3, align 4
  %758 = icmp sgt i32 %757, 0
  br i1 %758, label %if_t111, label %if_f111
if_t111:
  %759 = load i32, i32* %x_2, align 4
  %760 = icmp sgt i32 %759, 32767
  br i1 %760, label %if_t112, label %if_f112
if_t112:
  %761 = load i32, i32* %x_2, align 4
  %762 = load i32, i32* %y_3, align 4
  %763 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %762
  %764 = load i32, i32* %763, align 4
  %765 = sdiv i32 %761, %764
  store i32 %765, i32* %x_2, align 4
  %766 = load i32, i32* %x_2, align 4
  %767 = add i32 %766, 65536
  %768 = load i32, i32* %y_3, align 4
  %769 = sub i32 15, %768
  %770 = add i32 %769, 1
  %771 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %770
  %772 = load i32, i32* %771, align 4
  %773 = sub i32 %767, %772
  store i32 %773, i32* %ans_0, align 4
  br label %if_n112
if_f112:
  %774 = load i32, i32* %x_2, align 4
  %775 = load i32, i32* %y_3, align 4
  %776 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %775
  %777 = load i32, i32* %776, align 4
  %778 = sdiv i32 %774, %777
  store i32 %778, i32* %ans_0, align 4
  br label %if_n112
if_n112:
  br label %if_n111
if_f111:
  %779 = load i32, i32* %x_2, align 4
  store i32 %779, i32* %ans_0, align 4
  br label %if_n111
if_n111:
  br label %if_n109
if_n109:
  %780 = load i32, i32* %ans_0, align 4
  store i32 %780, i32* %mr_30, align 4
  br label %w_c80
w_n80:
  %781 = load i32, i32* %mres_31, align 4
  store i32 %781, i32* %ans_0, align 4
  %782 = load i32, i32* %ans_0, align 4
  store i32 %782, i32* %pres_28, align 4
  br label %if_n79
if_n79:
  %ml_38 = alloca i32, align 4
  %783 = load i32, i32* %pl_26, align 4
  store i32 %783, i32* %ml_38, align 4
  %mr_39 = alloca i32, align 4
  %784 = load i32, i32* %pl_26, align 4
  store i32 %784, i32* %mr_39, align 4
  %mres_40 = alloca i32, align 4
  store i32 0, i32* %mres_40, align 4
  br label %w_c113
w_c113:
  %785 = load i32, i32* %mr_39, align 4
  %786 = icmp ne i32 %785, 0
  br i1 %786, label %w_b113, label %w_n113
w_b113:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %787 = load i32, i32* %mr_39, align 4
  store i32 %787, i32* %x_2, align 4
  store i32 1, i32* %y_3, align 4
  br label %w_c114
w_c114:
  %788 = load i32, i32* %i_1, align 4
  %789 = icmp slt i32 %788, 16
  br i1 %789, label %w_b114, label %w_n114
w_b114:
  %790 = load i32, i32* %x_2, align 4
  %791 = srem i32 %790, 2
  %792 = icmp ne i32 %791, 0
  br i1 %792, label %and_next_116, label %if_n115
and_next_116:
  %793 = load i32, i32* %y_3, align 4
  %794 = srem i32 %793, 2
  %795 = icmp ne i32 %794, 0
  br i1 %795, label %if_t115, label %if_n115
if_t115:
  %796 = load i32, i32* %ans_0, align 4
  %797 = load i32, i32* %i_1, align 4
  %798 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %797
  %799 = load i32, i32* %798, align 4
  %800 = mul i32 1, %799
  %801 = add i32 %796, %800
  store i32 %801, i32* %ans_0, align 4
  br label %if_n115
if_n115:
  %802 = load i32, i32* %x_2, align 4
  %803 = sdiv i32 %802, 2
  store i32 %803, i32* %x_2, align 4
  %804 = load i32, i32* %y_3, align 4
  %805 = sdiv i32 %804, 2
  store i32 %805, i32* %y_3, align 4
  %806 = load i32, i32* %i_1, align 4
  %807 = add i32 %806, 1
  store i32 %807, i32* %i_1, align 4
  br label %w_c114
w_n114:
  %808 = load i32, i32* %ans_0, align 4
  %809 = icmp ne i32 %808, 0
  br i1 %809, label %if_t117, label %if_n117
if_t117:
  %al_41 = alloca i32, align 4
  %810 = load i32, i32* %mres_40, align 4
  store i32 %810, i32* %al_41, align 4
  %c_42 = alloca i32, align 4
  %811 = load i32, i32* %ml_38, align 4
  store i32 %811, i32* %c_42, align 4
  %sum_43 = alloca i32, align 4
  br label %w_c118
w_c118:
  %812 = load i32, i32* %c_42, align 4
  %813 = icmp ne i32 %812, 0
  br i1 %813, label %w_b118, label %w_n118
w_b118:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %814 = load i32, i32* %al_41, align 4
  store i32 %814, i32* %x_2, align 4
  %815 = load i32, i32* %c_42, align 4
  store i32 %815, i32* %y_3, align 4
  br label %w_c119
w_c119:
  %816 = load i32, i32* %i_1, align 4
  %817 = icmp slt i32 %816, 16
  br i1 %817, label %w_b119, label %w_n119
w_b119:
  %818 = load i32, i32* %x_2, align 4
  %819 = srem i32 %818, 2
  %820 = icmp ne i32 %819, 0
  br i1 %820, label %if_t120, label %if_f120
if_t120:
  %821 = load i32, i32* %y_3, align 4
  %822 = srem i32 %821, 2
  %823 = icmp eq i32 %822, 0
  br i1 %823, label %if_t121, label %if_n121
if_t121:
  %824 = load i32, i32* %ans_0, align 4
  %825 = load i32, i32* %i_1, align 4
  %826 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %825
  %827 = load i32, i32* %826, align 4
  %828 = mul i32 1, %827
  %829 = add i32 %824, %828
  store i32 %829, i32* %ans_0, align 4
  br label %if_n121
if_n121:
  br label %if_n120
if_f120:
  %830 = load i32, i32* %y_3, align 4
  %831 = srem i32 %830, 2
  %832 = icmp ne i32 %831, 0
  br i1 %832, label %if_t122, label %if_n122
if_t122:
  %833 = load i32, i32* %ans_0, align 4
  %834 = load i32, i32* %i_1, align 4
  %835 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %834
  %836 = load i32, i32* %835, align 4
  %837 = mul i32 1, %836
  %838 = add i32 %833, %837
  store i32 %838, i32* %ans_0, align 4
  br label %if_n122
if_n122:
  br label %if_n120
if_n120:
  %839 = load i32, i32* %x_2, align 4
  %840 = sdiv i32 %839, 2
  store i32 %840, i32* %x_2, align 4
  %841 = load i32, i32* %y_3, align 4
  %842 = sdiv i32 %841, 2
  store i32 %842, i32* %y_3, align 4
  %843 = load i32, i32* %i_1, align 4
  %844 = add i32 %843, 1
  store i32 %844, i32* %i_1, align 4
  br label %w_c119
w_n119:
  %845 = load i32, i32* %ans_0, align 4
  store i32 %845, i32* %sum_43, align 4
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %846 = load i32, i32* %al_41, align 4
  store i32 %846, i32* %x_2, align 4
  %847 = load i32, i32* %c_42, align 4
  store i32 %847, i32* %y_3, align 4
  br label %w_c123
w_c123:
  %848 = load i32, i32* %i_1, align 4
  %849 = icmp slt i32 %848, 16
  br i1 %849, label %w_b123, label %w_n123
w_b123:
  %850 = load i32, i32* %x_2, align 4
  %851 = srem i32 %850, 2
  %852 = icmp ne i32 %851, 0
  br i1 %852, label %and_next_125, label %if_n124
and_next_125:
  %853 = load i32, i32* %y_3, align 4
  %854 = srem i32 %853, 2
  %855 = icmp ne i32 %854, 0
  br i1 %855, label %if_t124, label %if_n124
if_t124:
  %856 = load i32, i32* %ans_0, align 4
  %857 = load i32, i32* %i_1, align 4
  %858 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %857
  %859 = load i32, i32* %858, align 4
  %860 = mul i32 1, %859
  %861 = add i32 %856, %860
  store i32 %861, i32* %ans_0, align 4
  br label %if_n124
if_n124:
  %862 = load i32, i32* %x_2, align 4
  %863 = sdiv i32 %862, 2
  store i32 %863, i32* %x_2, align 4
  %864 = load i32, i32* %y_3, align 4
  %865 = sdiv i32 %864, 2
  store i32 %865, i32* %y_3, align 4
  %866 = load i32, i32* %i_1, align 4
  %867 = add i32 %866, 1
  store i32 %867, i32* %i_1, align 4
  br label %w_c123
w_n123:
  %868 = load i32, i32* %ans_0, align 4
  store i32 %868, i32* %c_42, align 4
  %869 = icmp sgt i32 1, 15
  br i1 %869, label %if_t126, label %if_f126
if_t126:
  store i32 0, i32* %ans_0, align 4
  br label %if_n126
if_f126:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %870 = load i32, i32* %c_42, align 4
  %871 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %872 = load i32, i32* %871, align 4
  %873 = mul i32 %870, %872
  store i32 %873, i32* %x_2, align 4
  store i32 65535, i32* %y_3, align 4
  br label %w_c127
w_c127:
  %874 = load i32, i32* %i_1, align 4
  %875 = icmp slt i32 %874, 16
  br i1 %875, label %w_b127, label %w_n127
w_b127:
  %876 = load i32, i32* %x_2, align 4
  %877 = srem i32 %876, 2
  %878 = icmp ne i32 %877, 0
  br i1 %878, label %and_next_129, label %if_n128
and_next_129:
  %879 = load i32, i32* %y_3, align 4
  %880 = srem i32 %879, 2
  %881 = icmp ne i32 %880, 0
  br i1 %881, label %if_t128, label %if_n128
if_t128:
  %882 = load i32, i32* %ans_0, align 4
  %883 = load i32, i32* %i_1, align 4
  %884 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %883
  %885 = load i32, i32* %884, align 4
  %886 = mul i32 1, %885
  %887 = add i32 %882, %886
  store i32 %887, i32* %ans_0, align 4
  br label %if_n128
if_n128:
  %888 = load i32, i32* %x_2, align 4
  %889 = sdiv i32 %888, 2
  store i32 %889, i32* %x_2, align 4
  %890 = load i32, i32* %y_3, align 4
  %891 = sdiv i32 %890, 2
  store i32 %891, i32* %y_3, align 4
  %892 = load i32, i32* %i_1, align 4
  %893 = add i32 %892, 1
  store i32 %893, i32* %i_1, align 4
  br label %w_c127
w_n127:
  br label %if_n126
if_n126:
  %894 = load i32, i32* %ans_0, align 4
  store i32 %894, i32* %c_42, align 4
  %895 = load i32, i32* %sum_43, align 4
  store i32 %895, i32* %al_41, align 4
  br label %w_c118
w_n118:
  %896 = load i32, i32* %al_41, align 4
  store i32 %896, i32* %ans_0, align 4
  %897 = load i32, i32* %ans_0, align 4
  store i32 %897, i32* %mres_40, align 4
  br label %if_n117
if_n117:
  %al_44 = alloca i32, align 4
  %898 = load i32, i32* %ml_38, align 4
  store i32 %898, i32* %al_44, align 4
  %c_45 = alloca i32, align 4
  %899 = load i32, i32* %ml_38, align 4
  store i32 %899, i32* %c_45, align 4
  %sum_46 = alloca i32, align 4
  br label %w_c130
w_c130:
  %900 = load i32, i32* %c_45, align 4
  %901 = icmp ne i32 %900, 0
  br i1 %901, label %w_b130, label %w_n130
w_b130:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %902 = load i32, i32* %al_44, align 4
  store i32 %902, i32* %x_2, align 4
  %903 = load i32, i32* %c_45, align 4
  store i32 %903, i32* %y_3, align 4
  br label %w_c131
w_c131:
  %904 = load i32, i32* %i_1, align 4
  %905 = icmp slt i32 %904, 16
  br i1 %905, label %w_b131, label %w_n131
w_b131:
  %906 = load i32, i32* %x_2, align 4
  %907 = srem i32 %906, 2
  %908 = icmp ne i32 %907, 0
  br i1 %908, label %if_t132, label %if_f132
if_t132:
  %909 = load i32, i32* %y_3, align 4
  %910 = srem i32 %909, 2
  %911 = icmp eq i32 %910, 0
  br i1 %911, label %if_t133, label %if_n133
if_t133:
  %912 = load i32, i32* %ans_0, align 4
  %913 = load i32, i32* %i_1, align 4
  %914 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %913
  %915 = load i32, i32* %914, align 4
  %916 = mul i32 1, %915
  %917 = add i32 %912, %916
  store i32 %917, i32* %ans_0, align 4
  br label %if_n133
if_n133:
  br label %if_n132
if_f132:
  %918 = load i32, i32* %y_3, align 4
  %919 = srem i32 %918, 2
  %920 = icmp ne i32 %919, 0
  br i1 %920, label %if_t134, label %if_n134
if_t134:
  %921 = load i32, i32* %ans_0, align 4
  %922 = load i32, i32* %i_1, align 4
  %923 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %922
  %924 = load i32, i32* %923, align 4
  %925 = mul i32 1, %924
  %926 = add i32 %921, %925
  store i32 %926, i32* %ans_0, align 4
  br label %if_n134
if_n134:
  br label %if_n132
if_n132:
  %927 = load i32, i32* %x_2, align 4
  %928 = sdiv i32 %927, 2
  store i32 %928, i32* %x_2, align 4
  %929 = load i32, i32* %y_3, align 4
  %930 = sdiv i32 %929, 2
  store i32 %930, i32* %y_3, align 4
  %931 = load i32, i32* %i_1, align 4
  %932 = add i32 %931, 1
  store i32 %932, i32* %i_1, align 4
  br label %w_c131
w_n131:
  %933 = load i32, i32* %ans_0, align 4
  store i32 %933, i32* %sum_46, align 4
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %934 = load i32, i32* %al_44, align 4
  store i32 %934, i32* %x_2, align 4
  %935 = load i32, i32* %c_45, align 4
  store i32 %935, i32* %y_3, align 4
  br label %w_c135
w_c135:
  %936 = load i32, i32* %i_1, align 4
  %937 = icmp slt i32 %936, 16
  br i1 %937, label %w_b135, label %w_n135
w_b135:
  %938 = load i32, i32* %x_2, align 4
  %939 = srem i32 %938, 2
  %940 = icmp ne i32 %939, 0
  br i1 %940, label %and_next_137, label %if_n136
and_next_137:
  %941 = load i32, i32* %y_3, align 4
  %942 = srem i32 %941, 2
  %943 = icmp ne i32 %942, 0
  br i1 %943, label %if_t136, label %if_n136
if_t136:
  %944 = load i32, i32* %ans_0, align 4
  %945 = load i32, i32* %i_1, align 4
  %946 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %945
  %947 = load i32, i32* %946, align 4
  %948 = mul i32 1, %947
  %949 = add i32 %944, %948
  store i32 %949, i32* %ans_0, align 4
  br label %if_n136
if_n136:
  %950 = load i32, i32* %x_2, align 4
  %951 = sdiv i32 %950, 2
  store i32 %951, i32* %x_2, align 4
  %952 = load i32, i32* %y_3, align 4
  %953 = sdiv i32 %952, 2
  store i32 %953, i32* %y_3, align 4
  %954 = load i32, i32* %i_1, align 4
  %955 = add i32 %954, 1
  store i32 %955, i32* %i_1, align 4
  br label %w_c135
w_n135:
  %956 = load i32, i32* %ans_0, align 4
  store i32 %956, i32* %c_45, align 4
  %957 = icmp sgt i32 1, 15
  br i1 %957, label %if_t138, label %if_f138
if_t138:
  store i32 0, i32* %ans_0, align 4
  br label %if_n138
if_f138:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %958 = load i32, i32* %c_45, align 4
  %959 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %960 = load i32, i32* %959, align 4
  %961 = mul i32 %958, %960
  store i32 %961, i32* %x_2, align 4
  store i32 65535, i32* %y_3, align 4
  br label %w_c139
w_c139:
  %962 = load i32, i32* %i_1, align 4
  %963 = icmp slt i32 %962, 16
  br i1 %963, label %w_b139, label %w_n139
w_b139:
  %964 = load i32, i32* %x_2, align 4
  %965 = srem i32 %964, 2
  %966 = icmp ne i32 %965, 0
  br i1 %966, label %and_next_141, label %if_n140
and_next_141:
  %967 = load i32, i32* %y_3, align 4
  %968 = srem i32 %967, 2
  %969 = icmp ne i32 %968, 0
  br i1 %969, label %if_t140, label %if_n140
if_t140:
  %970 = load i32, i32* %ans_0, align 4
  %971 = load i32, i32* %i_1, align 4
  %972 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %971
  %973 = load i32, i32* %972, align 4
  %974 = mul i32 1, %973
  %975 = add i32 %970, %974
  store i32 %975, i32* %ans_0, align 4
  br label %if_n140
if_n140:
  %976 = load i32, i32* %x_2, align 4
  %977 = sdiv i32 %976, 2
  store i32 %977, i32* %x_2, align 4
  %978 = load i32, i32* %y_3, align 4
  %979 = sdiv i32 %978, 2
  store i32 %979, i32* %y_3, align 4
  %980 = load i32, i32* %i_1, align 4
  %981 = add i32 %980, 1
  store i32 %981, i32* %i_1, align 4
  br label %w_c139
w_n139:
  br label %if_n138
if_n138:
  %982 = load i32, i32* %ans_0, align 4
  store i32 %982, i32* %c_45, align 4
  %983 = load i32, i32* %sum_46, align 4
  store i32 %983, i32* %al_44, align 4
  br label %w_c130
w_n130:
  %984 = load i32, i32* %al_44, align 4
  store i32 %984, i32* %ans_0, align 4
  %985 = load i32, i32* %ans_0, align 4
  store i32 %985, i32* %ml_38, align 4
  %986 = load i32, i32* %mr_39, align 4
  store i32 %986, i32* %x_2, align 4
  store i32 1, i32* %y_3, align 4
  %987 = load i32, i32* %y_3, align 4
  %988 = icmp sge i32 %987, 15
  br i1 %988, label %if_t142, label %if_f142
if_t142:
  %989 = load i32, i32* %x_2, align 4
  %990 = icmp slt i32 %989, 0
  br i1 %990, label %if_t143, label %if_f143
if_t143:
  store i32 65535, i32* %ans_0, align 4
  br label %if_n143
if_f143:
  store i32 0, i32* %ans_0, align 4
  br label %if_n143
if_n143:
  br label %if_n142
if_f142:
  %991 = load i32, i32* %y_3, align 4
  %992 = icmp sgt i32 %991, 0
  br i1 %992, label %if_t144, label %if_f144
if_t144:
  %993 = load i32, i32* %x_2, align 4
  %994 = icmp sgt i32 %993, 32767
  br i1 %994, label %if_t145, label %if_f145
if_t145:
  %995 = load i32, i32* %x_2, align 4
  %996 = load i32, i32* %y_3, align 4
  %997 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %996
  %998 = load i32, i32* %997, align 4
  %999 = sdiv i32 %995, %998
  store i32 %999, i32* %x_2, align 4
  %1000 = load i32, i32* %x_2, align 4
  %1001 = add i32 %1000, 65536
  %1002 = load i32, i32* %y_3, align 4
  %1003 = sub i32 15, %1002
  %1004 = add i32 %1003, 1
  %1005 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1004
  %1006 = load i32, i32* %1005, align 4
  %1007 = sub i32 %1001, %1006
  store i32 %1007, i32* %ans_0, align 4
  br label %if_n145
if_f145:
  %1008 = load i32, i32* %x_2, align 4
  %1009 = load i32, i32* %y_3, align 4
  %1010 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1009
  %1011 = load i32, i32* %1010, align 4
  %1012 = sdiv i32 %1008, %1011
  store i32 %1012, i32* %ans_0, align 4
  br label %if_n145
if_n145:
  br label %if_n144
if_f144:
  %1013 = load i32, i32* %x_2, align 4
  store i32 %1013, i32* %ans_0, align 4
  br label %if_n144
if_n144:
  br label %if_n142
if_n142:
  %1014 = load i32, i32* %ans_0, align 4
  store i32 %1014, i32* %mr_39, align 4
  br label %w_c113
w_n113:
  %1015 = load i32, i32* %mres_40, align 4
  store i32 %1015, i32* %ans_0, align 4
  %1016 = load i32, i32* %ans_0, align 4
  store i32 %1016, i32* %pl_26, align 4
  %1017 = load i32, i32* %pr_27, align 4
  store i32 %1017, i32* %x_2, align 4
  store i32 1, i32* %y_3, align 4
  %1018 = load i32, i32* %y_3, align 4
  %1019 = icmp sge i32 %1018, 15
  br i1 %1019, label %if_t146, label %if_f146
if_t146:
  %1020 = load i32, i32* %x_2, align 4
  %1021 = icmp slt i32 %1020, 0
  br i1 %1021, label %if_t147, label %if_f147
if_t147:
  store i32 65535, i32* %ans_0, align 4
  br label %if_n147
if_f147:
  store i32 0, i32* %ans_0, align 4
  br label %if_n147
if_n147:
  br label %if_n146
if_f146:
  %1022 = load i32, i32* %y_3, align 4
  %1023 = icmp sgt i32 %1022, 0
  br i1 %1023, label %if_t148, label %if_f148
if_t148:
  %1024 = load i32, i32* %x_2, align 4
  %1025 = icmp sgt i32 %1024, 32767
  br i1 %1025, label %if_t149, label %if_f149
if_t149:
  %1026 = load i32, i32* %x_2, align 4
  %1027 = load i32, i32* %y_3, align 4
  %1028 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1027
  %1029 = load i32, i32* %1028, align 4
  %1030 = sdiv i32 %1026, %1029
  store i32 %1030, i32* %x_2, align 4
  %1031 = load i32, i32* %x_2, align 4
  %1032 = add i32 %1031, 65536
  %1033 = load i32, i32* %y_3, align 4
  %1034 = sub i32 15, %1033
  %1035 = add i32 %1034, 1
  %1036 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1035
  %1037 = load i32, i32* %1036, align 4
  %1038 = sub i32 %1032, %1037
  store i32 %1038, i32* %ans_0, align 4
  br label %if_n149
if_f149:
  %1039 = load i32, i32* %x_2, align 4
  %1040 = load i32, i32* %y_3, align 4
  %1041 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1040
  %1042 = load i32, i32* %1041, align 4
  %1043 = sdiv i32 %1039, %1042
  store i32 %1043, i32* %ans_0, align 4
  br label %if_n149
if_n149:
  br label %if_n148
if_f148:
  %1044 = load i32, i32* %x_2, align 4
  store i32 %1044, i32* %ans_0, align 4
  br label %if_n148
if_n148:
  br label %if_n146
if_n146:
  %1045 = load i32, i32* %ans_0, align 4
  store i32 %1045, i32* %pr_27, align 4
  br label %w_c75
w_n75:
  %1046 = load i32, i32* %pres_28, align 4
  store i32 %1046, i32* %ans_0, align 4
  %1047 = load i32, i32* %ans_0, align 4
  call void @putint(i32 %1047)
  call void @putch(i32 10)
  store i32 2, i32* %cur_4, align 4
  br label %w_c150
w_c150:
  %1048 = load i32, i32* %cur_4, align 4
  %1049 = icmp slt i32 %1048, 16
  br i1 %1049, label %w_b150, label %w_n150
w_b150:
  %pl_47 = alloca i32, align 4
  store i32 2, i32* %pl_47, align 4
  %pr_48 = alloca i32, align 4
  %1050 = load i32, i32* %cur_4, align 4
  store i32 %1050, i32* %pr_48, align 4
  %pres_49 = alloca i32, align 4
  store i32 1, i32* %pres_49, align 4
  br label %w_c151
w_c151:
  %1051 = load i32, i32* %pr_48, align 4
  %1052 = icmp sgt i32 %1051, 0
  br i1 %1052, label %w_b151, label %w_n151
w_b151:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %1053 = load i32, i32* %pr_48, align 4
  store i32 %1053, i32* %x_2, align 4
  store i32 1, i32* %y_3, align 4
  br label %w_c152
w_c152:
  %1054 = load i32, i32* %i_1, align 4
  %1055 = icmp slt i32 %1054, 16
  br i1 %1055, label %w_b152, label %w_n152
w_b152:
  %1056 = load i32, i32* %x_2, align 4
  %1057 = srem i32 %1056, 2
  %1058 = icmp ne i32 %1057, 0
  br i1 %1058, label %and_next_154, label %if_n153
and_next_154:
  %1059 = load i32, i32* %y_3, align 4
  %1060 = srem i32 %1059, 2
  %1061 = icmp ne i32 %1060, 0
  br i1 %1061, label %if_t153, label %if_n153
if_t153:
  %1062 = load i32, i32* %ans_0, align 4
  %1063 = load i32, i32* %i_1, align 4
  %1064 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1063
  %1065 = load i32, i32* %1064, align 4
  %1066 = mul i32 1, %1065
  %1067 = add i32 %1062, %1066
  store i32 %1067, i32* %ans_0, align 4
  br label %if_n153
if_n153:
  %1068 = load i32, i32* %x_2, align 4
  %1069 = sdiv i32 %1068, 2
  store i32 %1069, i32* %x_2, align 4
  %1070 = load i32, i32* %y_3, align 4
  %1071 = sdiv i32 %1070, 2
  store i32 %1071, i32* %y_3, align 4
  %1072 = load i32, i32* %i_1, align 4
  %1073 = add i32 %1072, 1
  store i32 %1073, i32* %i_1, align 4
  br label %w_c152
w_n152:
  %1074 = load i32, i32* %ans_0, align 4
  %1075 = icmp ne i32 %1074, 0
  br i1 %1075, label %if_t155, label %if_n155
if_t155:
  %ml_50 = alloca i32, align 4
  %1076 = load i32, i32* %pres_49, align 4
  store i32 %1076, i32* %ml_50, align 4
  %mr_51 = alloca i32, align 4
  %1077 = load i32, i32* %pl_47, align 4
  store i32 %1077, i32* %mr_51, align 4
  %mres_52 = alloca i32, align 4
  store i32 0, i32* %mres_52, align 4
  br label %w_c156
w_c156:
  %1078 = load i32, i32* %mr_51, align 4
  %1079 = icmp ne i32 %1078, 0
  br i1 %1079, label %w_b156, label %w_n156
w_b156:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %1080 = load i32, i32* %mr_51, align 4
  store i32 %1080, i32* %x_2, align 4
  store i32 1, i32* %y_3, align 4
  br label %w_c157
w_c157:
  %1081 = load i32, i32* %i_1, align 4
  %1082 = icmp slt i32 %1081, 16
  br i1 %1082, label %w_b157, label %w_n157
w_b157:
  %1083 = load i32, i32* %x_2, align 4
  %1084 = srem i32 %1083, 2
  %1085 = icmp ne i32 %1084, 0
  br i1 %1085, label %and_next_159, label %if_n158
and_next_159:
  %1086 = load i32, i32* %y_3, align 4
  %1087 = srem i32 %1086, 2
  %1088 = icmp ne i32 %1087, 0
  br i1 %1088, label %if_t158, label %if_n158
if_t158:
  %1089 = load i32, i32* %ans_0, align 4
  %1090 = load i32, i32* %i_1, align 4
  %1091 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1090
  %1092 = load i32, i32* %1091, align 4
  %1093 = mul i32 1, %1092
  %1094 = add i32 %1089, %1093
  store i32 %1094, i32* %ans_0, align 4
  br label %if_n158
if_n158:
  %1095 = load i32, i32* %x_2, align 4
  %1096 = sdiv i32 %1095, 2
  store i32 %1096, i32* %x_2, align 4
  %1097 = load i32, i32* %y_3, align 4
  %1098 = sdiv i32 %1097, 2
  store i32 %1098, i32* %y_3, align 4
  %1099 = load i32, i32* %i_1, align 4
  %1100 = add i32 %1099, 1
  store i32 %1100, i32* %i_1, align 4
  br label %w_c157
w_n157:
  %1101 = load i32, i32* %ans_0, align 4
  %1102 = icmp ne i32 %1101, 0
  br i1 %1102, label %if_t160, label %if_n160
if_t160:
  %al_53 = alloca i32, align 4
  %1103 = load i32, i32* %mres_52, align 4
  store i32 %1103, i32* %al_53, align 4
  %c_54 = alloca i32, align 4
  %1104 = load i32, i32* %ml_50, align 4
  store i32 %1104, i32* %c_54, align 4
  %sum_55 = alloca i32, align 4
  br label %w_c161
w_c161:
  %1105 = load i32, i32* %c_54, align 4
  %1106 = icmp ne i32 %1105, 0
  br i1 %1106, label %w_b161, label %w_n161
w_b161:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %1107 = load i32, i32* %al_53, align 4
  store i32 %1107, i32* %x_2, align 4
  %1108 = load i32, i32* %c_54, align 4
  store i32 %1108, i32* %y_3, align 4
  br label %w_c162
w_c162:
  %1109 = load i32, i32* %i_1, align 4
  %1110 = icmp slt i32 %1109, 16
  br i1 %1110, label %w_b162, label %w_n162
w_b162:
  %1111 = load i32, i32* %x_2, align 4
  %1112 = srem i32 %1111, 2
  %1113 = icmp ne i32 %1112, 0
  br i1 %1113, label %if_t163, label %if_f163
if_t163:
  %1114 = load i32, i32* %y_3, align 4
  %1115 = srem i32 %1114, 2
  %1116 = icmp eq i32 %1115, 0
  br i1 %1116, label %if_t164, label %if_n164
if_t164:
  %1117 = load i32, i32* %ans_0, align 4
  %1118 = load i32, i32* %i_1, align 4
  %1119 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1118
  %1120 = load i32, i32* %1119, align 4
  %1121 = mul i32 1, %1120
  %1122 = add i32 %1117, %1121
  store i32 %1122, i32* %ans_0, align 4
  br label %if_n164
if_n164:
  br label %if_n163
if_f163:
  %1123 = load i32, i32* %y_3, align 4
  %1124 = srem i32 %1123, 2
  %1125 = icmp ne i32 %1124, 0
  br i1 %1125, label %if_t165, label %if_n165
if_t165:
  %1126 = load i32, i32* %ans_0, align 4
  %1127 = load i32, i32* %i_1, align 4
  %1128 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1127
  %1129 = load i32, i32* %1128, align 4
  %1130 = mul i32 1, %1129
  %1131 = add i32 %1126, %1130
  store i32 %1131, i32* %ans_0, align 4
  br label %if_n165
if_n165:
  br label %if_n163
if_n163:
  %1132 = load i32, i32* %x_2, align 4
  %1133 = sdiv i32 %1132, 2
  store i32 %1133, i32* %x_2, align 4
  %1134 = load i32, i32* %y_3, align 4
  %1135 = sdiv i32 %1134, 2
  store i32 %1135, i32* %y_3, align 4
  %1136 = load i32, i32* %i_1, align 4
  %1137 = add i32 %1136, 1
  store i32 %1137, i32* %i_1, align 4
  br label %w_c162
w_n162:
  %1138 = load i32, i32* %ans_0, align 4
  store i32 %1138, i32* %sum_55, align 4
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %1139 = load i32, i32* %al_53, align 4
  store i32 %1139, i32* %x_2, align 4
  %1140 = load i32, i32* %c_54, align 4
  store i32 %1140, i32* %y_3, align 4
  br label %w_c166
w_c166:
  %1141 = load i32, i32* %i_1, align 4
  %1142 = icmp slt i32 %1141, 16
  br i1 %1142, label %w_b166, label %w_n166
w_b166:
  %1143 = load i32, i32* %x_2, align 4
  %1144 = srem i32 %1143, 2
  %1145 = icmp ne i32 %1144, 0
  br i1 %1145, label %and_next_168, label %if_n167
and_next_168:
  %1146 = load i32, i32* %y_3, align 4
  %1147 = srem i32 %1146, 2
  %1148 = icmp ne i32 %1147, 0
  br i1 %1148, label %if_t167, label %if_n167
if_t167:
  %1149 = load i32, i32* %ans_0, align 4
  %1150 = load i32, i32* %i_1, align 4
  %1151 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1150
  %1152 = load i32, i32* %1151, align 4
  %1153 = mul i32 1, %1152
  %1154 = add i32 %1149, %1153
  store i32 %1154, i32* %ans_0, align 4
  br label %if_n167
if_n167:
  %1155 = load i32, i32* %x_2, align 4
  %1156 = sdiv i32 %1155, 2
  store i32 %1156, i32* %x_2, align 4
  %1157 = load i32, i32* %y_3, align 4
  %1158 = sdiv i32 %1157, 2
  store i32 %1158, i32* %y_3, align 4
  %1159 = load i32, i32* %i_1, align 4
  %1160 = add i32 %1159, 1
  store i32 %1160, i32* %i_1, align 4
  br label %w_c166
w_n166:
  %1161 = load i32, i32* %ans_0, align 4
  store i32 %1161, i32* %c_54, align 4
  %1162 = icmp sgt i32 1, 15
  br i1 %1162, label %if_t169, label %if_f169
if_t169:
  store i32 0, i32* %ans_0, align 4
  br label %if_n169
if_f169:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %1163 = load i32, i32* %c_54, align 4
  %1164 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %1165 = load i32, i32* %1164, align 4
  %1166 = mul i32 %1163, %1165
  store i32 %1166, i32* %x_2, align 4
  store i32 65535, i32* %y_3, align 4
  br label %w_c170
w_c170:
  %1167 = load i32, i32* %i_1, align 4
  %1168 = icmp slt i32 %1167, 16
  br i1 %1168, label %w_b170, label %w_n170
w_b170:
  %1169 = load i32, i32* %x_2, align 4
  %1170 = srem i32 %1169, 2
  %1171 = icmp ne i32 %1170, 0
  br i1 %1171, label %and_next_172, label %if_n171
and_next_172:
  %1172 = load i32, i32* %y_3, align 4
  %1173 = srem i32 %1172, 2
  %1174 = icmp ne i32 %1173, 0
  br i1 %1174, label %if_t171, label %if_n171
if_t171:
  %1175 = load i32, i32* %ans_0, align 4
  %1176 = load i32, i32* %i_1, align 4
  %1177 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1176
  %1178 = load i32, i32* %1177, align 4
  %1179 = mul i32 1, %1178
  %1180 = add i32 %1175, %1179
  store i32 %1180, i32* %ans_0, align 4
  br label %if_n171
if_n171:
  %1181 = load i32, i32* %x_2, align 4
  %1182 = sdiv i32 %1181, 2
  store i32 %1182, i32* %x_2, align 4
  %1183 = load i32, i32* %y_3, align 4
  %1184 = sdiv i32 %1183, 2
  store i32 %1184, i32* %y_3, align 4
  %1185 = load i32, i32* %i_1, align 4
  %1186 = add i32 %1185, 1
  store i32 %1186, i32* %i_1, align 4
  br label %w_c170
w_n170:
  br label %if_n169
if_n169:
  %1187 = load i32, i32* %ans_0, align 4
  store i32 %1187, i32* %c_54, align 4
  %1188 = load i32, i32* %sum_55, align 4
  store i32 %1188, i32* %al_53, align 4
  br label %w_c161
w_n161:
  %1189 = load i32, i32* %al_53, align 4
  store i32 %1189, i32* %ans_0, align 4
  %1190 = load i32, i32* %ans_0, align 4
  store i32 %1190, i32* %mres_52, align 4
  br label %if_n160
if_n160:
  %al_56 = alloca i32, align 4
  %1191 = load i32, i32* %ml_50, align 4
  store i32 %1191, i32* %al_56, align 4
  %c_57 = alloca i32, align 4
  %1192 = load i32, i32* %ml_50, align 4
  store i32 %1192, i32* %c_57, align 4
  %sum_58 = alloca i32, align 4
  br label %w_c173
w_c173:
  %1193 = load i32, i32* %c_57, align 4
  %1194 = icmp ne i32 %1193, 0
  br i1 %1194, label %w_b173, label %w_n173
w_b173:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %1195 = load i32, i32* %al_56, align 4
  store i32 %1195, i32* %x_2, align 4
  %1196 = load i32, i32* %c_57, align 4
  store i32 %1196, i32* %y_3, align 4
  br label %w_c174
w_c174:
  %1197 = load i32, i32* %i_1, align 4
  %1198 = icmp slt i32 %1197, 16
  br i1 %1198, label %w_b174, label %w_n174
w_b174:
  %1199 = load i32, i32* %x_2, align 4
  %1200 = srem i32 %1199, 2
  %1201 = icmp ne i32 %1200, 0
  br i1 %1201, label %if_t175, label %if_f175
if_t175:
  %1202 = load i32, i32* %y_3, align 4
  %1203 = srem i32 %1202, 2
  %1204 = icmp eq i32 %1203, 0
  br i1 %1204, label %if_t176, label %if_n176
if_t176:
  %1205 = load i32, i32* %ans_0, align 4
  %1206 = load i32, i32* %i_1, align 4
  %1207 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1206
  %1208 = load i32, i32* %1207, align 4
  %1209 = mul i32 1, %1208
  %1210 = add i32 %1205, %1209
  store i32 %1210, i32* %ans_0, align 4
  br label %if_n176
if_n176:
  br label %if_n175
if_f175:
  %1211 = load i32, i32* %y_3, align 4
  %1212 = srem i32 %1211, 2
  %1213 = icmp ne i32 %1212, 0
  br i1 %1213, label %if_t177, label %if_n177
if_t177:
  %1214 = load i32, i32* %ans_0, align 4
  %1215 = load i32, i32* %i_1, align 4
  %1216 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1215
  %1217 = load i32, i32* %1216, align 4
  %1218 = mul i32 1, %1217
  %1219 = add i32 %1214, %1218
  store i32 %1219, i32* %ans_0, align 4
  br label %if_n177
if_n177:
  br label %if_n175
if_n175:
  %1220 = load i32, i32* %x_2, align 4
  %1221 = sdiv i32 %1220, 2
  store i32 %1221, i32* %x_2, align 4
  %1222 = load i32, i32* %y_3, align 4
  %1223 = sdiv i32 %1222, 2
  store i32 %1223, i32* %y_3, align 4
  %1224 = load i32, i32* %i_1, align 4
  %1225 = add i32 %1224, 1
  store i32 %1225, i32* %i_1, align 4
  br label %w_c174
w_n174:
  %1226 = load i32, i32* %ans_0, align 4
  store i32 %1226, i32* %sum_58, align 4
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %1227 = load i32, i32* %al_56, align 4
  store i32 %1227, i32* %x_2, align 4
  %1228 = load i32, i32* %c_57, align 4
  store i32 %1228, i32* %y_3, align 4
  br label %w_c178
w_c178:
  %1229 = load i32, i32* %i_1, align 4
  %1230 = icmp slt i32 %1229, 16
  br i1 %1230, label %w_b178, label %w_n178
w_b178:
  %1231 = load i32, i32* %x_2, align 4
  %1232 = srem i32 %1231, 2
  %1233 = icmp ne i32 %1232, 0
  br i1 %1233, label %and_next_180, label %if_n179
and_next_180:
  %1234 = load i32, i32* %y_3, align 4
  %1235 = srem i32 %1234, 2
  %1236 = icmp ne i32 %1235, 0
  br i1 %1236, label %if_t179, label %if_n179
if_t179:
  %1237 = load i32, i32* %ans_0, align 4
  %1238 = load i32, i32* %i_1, align 4
  %1239 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1238
  %1240 = load i32, i32* %1239, align 4
  %1241 = mul i32 1, %1240
  %1242 = add i32 %1237, %1241
  store i32 %1242, i32* %ans_0, align 4
  br label %if_n179
if_n179:
  %1243 = load i32, i32* %x_2, align 4
  %1244 = sdiv i32 %1243, 2
  store i32 %1244, i32* %x_2, align 4
  %1245 = load i32, i32* %y_3, align 4
  %1246 = sdiv i32 %1245, 2
  store i32 %1246, i32* %y_3, align 4
  %1247 = load i32, i32* %i_1, align 4
  %1248 = add i32 %1247, 1
  store i32 %1248, i32* %i_1, align 4
  br label %w_c178
w_n178:
  %1249 = load i32, i32* %ans_0, align 4
  store i32 %1249, i32* %c_57, align 4
  %1250 = icmp sgt i32 1, 15
  br i1 %1250, label %if_t181, label %if_f181
if_t181:
  store i32 0, i32* %ans_0, align 4
  br label %if_n181
if_f181:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %1251 = load i32, i32* %c_57, align 4
  %1252 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %1253 = load i32, i32* %1252, align 4
  %1254 = mul i32 %1251, %1253
  store i32 %1254, i32* %x_2, align 4
  store i32 65535, i32* %y_3, align 4
  br label %w_c182
w_c182:
  %1255 = load i32, i32* %i_1, align 4
  %1256 = icmp slt i32 %1255, 16
  br i1 %1256, label %w_b182, label %w_n182
w_b182:
  %1257 = load i32, i32* %x_2, align 4
  %1258 = srem i32 %1257, 2
  %1259 = icmp ne i32 %1258, 0
  br i1 %1259, label %and_next_184, label %if_n183
and_next_184:
  %1260 = load i32, i32* %y_3, align 4
  %1261 = srem i32 %1260, 2
  %1262 = icmp ne i32 %1261, 0
  br i1 %1262, label %if_t183, label %if_n183
if_t183:
  %1263 = load i32, i32* %ans_0, align 4
  %1264 = load i32, i32* %i_1, align 4
  %1265 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1264
  %1266 = load i32, i32* %1265, align 4
  %1267 = mul i32 1, %1266
  %1268 = add i32 %1263, %1267
  store i32 %1268, i32* %ans_0, align 4
  br label %if_n183
if_n183:
  %1269 = load i32, i32* %x_2, align 4
  %1270 = sdiv i32 %1269, 2
  store i32 %1270, i32* %x_2, align 4
  %1271 = load i32, i32* %y_3, align 4
  %1272 = sdiv i32 %1271, 2
  store i32 %1272, i32* %y_3, align 4
  %1273 = load i32, i32* %i_1, align 4
  %1274 = add i32 %1273, 1
  store i32 %1274, i32* %i_1, align 4
  br label %w_c182
w_n182:
  br label %if_n181
if_n181:
  %1275 = load i32, i32* %ans_0, align 4
  store i32 %1275, i32* %c_57, align 4
  %1276 = load i32, i32* %sum_58, align 4
  store i32 %1276, i32* %al_56, align 4
  br label %w_c173
w_n173:
  %1277 = load i32, i32* %al_56, align 4
  store i32 %1277, i32* %ans_0, align 4
  %1278 = load i32, i32* %ans_0, align 4
  store i32 %1278, i32* %ml_50, align 4
  %1279 = load i32, i32* %mr_51, align 4
  store i32 %1279, i32* %x_2, align 4
  store i32 1, i32* %y_3, align 4
  %1280 = load i32, i32* %y_3, align 4
  %1281 = icmp sge i32 %1280, 15
  br i1 %1281, label %if_t185, label %if_f185
if_t185:
  %1282 = load i32, i32* %x_2, align 4
  %1283 = icmp slt i32 %1282, 0
  br i1 %1283, label %if_t186, label %if_f186
if_t186:
  store i32 65535, i32* %ans_0, align 4
  br label %if_n186
if_f186:
  store i32 0, i32* %ans_0, align 4
  br label %if_n186
if_n186:
  br label %if_n185
if_f185:
  %1284 = load i32, i32* %y_3, align 4
  %1285 = icmp sgt i32 %1284, 0
  br i1 %1285, label %if_t187, label %if_f187
if_t187:
  %1286 = load i32, i32* %x_2, align 4
  %1287 = icmp sgt i32 %1286, 32767
  br i1 %1287, label %if_t188, label %if_f188
if_t188:
  %1288 = load i32, i32* %x_2, align 4
  %1289 = load i32, i32* %y_3, align 4
  %1290 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1289
  %1291 = load i32, i32* %1290, align 4
  %1292 = sdiv i32 %1288, %1291
  store i32 %1292, i32* %x_2, align 4
  %1293 = load i32, i32* %x_2, align 4
  %1294 = add i32 %1293, 65536
  %1295 = load i32, i32* %y_3, align 4
  %1296 = sub i32 15, %1295
  %1297 = add i32 %1296, 1
  %1298 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1297
  %1299 = load i32, i32* %1298, align 4
  %1300 = sub i32 %1294, %1299
  store i32 %1300, i32* %ans_0, align 4
  br label %if_n188
if_f188:
  %1301 = load i32, i32* %x_2, align 4
  %1302 = load i32, i32* %y_3, align 4
  %1303 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1302
  %1304 = load i32, i32* %1303, align 4
  %1305 = sdiv i32 %1301, %1304
  store i32 %1305, i32* %ans_0, align 4
  br label %if_n188
if_n188:
  br label %if_n187
if_f187:
  %1306 = load i32, i32* %x_2, align 4
  store i32 %1306, i32* %ans_0, align 4
  br label %if_n187
if_n187:
  br label %if_n185
if_n185:
  %1307 = load i32, i32* %ans_0, align 4
  store i32 %1307, i32* %mr_51, align 4
  br label %w_c156
w_n156:
  %1308 = load i32, i32* %mres_52, align 4
  store i32 %1308, i32* %ans_0, align 4
  %1309 = load i32, i32* %ans_0, align 4
  store i32 %1309, i32* %pres_49, align 4
  br label %if_n155
if_n155:
  %ml_59 = alloca i32, align 4
  %1310 = load i32, i32* %pl_47, align 4
  store i32 %1310, i32* %ml_59, align 4
  %mr_60 = alloca i32, align 4
  %1311 = load i32, i32* %pl_47, align 4
  store i32 %1311, i32* %mr_60, align 4
  %mres_61 = alloca i32, align 4
  store i32 0, i32* %mres_61, align 4
  br label %w_c189
w_c189:
  %1312 = load i32, i32* %mr_60, align 4
  %1313 = icmp ne i32 %1312, 0
  br i1 %1313, label %w_b189, label %w_n189
w_b189:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %1314 = load i32, i32* %mr_60, align 4
  store i32 %1314, i32* %x_2, align 4
  store i32 1, i32* %y_3, align 4
  br label %w_c190
w_c190:
  %1315 = load i32, i32* %i_1, align 4
  %1316 = icmp slt i32 %1315, 16
  br i1 %1316, label %w_b190, label %w_n190
w_b190:
  %1317 = load i32, i32* %x_2, align 4
  %1318 = srem i32 %1317, 2
  %1319 = icmp ne i32 %1318, 0
  br i1 %1319, label %and_next_192, label %if_n191
and_next_192:
  %1320 = load i32, i32* %y_3, align 4
  %1321 = srem i32 %1320, 2
  %1322 = icmp ne i32 %1321, 0
  br i1 %1322, label %if_t191, label %if_n191
if_t191:
  %1323 = load i32, i32* %ans_0, align 4
  %1324 = load i32, i32* %i_1, align 4
  %1325 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1324
  %1326 = load i32, i32* %1325, align 4
  %1327 = mul i32 1, %1326
  %1328 = add i32 %1323, %1327
  store i32 %1328, i32* %ans_0, align 4
  br label %if_n191
if_n191:
  %1329 = load i32, i32* %x_2, align 4
  %1330 = sdiv i32 %1329, 2
  store i32 %1330, i32* %x_2, align 4
  %1331 = load i32, i32* %y_3, align 4
  %1332 = sdiv i32 %1331, 2
  store i32 %1332, i32* %y_3, align 4
  %1333 = load i32, i32* %i_1, align 4
  %1334 = add i32 %1333, 1
  store i32 %1334, i32* %i_1, align 4
  br label %w_c190
w_n190:
  %1335 = load i32, i32* %ans_0, align 4
  %1336 = icmp ne i32 %1335, 0
  br i1 %1336, label %if_t193, label %if_n193
if_t193:
  %al_62 = alloca i32, align 4
  %1337 = load i32, i32* %mres_61, align 4
  store i32 %1337, i32* %al_62, align 4
  %c_63 = alloca i32, align 4
  %1338 = load i32, i32* %ml_59, align 4
  store i32 %1338, i32* %c_63, align 4
  %sum_64 = alloca i32, align 4
  br label %w_c194
w_c194:
  %1339 = load i32, i32* %c_63, align 4
  %1340 = icmp ne i32 %1339, 0
  br i1 %1340, label %w_b194, label %w_n194
w_b194:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %1341 = load i32, i32* %al_62, align 4
  store i32 %1341, i32* %x_2, align 4
  %1342 = load i32, i32* %c_63, align 4
  store i32 %1342, i32* %y_3, align 4
  br label %w_c195
w_c195:
  %1343 = load i32, i32* %i_1, align 4
  %1344 = icmp slt i32 %1343, 16
  br i1 %1344, label %w_b195, label %w_n195
w_b195:
  %1345 = load i32, i32* %x_2, align 4
  %1346 = srem i32 %1345, 2
  %1347 = icmp ne i32 %1346, 0
  br i1 %1347, label %if_t196, label %if_f196
if_t196:
  %1348 = load i32, i32* %y_3, align 4
  %1349 = srem i32 %1348, 2
  %1350 = icmp eq i32 %1349, 0
  br i1 %1350, label %if_t197, label %if_n197
if_t197:
  %1351 = load i32, i32* %ans_0, align 4
  %1352 = load i32, i32* %i_1, align 4
  %1353 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1352
  %1354 = load i32, i32* %1353, align 4
  %1355 = mul i32 1, %1354
  %1356 = add i32 %1351, %1355
  store i32 %1356, i32* %ans_0, align 4
  br label %if_n197
if_n197:
  br label %if_n196
if_f196:
  %1357 = load i32, i32* %y_3, align 4
  %1358 = srem i32 %1357, 2
  %1359 = icmp ne i32 %1358, 0
  br i1 %1359, label %if_t198, label %if_n198
if_t198:
  %1360 = load i32, i32* %ans_0, align 4
  %1361 = load i32, i32* %i_1, align 4
  %1362 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1361
  %1363 = load i32, i32* %1362, align 4
  %1364 = mul i32 1, %1363
  %1365 = add i32 %1360, %1364
  store i32 %1365, i32* %ans_0, align 4
  br label %if_n198
if_n198:
  br label %if_n196
if_n196:
  %1366 = load i32, i32* %x_2, align 4
  %1367 = sdiv i32 %1366, 2
  store i32 %1367, i32* %x_2, align 4
  %1368 = load i32, i32* %y_3, align 4
  %1369 = sdiv i32 %1368, 2
  store i32 %1369, i32* %y_3, align 4
  %1370 = load i32, i32* %i_1, align 4
  %1371 = add i32 %1370, 1
  store i32 %1371, i32* %i_1, align 4
  br label %w_c195
w_n195:
  %1372 = load i32, i32* %ans_0, align 4
  store i32 %1372, i32* %sum_64, align 4
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %1373 = load i32, i32* %al_62, align 4
  store i32 %1373, i32* %x_2, align 4
  %1374 = load i32, i32* %c_63, align 4
  store i32 %1374, i32* %y_3, align 4
  br label %w_c199
w_c199:
  %1375 = load i32, i32* %i_1, align 4
  %1376 = icmp slt i32 %1375, 16
  br i1 %1376, label %w_b199, label %w_n199
w_b199:
  %1377 = load i32, i32* %x_2, align 4
  %1378 = srem i32 %1377, 2
  %1379 = icmp ne i32 %1378, 0
  br i1 %1379, label %and_next_201, label %if_n200
and_next_201:
  %1380 = load i32, i32* %y_3, align 4
  %1381 = srem i32 %1380, 2
  %1382 = icmp ne i32 %1381, 0
  br i1 %1382, label %if_t200, label %if_n200
if_t200:
  %1383 = load i32, i32* %ans_0, align 4
  %1384 = load i32, i32* %i_1, align 4
  %1385 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1384
  %1386 = load i32, i32* %1385, align 4
  %1387 = mul i32 1, %1386
  %1388 = add i32 %1383, %1387
  store i32 %1388, i32* %ans_0, align 4
  br label %if_n200
if_n200:
  %1389 = load i32, i32* %x_2, align 4
  %1390 = sdiv i32 %1389, 2
  store i32 %1390, i32* %x_2, align 4
  %1391 = load i32, i32* %y_3, align 4
  %1392 = sdiv i32 %1391, 2
  store i32 %1392, i32* %y_3, align 4
  %1393 = load i32, i32* %i_1, align 4
  %1394 = add i32 %1393, 1
  store i32 %1394, i32* %i_1, align 4
  br label %w_c199
w_n199:
  %1395 = load i32, i32* %ans_0, align 4
  store i32 %1395, i32* %c_63, align 4
  %1396 = icmp sgt i32 1, 15
  br i1 %1396, label %if_t202, label %if_f202
if_t202:
  store i32 0, i32* %ans_0, align 4
  br label %if_n202
if_f202:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %1397 = load i32, i32* %c_63, align 4
  %1398 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %1399 = load i32, i32* %1398, align 4
  %1400 = mul i32 %1397, %1399
  store i32 %1400, i32* %x_2, align 4
  store i32 65535, i32* %y_3, align 4
  br label %w_c203
w_c203:
  %1401 = load i32, i32* %i_1, align 4
  %1402 = icmp slt i32 %1401, 16
  br i1 %1402, label %w_b203, label %w_n203
w_b203:
  %1403 = load i32, i32* %x_2, align 4
  %1404 = srem i32 %1403, 2
  %1405 = icmp ne i32 %1404, 0
  br i1 %1405, label %and_next_205, label %if_n204
and_next_205:
  %1406 = load i32, i32* %y_3, align 4
  %1407 = srem i32 %1406, 2
  %1408 = icmp ne i32 %1407, 0
  br i1 %1408, label %if_t204, label %if_n204
if_t204:
  %1409 = load i32, i32* %ans_0, align 4
  %1410 = load i32, i32* %i_1, align 4
  %1411 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1410
  %1412 = load i32, i32* %1411, align 4
  %1413 = mul i32 1, %1412
  %1414 = add i32 %1409, %1413
  store i32 %1414, i32* %ans_0, align 4
  br label %if_n204
if_n204:
  %1415 = load i32, i32* %x_2, align 4
  %1416 = sdiv i32 %1415, 2
  store i32 %1416, i32* %x_2, align 4
  %1417 = load i32, i32* %y_3, align 4
  %1418 = sdiv i32 %1417, 2
  store i32 %1418, i32* %y_3, align 4
  %1419 = load i32, i32* %i_1, align 4
  %1420 = add i32 %1419, 1
  store i32 %1420, i32* %i_1, align 4
  br label %w_c203
w_n203:
  br label %if_n202
if_n202:
  %1421 = load i32, i32* %ans_0, align 4
  store i32 %1421, i32* %c_63, align 4
  %1422 = load i32, i32* %sum_64, align 4
  store i32 %1422, i32* %al_62, align 4
  br label %w_c194
w_n194:
  %1423 = load i32, i32* %al_62, align 4
  store i32 %1423, i32* %ans_0, align 4
  %1424 = load i32, i32* %ans_0, align 4
  store i32 %1424, i32* %mres_61, align 4
  br label %if_n193
if_n193:
  %al_65 = alloca i32, align 4
  %1425 = load i32, i32* %ml_59, align 4
  store i32 %1425, i32* %al_65, align 4
  %c_66 = alloca i32, align 4
  %1426 = load i32, i32* %ml_59, align 4
  store i32 %1426, i32* %c_66, align 4
  %sum_67 = alloca i32, align 4
  br label %w_c206
w_c206:
  %1427 = load i32, i32* %c_66, align 4
  %1428 = icmp ne i32 %1427, 0
  br i1 %1428, label %w_b206, label %w_n206
w_b206:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %1429 = load i32, i32* %al_65, align 4
  store i32 %1429, i32* %x_2, align 4
  %1430 = load i32, i32* %c_66, align 4
  store i32 %1430, i32* %y_3, align 4
  br label %w_c207
w_c207:
  %1431 = load i32, i32* %i_1, align 4
  %1432 = icmp slt i32 %1431, 16
  br i1 %1432, label %w_b207, label %w_n207
w_b207:
  %1433 = load i32, i32* %x_2, align 4
  %1434 = srem i32 %1433, 2
  %1435 = icmp ne i32 %1434, 0
  br i1 %1435, label %if_t208, label %if_f208
if_t208:
  %1436 = load i32, i32* %y_3, align 4
  %1437 = srem i32 %1436, 2
  %1438 = icmp eq i32 %1437, 0
  br i1 %1438, label %if_t209, label %if_n209
if_t209:
  %1439 = load i32, i32* %ans_0, align 4
  %1440 = load i32, i32* %i_1, align 4
  %1441 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1440
  %1442 = load i32, i32* %1441, align 4
  %1443 = mul i32 1, %1442
  %1444 = add i32 %1439, %1443
  store i32 %1444, i32* %ans_0, align 4
  br label %if_n209
if_n209:
  br label %if_n208
if_f208:
  %1445 = load i32, i32* %y_3, align 4
  %1446 = srem i32 %1445, 2
  %1447 = icmp ne i32 %1446, 0
  br i1 %1447, label %if_t210, label %if_n210
if_t210:
  %1448 = load i32, i32* %ans_0, align 4
  %1449 = load i32, i32* %i_1, align 4
  %1450 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1449
  %1451 = load i32, i32* %1450, align 4
  %1452 = mul i32 1, %1451
  %1453 = add i32 %1448, %1452
  store i32 %1453, i32* %ans_0, align 4
  br label %if_n210
if_n210:
  br label %if_n208
if_n208:
  %1454 = load i32, i32* %x_2, align 4
  %1455 = sdiv i32 %1454, 2
  store i32 %1455, i32* %x_2, align 4
  %1456 = load i32, i32* %y_3, align 4
  %1457 = sdiv i32 %1456, 2
  store i32 %1457, i32* %y_3, align 4
  %1458 = load i32, i32* %i_1, align 4
  %1459 = add i32 %1458, 1
  store i32 %1459, i32* %i_1, align 4
  br label %w_c207
w_n207:
  %1460 = load i32, i32* %ans_0, align 4
  store i32 %1460, i32* %sum_67, align 4
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %1461 = load i32, i32* %al_65, align 4
  store i32 %1461, i32* %x_2, align 4
  %1462 = load i32, i32* %c_66, align 4
  store i32 %1462, i32* %y_3, align 4
  br label %w_c211
w_c211:
  %1463 = load i32, i32* %i_1, align 4
  %1464 = icmp slt i32 %1463, 16
  br i1 %1464, label %w_b211, label %w_n211
w_b211:
  %1465 = load i32, i32* %x_2, align 4
  %1466 = srem i32 %1465, 2
  %1467 = icmp ne i32 %1466, 0
  br i1 %1467, label %and_next_213, label %if_n212
and_next_213:
  %1468 = load i32, i32* %y_3, align 4
  %1469 = srem i32 %1468, 2
  %1470 = icmp ne i32 %1469, 0
  br i1 %1470, label %if_t212, label %if_n212
if_t212:
  %1471 = load i32, i32* %ans_0, align 4
  %1472 = load i32, i32* %i_1, align 4
  %1473 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1472
  %1474 = load i32, i32* %1473, align 4
  %1475 = mul i32 1, %1474
  %1476 = add i32 %1471, %1475
  store i32 %1476, i32* %ans_0, align 4
  br label %if_n212
if_n212:
  %1477 = load i32, i32* %x_2, align 4
  %1478 = sdiv i32 %1477, 2
  store i32 %1478, i32* %x_2, align 4
  %1479 = load i32, i32* %y_3, align 4
  %1480 = sdiv i32 %1479, 2
  store i32 %1480, i32* %y_3, align 4
  %1481 = load i32, i32* %i_1, align 4
  %1482 = add i32 %1481, 1
  store i32 %1482, i32* %i_1, align 4
  br label %w_c211
w_n211:
  %1483 = load i32, i32* %ans_0, align 4
  store i32 %1483, i32* %c_66, align 4
  %1484 = icmp sgt i32 1, 15
  br i1 %1484, label %if_t214, label %if_f214
if_t214:
  store i32 0, i32* %ans_0, align 4
  br label %if_n214
if_f214:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %1485 = load i32, i32* %c_66, align 4
  %1486 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %1487 = load i32, i32* %1486, align 4
  %1488 = mul i32 %1485, %1487
  store i32 %1488, i32* %x_2, align 4
  store i32 65535, i32* %y_3, align 4
  br label %w_c215
w_c215:
  %1489 = load i32, i32* %i_1, align 4
  %1490 = icmp slt i32 %1489, 16
  br i1 %1490, label %w_b215, label %w_n215
w_b215:
  %1491 = load i32, i32* %x_2, align 4
  %1492 = srem i32 %1491, 2
  %1493 = icmp ne i32 %1492, 0
  br i1 %1493, label %and_next_217, label %if_n216
and_next_217:
  %1494 = load i32, i32* %y_3, align 4
  %1495 = srem i32 %1494, 2
  %1496 = icmp ne i32 %1495, 0
  br i1 %1496, label %if_t216, label %if_n216
if_t216:
  %1497 = load i32, i32* %ans_0, align 4
  %1498 = load i32, i32* %i_1, align 4
  %1499 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1498
  %1500 = load i32, i32* %1499, align 4
  %1501 = mul i32 1, %1500
  %1502 = add i32 %1497, %1501
  store i32 %1502, i32* %ans_0, align 4
  br label %if_n216
if_n216:
  %1503 = load i32, i32* %x_2, align 4
  %1504 = sdiv i32 %1503, 2
  store i32 %1504, i32* %x_2, align 4
  %1505 = load i32, i32* %y_3, align 4
  %1506 = sdiv i32 %1505, 2
  store i32 %1506, i32* %y_3, align 4
  %1507 = load i32, i32* %i_1, align 4
  %1508 = add i32 %1507, 1
  store i32 %1508, i32* %i_1, align 4
  br label %w_c215
w_n215:
  br label %if_n214
if_n214:
  %1509 = load i32, i32* %ans_0, align 4
  store i32 %1509, i32* %c_66, align 4
  %1510 = load i32, i32* %sum_67, align 4
  store i32 %1510, i32* %al_65, align 4
  br label %w_c206
w_n206:
  %1511 = load i32, i32* %al_65, align 4
  store i32 %1511, i32* %ans_0, align 4
  %1512 = load i32, i32* %ans_0, align 4
  store i32 %1512, i32* %ml_59, align 4
  %1513 = load i32, i32* %mr_60, align 4
  store i32 %1513, i32* %x_2, align 4
  store i32 1, i32* %y_3, align 4
  %1514 = load i32, i32* %y_3, align 4
  %1515 = icmp sge i32 %1514, 15
  br i1 %1515, label %if_t218, label %if_f218
if_t218:
  %1516 = load i32, i32* %x_2, align 4
  %1517 = icmp slt i32 %1516, 0
  br i1 %1517, label %if_t219, label %if_f219
if_t219:
  store i32 65535, i32* %ans_0, align 4
  br label %if_n219
if_f219:
  store i32 0, i32* %ans_0, align 4
  br label %if_n219
if_n219:
  br label %if_n218
if_f218:
  %1518 = load i32, i32* %y_3, align 4
  %1519 = icmp sgt i32 %1518, 0
  br i1 %1519, label %if_t220, label %if_f220
if_t220:
  %1520 = load i32, i32* %x_2, align 4
  %1521 = icmp sgt i32 %1520, 32767
  br i1 %1521, label %if_t221, label %if_f221
if_t221:
  %1522 = load i32, i32* %x_2, align 4
  %1523 = load i32, i32* %y_3, align 4
  %1524 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1523
  %1525 = load i32, i32* %1524, align 4
  %1526 = sdiv i32 %1522, %1525
  store i32 %1526, i32* %x_2, align 4
  %1527 = load i32, i32* %x_2, align 4
  %1528 = add i32 %1527, 65536
  %1529 = load i32, i32* %y_3, align 4
  %1530 = sub i32 15, %1529
  %1531 = add i32 %1530, 1
  %1532 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1531
  %1533 = load i32, i32* %1532, align 4
  %1534 = sub i32 %1528, %1533
  store i32 %1534, i32* %ans_0, align 4
  br label %if_n221
if_f221:
  %1535 = load i32, i32* %x_2, align 4
  %1536 = load i32, i32* %y_3, align 4
  %1537 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1536
  %1538 = load i32, i32* %1537, align 4
  %1539 = sdiv i32 %1535, %1538
  store i32 %1539, i32* %ans_0, align 4
  br label %if_n221
if_n221:
  br label %if_n220
if_f220:
  %1540 = load i32, i32* %x_2, align 4
  store i32 %1540, i32* %ans_0, align 4
  br label %if_n220
if_n220:
  br label %if_n218
if_n218:
  %1541 = load i32, i32* %ans_0, align 4
  store i32 %1541, i32* %mr_60, align 4
  br label %w_c189
w_n189:
  %1542 = load i32, i32* %mres_61, align 4
  store i32 %1542, i32* %ans_0, align 4
  %1543 = load i32, i32* %ans_0, align 4
  store i32 %1543, i32* %pl_47, align 4
  %1544 = load i32, i32* %pr_48, align 4
  store i32 %1544, i32* %x_2, align 4
  store i32 1, i32* %y_3, align 4
  %1545 = load i32, i32* %y_3, align 4
  %1546 = icmp sge i32 %1545, 15
  br i1 %1546, label %if_t222, label %if_f222
if_t222:
  %1547 = load i32, i32* %x_2, align 4
  %1548 = icmp slt i32 %1547, 0
  br i1 %1548, label %if_t223, label %if_f223
if_t223:
  store i32 65535, i32* %ans_0, align 4
  br label %if_n223
if_f223:
  store i32 0, i32* %ans_0, align 4
  br label %if_n223
if_n223:
  br label %if_n222
if_f222:
  %1549 = load i32, i32* %y_3, align 4
  %1550 = icmp sgt i32 %1549, 0
  br i1 %1550, label %if_t224, label %if_f224
if_t224:
  %1551 = load i32, i32* %x_2, align 4
  %1552 = icmp sgt i32 %1551, 32767
  br i1 %1552, label %if_t225, label %if_f225
if_t225:
  %1553 = load i32, i32* %x_2, align 4
  %1554 = load i32, i32* %y_3, align 4
  %1555 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1554
  %1556 = load i32, i32* %1555, align 4
  %1557 = sdiv i32 %1553, %1556
  store i32 %1557, i32* %x_2, align 4
  %1558 = load i32, i32* %x_2, align 4
  %1559 = add i32 %1558, 65536
  %1560 = load i32, i32* %y_3, align 4
  %1561 = sub i32 15, %1560
  %1562 = add i32 %1561, 1
  %1563 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1562
  %1564 = load i32, i32* %1563, align 4
  %1565 = sub i32 %1559, %1564
  store i32 %1565, i32* %ans_0, align 4
  br label %if_n225
if_f225:
  %1566 = load i32, i32* %x_2, align 4
  %1567 = load i32, i32* %y_3, align 4
  %1568 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1567
  %1569 = load i32, i32* %1568, align 4
  %1570 = sdiv i32 %1566, %1569
  store i32 %1570, i32* %ans_0, align 4
  br label %if_n225
if_n225:
  br label %if_n224
if_f224:
  %1571 = load i32, i32* %x_2, align 4
  store i32 %1571, i32* %ans_0, align 4
  br label %if_n224
if_n224:
  br label %if_n222
if_n222:
  %1572 = load i32, i32* %ans_0, align 4
  store i32 %1572, i32* %pr_48, align 4
  br label %w_c151
w_n151:
  %1573 = load i32, i32* %pres_49, align 4
  store i32 %1573, i32* %ans_0, align 4
  %1574 = load i32, i32* %ans_0, align 4
  call void @putint(i32 %1574)
  call void @putch(i32 10)
  %1575 = load i32, i32* %cur_4, align 4
  %1576 = add i32 %1575, 1
  store i32 %1576, i32* %cur_4, align 4
  br label %w_c150
w_n150:
  store i32 0, i32* %cur_4, align 4
  br label %w_c226
w_c226:
  %1577 = load i32, i32* %cur_4, align 4
  %1578 = icmp slt i32 %1577, 16
  br i1 %1578, label %w_b226, label %w_n226
w_b226:
  %pl_68 = alloca i32, align 4
  store i32 2, i32* %pl_68, align 4
  %pr_69 = alloca i32, align 4
  %1579 = load i32, i32* %cur_4, align 4
  store i32 %1579, i32* %pr_69, align 4
  %pres_70 = alloca i32, align 4
  store i32 1, i32* %pres_70, align 4
  br label %w_c227
w_c227:
  %1580 = load i32, i32* %pr_69, align 4
  %1581 = icmp sgt i32 %1580, 0
  br i1 %1581, label %w_b227, label %w_n227
w_b227:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %1582 = load i32, i32* %pr_69, align 4
  store i32 %1582, i32* %x_2, align 4
  store i32 1, i32* %y_3, align 4
  br label %w_c228
w_c228:
  %1583 = load i32, i32* %i_1, align 4
  %1584 = icmp slt i32 %1583, 16
  br i1 %1584, label %w_b228, label %w_n228
w_b228:
  %1585 = load i32, i32* %x_2, align 4
  %1586 = srem i32 %1585, 2
  %1587 = icmp ne i32 %1586, 0
  br i1 %1587, label %and_next_230, label %if_n229
and_next_230:
  %1588 = load i32, i32* %y_3, align 4
  %1589 = srem i32 %1588, 2
  %1590 = icmp ne i32 %1589, 0
  br i1 %1590, label %if_t229, label %if_n229
if_t229:
  %1591 = load i32, i32* %ans_0, align 4
  %1592 = load i32, i32* %i_1, align 4
  %1593 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1592
  %1594 = load i32, i32* %1593, align 4
  %1595 = mul i32 1, %1594
  %1596 = add i32 %1591, %1595
  store i32 %1596, i32* %ans_0, align 4
  br label %if_n229
if_n229:
  %1597 = load i32, i32* %x_2, align 4
  %1598 = sdiv i32 %1597, 2
  store i32 %1598, i32* %x_2, align 4
  %1599 = load i32, i32* %y_3, align 4
  %1600 = sdiv i32 %1599, 2
  store i32 %1600, i32* %y_3, align 4
  %1601 = load i32, i32* %i_1, align 4
  %1602 = add i32 %1601, 1
  store i32 %1602, i32* %i_1, align 4
  br label %w_c228
w_n228:
  %1603 = load i32, i32* %ans_0, align 4
  %1604 = icmp ne i32 %1603, 0
  br i1 %1604, label %if_t231, label %if_n231
if_t231:
  %ml_71 = alloca i32, align 4
  %1605 = load i32, i32* %pres_70, align 4
  store i32 %1605, i32* %ml_71, align 4
  %mr_72 = alloca i32, align 4
  %1606 = load i32, i32* %pl_68, align 4
  store i32 %1606, i32* %mr_72, align 4
  %mres_73 = alloca i32, align 4
  store i32 0, i32* %mres_73, align 4
  br label %w_c232
w_c232:
  %1607 = load i32, i32* %mr_72, align 4
  %1608 = icmp ne i32 %1607, 0
  br i1 %1608, label %w_b232, label %w_n232
w_b232:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %1609 = load i32, i32* %mr_72, align 4
  store i32 %1609, i32* %x_2, align 4
  store i32 1, i32* %y_3, align 4
  br label %w_c233
w_c233:
  %1610 = load i32, i32* %i_1, align 4
  %1611 = icmp slt i32 %1610, 16
  br i1 %1611, label %w_b233, label %w_n233
w_b233:
  %1612 = load i32, i32* %x_2, align 4
  %1613 = srem i32 %1612, 2
  %1614 = icmp ne i32 %1613, 0
  br i1 %1614, label %and_next_235, label %if_n234
and_next_235:
  %1615 = load i32, i32* %y_3, align 4
  %1616 = srem i32 %1615, 2
  %1617 = icmp ne i32 %1616, 0
  br i1 %1617, label %if_t234, label %if_n234
if_t234:
  %1618 = load i32, i32* %ans_0, align 4
  %1619 = load i32, i32* %i_1, align 4
  %1620 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1619
  %1621 = load i32, i32* %1620, align 4
  %1622 = mul i32 1, %1621
  %1623 = add i32 %1618, %1622
  store i32 %1623, i32* %ans_0, align 4
  br label %if_n234
if_n234:
  %1624 = load i32, i32* %x_2, align 4
  %1625 = sdiv i32 %1624, 2
  store i32 %1625, i32* %x_2, align 4
  %1626 = load i32, i32* %y_3, align 4
  %1627 = sdiv i32 %1626, 2
  store i32 %1627, i32* %y_3, align 4
  %1628 = load i32, i32* %i_1, align 4
  %1629 = add i32 %1628, 1
  store i32 %1629, i32* %i_1, align 4
  br label %w_c233
w_n233:
  %1630 = load i32, i32* %ans_0, align 4
  %1631 = icmp ne i32 %1630, 0
  br i1 %1631, label %if_t236, label %if_n236
if_t236:
  %al_74 = alloca i32, align 4
  %1632 = load i32, i32* %mres_73, align 4
  store i32 %1632, i32* %al_74, align 4
  %c_75 = alloca i32, align 4
  %1633 = load i32, i32* %ml_71, align 4
  store i32 %1633, i32* %c_75, align 4
  %sum_76 = alloca i32, align 4
  br label %w_c237
w_c237:
  %1634 = load i32, i32* %c_75, align 4
  %1635 = icmp ne i32 %1634, 0
  br i1 %1635, label %w_b237, label %w_n237
w_b237:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %1636 = load i32, i32* %al_74, align 4
  store i32 %1636, i32* %x_2, align 4
  %1637 = load i32, i32* %c_75, align 4
  store i32 %1637, i32* %y_3, align 4
  br label %w_c238
w_c238:
  %1638 = load i32, i32* %i_1, align 4
  %1639 = icmp slt i32 %1638, 16
  br i1 %1639, label %w_b238, label %w_n238
w_b238:
  %1640 = load i32, i32* %x_2, align 4
  %1641 = srem i32 %1640, 2
  %1642 = icmp ne i32 %1641, 0
  br i1 %1642, label %if_t239, label %if_f239
if_t239:
  %1643 = load i32, i32* %y_3, align 4
  %1644 = srem i32 %1643, 2
  %1645 = icmp eq i32 %1644, 0
  br i1 %1645, label %if_t240, label %if_n240
if_t240:
  %1646 = load i32, i32* %ans_0, align 4
  %1647 = load i32, i32* %i_1, align 4
  %1648 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1647
  %1649 = load i32, i32* %1648, align 4
  %1650 = mul i32 1, %1649
  %1651 = add i32 %1646, %1650
  store i32 %1651, i32* %ans_0, align 4
  br label %if_n240
if_n240:
  br label %if_n239
if_f239:
  %1652 = load i32, i32* %y_3, align 4
  %1653 = srem i32 %1652, 2
  %1654 = icmp ne i32 %1653, 0
  br i1 %1654, label %if_t241, label %if_n241
if_t241:
  %1655 = load i32, i32* %ans_0, align 4
  %1656 = load i32, i32* %i_1, align 4
  %1657 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1656
  %1658 = load i32, i32* %1657, align 4
  %1659 = mul i32 1, %1658
  %1660 = add i32 %1655, %1659
  store i32 %1660, i32* %ans_0, align 4
  br label %if_n241
if_n241:
  br label %if_n239
if_n239:
  %1661 = load i32, i32* %x_2, align 4
  %1662 = sdiv i32 %1661, 2
  store i32 %1662, i32* %x_2, align 4
  %1663 = load i32, i32* %y_3, align 4
  %1664 = sdiv i32 %1663, 2
  store i32 %1664, i32* %y_3, align 4
  %1665 = load i32, i32* %i_1, align 4
  %1666 = add i32 %1665, 1
  store i32 %1666, i32* %i_1, align 4
  br label %w_c238
w_n238:
  %1667 = load i32, i32* %ans_0, align 4
  store i32 %1667, i32* %sum_76, align 4
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %1668 = load i32, i32* %al_74, align 4
  store i32 %1668, i32* %x_2, align 4
  %1669 = load i32, i32* %c_75, align 4
  store i32 %1669, i32* %y_3, align 4
  br label %w_c242
w_c242:
  %1670 = load i32, i32* %i_1, align 4
  %1671 = icmp slt i32 %1670, 16
  br i1 %1671, label %w_b242, label %w_n242
w_b242:
  %1672 = load i32, i32* %x_2, align 4
  %1673 = srem i32 %1672, 2
  %1674 = icmp ne i32 %1673, 0
  br i1 %1674, label %and_next_244, label %if_n243
and_next_244:
  %1675 = load i32, i32* %y_3, align 4
  %1676 = srem i32 %1675, 2
  %1677 = icmp ne i32 %1676, 0
  br i1 %1677, label %if_t243, label %if_n243
if_t243:
  %1678 = load i32, i32* %ans_0, align 4
  %1679 = load i32, i32* %i_1, align 4
  %1680 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1679
  %1681 = load i32, i32* %1680, align 4
  %1682 = mul i32 1, %1681
  %1683 = add i32 %1678, %1682
  store i32 %1683, i32* %ans_0, align 4
  br label %if_n243
if_n243:
  %1684 = load i32, i32* %x_2, align 4
  %1685 = sdiv i32 %1684, 2
  store i32 %1685, i32* %x_2, align 4
  %1686 = load i32, i32* %y_3, align 4
  %1687 = sdiv i32 %1686, 2
  store i32 %1687, i32* %y_3, align 4
  %1688 = load i32, i32* %i_1, align 4
  %1689 = add i32 %1688, 1
  store i32 %1689, i32* %i_1, align 4
  br label %w_c242
w_n242:
  %1690 = load i32, i32* %ans_0, align 4
  store i32 %1690, i32* %c_75, align 4
  %1691 = icmp sgt i32 1, 15
  br i1 %1691, label %if_t245, label %if_f245
if_t245:
  store i32 0, i32* %ans_0, align 4
  br label %if_n245
if_f245:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %1692 = load i32, i32* %c_75, align 4
  %1693 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %1694 = load i32, i32* %1693, align 4
  %1695 = mul i32 %1692, %1694
  store i32 %1695, i32* %x_2, align 4
  store i32 65535, i32* %y_3, align 4
  br label %w_c246
w_c246:
  %1696 = load i32, i32* %i_1, align 4
  %1697 = icmp slt i32 %1696, 16
  br i1 %1697, label %w_b246, label %w_n246
w_b246:
  %1698 = load i32, i32* %x_2, align 4
  %1699 = srem i32 %1698, 2
  %1700 = icmp ne i32 %1699, 0
  br i1 %1700, label %and_next_248, label %if_n247
and_next_248:
  %1701 = load i32, i32* %y_3, align 4
  %1702 = srem i32 %1701, 2
  %1703 = icmp ne i32 %1702, 0
  br i1 %1703, label %if_t247, label %if_n247
if_t247:
  %1704 = load i32, i32* %ans_0, align 4
  %1705 = load i32, i32* %i_1, align 4
  %1706 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1705
  %1707 = load i32, i32* %1706, align 4
  %1708 = mul i32 1, %1707
  %1709 = add i32 %1704, %1708
  store i32 %1709, i32* %ans_0, align 4
  br label %if_n247
if_n247:
  %1710 = load i32, i32* %x_2, align 4
  %1711 = sdiv i32 %1710, 2
  store i32 %1711, i32* %x_2, align 4
  %1712 = load i32, i32* %y_3, align 4
  %1713 = sdiv i32 %1712, 2
  store i32 %1713, i32* %y_3, align 4
  %1714 = load i32, i32* %i_1, align 4
  %1715 = add i32 %1714, 1
  store i32 %1715, i32* %i_1, align 4
  br label %w_c246
w_n246:
  br label %if_n245
if_n245:
  %1716 = load i32, i32* %ans_0, align 4
  store i32 %1716, i32* %c_75, align 4
  %1717 = load i32, i32* %sum_76, align 4
  store i32 %1717, i32* %al_74, align 4
  br label %w_c237
w_n237:
  %1718 = load i32, i32* %al_74, align 4
  store i32 %1718, i32* %ans_0, align 4
  %1719 = load i32, i32* %ans_0, align 4
  store i32 %1719, i32* %mres_73, align 4
  br label %if_n236
if_n236:
  %al_77 = alloca i32, align 4
  %1720 = load i32, i32* %ml_71, align 4
  store i32 %1720, i32* %al_77, align 4
  %c_78 = alloca i32, align 4
  %1721 = load i32, i32* %ml_71, align 4
  store i32 %1721, i32* %c_78, align 4
  %sum_79 = alloca i32, align 4
  br label %w_c249
w_c249:
  %1722 = load i32, i32* %c_78, align 4
  %1723 = icmp ne i32 %1722, 0
  br i1 %1723, label %w_b249, label %w_n249
w_b249:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %1724 = load i32, i32* %al_77, align 4
  store i32 %1724, i32* %x_2, align 4
  %1725 = load i32, i32* %c_78, align 4
  store i32 %1725, i32* %y_3, align 4
  br label %w_c250
w_c250:
  %1726 = load i32, i32* %i_1, align 4
  %1727 = icmp slt i32 %1726, 16
  br i1 %1727, label %w_b250, label %w_n250
w_b250:
  %1728 = load i32, i32* %x_2, align 4
  %1729 = srem i32 %1728, 2
  %1730 = icmp ne i32 %1729, 0
  br i1 %1730, label %if_t251, label %if_f251
if_t251:
  %1731 = load i32, i32* %y_3, align 4
  %1732 = srem i32 %1731, 2
  %1733 = icmp eq i32 %1732, 0
  br i1 %1733, label %if_t252, label %if_n252
if_t252:
  %1734 = load i32, i32* %ans_0, align 4
  %1735 = load i32, i32* %i_1, align 4
  %1736 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1735
  %1737 = load i32, i32* %1736, align 4
  %1738 = mul i32 1, %1737
  %1739 = add i32 %1734, %1738
  store i32 %1739, i32* %ans_0, align 4
  br label %if_n252
if_n252:
  br label %if_n251
if_f251:
  %1740 = load i32, i32* %y_3, align 4
  %1741 = srem i32 %1740, 2
  %1742 = icmp ne i32 %1741, 0
  br i1 %1742, label %if_t253, label %if_n253
if_t253:
  %1743 = load i32, i32* %ans_0, align 4
  %1744 = load i32, i32* %i_1, align 4
  %1745 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1744
  %1746 = load i32, i32* %1745, align 4
  %1747 = mul i32 1, %1746
  %1748 = add i32 %1743, %1747
  store i32 %1748, i32* %ans_0, align 4
  br label %if_n253
if_n253:
  br label %if_n251
if_n251:
  %1749 = load i32, i32* %x_2, align 4
  %1750 = sdiv i32 %1749, 2
  store i32 %1750, i32* %x_2, align 4
  %1751 = load i32, i32* %y_3, align 4
  %1752 = sdiv i32 %1751, 2
  store i32 %1752, i32* %y_3, align 4
  %1753 = load i32, i32* %i_1, align 4
  %1754 = add i32 %1753, 1
  store i32 %1754, i32* %i_1, align 4
  br label %w_c250
w_n250:
  %1755 = load i32, i32* %ans_0, align 4
  store i32 %1755, i32* %sum_79, align 4
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %1756 = load i32, i32* %al_77, align 4
  store i32 %1756, i32* %x_2, align 4
  %1757 = load i32, i32* %c_78, align 4
  store i32 %1757, i32* %y_3, align 4
  br label %w_c254
w_c254:
  %1758 = load i32, i32* %i_1, align 4
  %1759 = icmp slt i32 %1758, 16
  br i1 %1759, label %w_b254, label %w_n254
w_b254:
  %1760 = load i32, i32* %x_2, align 4
  %1761 = srem i32 %1760, 2
  %1762 = icmp ne i32 %1761, 0
  br i1 %1762, label %and_next_256, label %if_n255
and_next_256:
  %1763 = load i32, i32* %y_3, align 4
  %1764 = srem i32 %1763, 2
  %1765 = icmp ne i32 %1764, 0
  br i1 %1765, label %if_t255, label %if_n255
if_t255:
  %1766 = load i32, i32* %ans_0, align 4
  %1767 = load i32, i32* %i_1, align 4
  %1768 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1767
  %1769 = load i32, i32* %1768, align 4
  %1770 = mul i32 1, %1769
  %1771 = add i32 %1766, %1770
  store i32 %1771, i32* %ans_0, align 4
  br label %if_n255
if_n255:
  %1772 = load i32, i32* %x_2, align 4
  %1773 = sdiv i32 %1772, 2
  store i32 %1773, i32* %x_2, align 4
  %1774 = load i32, i32* %y_3, align 4
  %1775 = sdiv i32 %1774, 2
  store i32 %1775, i32* %y_3, align 4
  %1776 = load i32, i32* %i_1, align 4
  %1777 = add i32 %1776, 1
  store i32 %1777, i32* %i_1, align 4
  br label %w_c254
w_n254:
  %1778 = load i32, i32* %ans_0, align 4
  store i32 %1778, i32* %c_78, align 4
  %1779 = icmp sgt i32 1, 15
  br i1 %1779, label %if_t257, label %if_f257
if_t257:
  store i32 0, i32* %ans_0, align 4
  br label %if_n257
if_f257:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %1780 = load i32, i32* %c_78, align 4
  %1781 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %1782 = load i32, i32* %1781, align 4
  %1783 = mul i32 %1780, %1782
  store i32 %1783, i32* %x_2, align 4
  store i32 65535, i32* %y_3, align 4
  br label %w_c258
w_c258:
  %1784 = load i32, i32* %i_1, align 4
  %1785 = icmp slt i32 %1784, 16
  br i1 %1785, label %w_b258, label %w_n258
w_b258:
  %1786 = load i32, i32* %x_2, align 4
  %1787 = srem i32 %1786, 2
  %1788 = icmp ne i32 %1787, 0
  br i1 %1788, label %and_next_260, label %if_n259
and_next_260:
  %1789 = load i32, i32* %y_3, align 4
  %1790 = srem i32 %1789, 2
  %1791 = icmp ne i32 %1790, 0
  br i1 %1791, label %if_t259, label %if_n259
if_t259:
  %1792 = load i32, i32* %ans_0, align 4
  %1793 = load i32, i32* %i_1, align 4
  %1794 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1793
  %1795 = load i32, i32* %1794, align 4
  %1796 = mul i32 1, %1795
  %1797 = add i32 %1792, %1796
  store i32 %1797, i32* %ans_0, align 4
  br label %if_n259
if_n259:
  %1798 = load i32, i32* %x_2, align 4
  %1799 = sdiv i32 %1798, 2
  store i32 %1799, i32* %x_2, align 4
  %1800 = load i32, i32* %y_3, align 4
  %1801 = sdiv i32 %1800, 2
  store i32 %1801, i32* %y_3, align 4
  %1802 = load i32, i32* %i_1, align 4
  %1803 = add i32 %1802, 1
  store i32 %1803, i32* %i_1, align 4
  br label %w_c258
w_n258:
  br label %if_n257
if_n257:
  %1804 = load i32, i32* %ans_0, align 4
  store i32 %1804, i32* %c_78, align 4
  %1805 = load i32, i32* %sum_79, align 4
  store i32 %1805, i32* %al_77, align 4
  br label %w_c249
w_n249:
  %1806 = load i32, i32* %al_77, align 4
  store i32 %1806, i32* %ans_0, align 4
  %1807 = load i32, i32* %ans_0, align 4
  store i32 %1807, i32* %ml_71, align 4
  %1808 = load i32, i32* %mr_72, align 4
  store i32 %1808, i32* %x_2, align 4
  store i32 1, i32* %y_3, align 4
  %1809 = load i32, i32* %y_3, align 4
  %1810 = icmp sge i32 %1809, 15
  br i1 %1810, label %if_t261, label %if_f261
if_t261:
  %1811 = load i32, i32* %x_2, align 4
  %1812 = icmp slt i32 %1811, 0
  br i1 %1812, label %if_t262, label %if_f262
if_t262:
  store i32 65535, i32* %ans_0, align 4
  br label %if_n262
if_f262:
  store i32 0, i32* %ans_0, align 4
  br label %if_n262
if_n262:
  br label %if_n261
if_f261:
  %1813 = load i32, i32* %y_3, align 4
  %1814 = icmp sgt i32 %1813, 0
  br i1 %1814, label %if_t263, label %if_f263
if_t263:
  %1815 = load i32, i32* %x_2, align 4
  %1816 = icmp sgt i32 %1815, 32767
  br i1 %1816, label %if_t264, label %if_f264
if_t264:
  %1817 = load i32, i32* %x_2, align 4
  %1818 = load i32, i32* %y_3, align 4
  %1819 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1818
  %1820 = load i32, i32* %1819, align 4
  %1821 = sdiv i32 %1817, %1820
  store i32 %1821, i32* %x_2, align 4
  %1822 = load i32, i32* %x_2, align 4
  %1823 = add i32 %1822, 65536
  %1824 = load i32, i32* %y_3, align 4
  %1825 = sub i32 15, %1824
  %1826 = add i32 %1825, 1
  %1827 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1826
  %1828 = load i32, i32* %1827, align 4
  %1829 = sub i32 %1823, %1828
  store i32 %1829, i32* %ans_0, align 4
  br label %if_n264
if_f264:
  %1830 = load i32, i32* %x_2, align 4
  %1831 = load i32, i32* %y_3, align 4
  %1832 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1831
  %1833 = load i32, i32* %1832, align 4
  %1834 = sdiv i32 %1830, %1833
  store i32 %1834, i32* %ans_0, align 4
  br label %if_n264
if_n264:
  br label %if_n263
if_f263:
  %1835 = load i32, i32* %x_2, align 4
  store i32 %1835, i32* %ans_0, align 4
  br label %if_n263
if_n263:
  br label %if_n261
if_n261:
  %1836 = load i32, i32* %ans_0, align 4
  store i32 %1836, i32* %mr_72, align 4
  br label %w_c232
w_n232:
  %1837 = load i32, i32* %mres_73, align 4
  store i32 %1837, i32* %ans_0, align 4
  %1838 = load i32, i32* %ans_0, align 4
  store i32 %1838, i32* %pres_70, align 4
  br label %if_n231
if_n231:
  %ml_80 = alloca i32, align 4
  %1839 = load i32, i32* %pl_68, align 4
  store i32 %1839, i32* %ml_80, align 4
  %mr_81 = alloca i32, align 4
  %1840 = load i32, i32* %pl_68, align 4
  store i32 %1840, i32* %mr_81, align 4
  %mres_82 = alloca i32, align 4
  store i32 0, i32* %mres_82, align 4
  br label %w_c265
w_c265:
  %1841 = load i32, i32* %mr_81, align 4
  %1842 = icmp ne i32 %1841, 0
  br i1 %1842, label %w_b265, label %w_n265
w_b265:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %1843 = load i32, i32* %mr_81, align 4
  store i32 %1843, i32* %x_2, align 4
  store i32 1, i32* %y_3, align 4
  br label %w_c266
w_c266:
  %1844 = load i32, i32* %i_1, align 4
  %1845 = icmp slt i32 %1844, 16
  br i1 %1845, label %w_b266, label %w_n266
w_b266:
  %1846 = load i32, i32* %x_2, align 4
  %1847 = srem i32 %1846, 2
  %1848 = icmp ne i32 %1847, 0
  br i1 %1848, label %and_next_268, label %if_n267
and_next_268:
  %1849 = load i32, i32* %y_3, align 4
  %1850 = srem i32 %1849, 2
  %1851 = icmp ne i32 %1850, 0
  br i1 %1851, label %if_t267, label %if_n267
if_t267:
  %1852 = load i32, i32* %ans_0, align 4
  %1853 = load i32, i32* %i_1, align 4
  %1854 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1853
  %1855 = load i32, i32* %1854, align 4
  %1856 = mul i32 1, %1855
  %1857 = add i32 %1852, %1856
  store i32 %1857, i32* %ans_0, align 4
  br label %if_n267
if_n267:
  %1858 = load i32, i32* %x_2, align 4
  %1859 = sdiv i32 %1858, 2
  store i32 %1859, i32* %x_2, align 4
  %1860 = load i32, i32* %y_3, align 4
  %1861 = sdiv i32 %1860, 2
  store i32 %1861, i32* %y_3, align 4
  %1862 = load i32, i32* %i_1, align 4
  %1863 = add i32 %1862, 1
  store i32 %1863, i32* %i_1, align 4
  br label %w_c266
w_n266:
  %1864 = load i32, i32* %ans_0, align 4
  %1865 = icmp ne i32 %1864, 0
  br i1 %1865, label %if_t269, label %if_n269
if_t269:
  %al_83 = alloca i32, align 4
  %1866 = load i32, i32* %mres_82, align 4
  store i32 %1866, i32* %al_83, align 4
  %c_84 = alloca i32, align 4
  %1867 = load i32, i32* %ml_80, align 4
  store i32 %1867, i32* %c_84, align 4
  %sum_85 = alloca i32, align 4
  br label %w_c270
w_c270:
  %1868 = load i32, i32* %c_84, align 4
  %1869 = icmp ne i32 %1868, 0
  br i1 %1869, label %w_b270, label %w_n270
w_b270:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %1870 = load i32, i32* %al_83, align 4
  store i32 %1870, i32* %x_2, align 4
  %1871 = load i32, i32* %c_84, align 4
  store i32 %1871, i32* %y_3, align 4
  br label %w_c271
w_c271:
  %1872 = load i32, i32* %i_1, align 4
  %1873 = icmp slt i32 %1872, 16
  br i1 %1873, label %w_b271, label %w_n271
w_b271:
  %1874 = load i32, i32* %x_2, align 4
  %1875 = srem i32 %1874, 2
  %1876 = icmp ne i32 %1875, 0
  br i1 %1876, label %if_t272, label %if_f272
if_t272:
  %1877 = load i32, i32* %y_3, align 4
  %1878 = srem i32 %1877, 2
  %1879 = icmp eq i32 %1878, 0
  br i1 %1879, label %if_t273, label %if_n273
if_t273:
  %1880 = load i32, i32* %ans_0, align 4
  %1881 = load i32, i32* %i_1, align 4
  %1882 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1881
  %1883 = load i32, i32* %1882, align 4
  %1884 = mul i32 1, %1883
  %1885 = add i32 %1880, %1884
  store i32 %1885, i32* %ans_0, align 4
  br label %if_n273
if_n273:
  br label %if_n272
if_f272:
  %1886 = load i32, i32* %y_3, align 4
  %1887 = srem i32 %1886, 2
  %1888 = icmp ne i32 %1887, 0
  br i1 %1888, label %if_t274, label %if_n274
if_t274:
  %1889 = load i32, i32* %ans_0, align 4
  %1890 = load i32, i32* %i_1, align 4
  %1891 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1890
  %1892 = load i32, i32* %1891, align 4
  %1893 = mul i32 1, %1892
  %1894 = add i32 %1889, %1893
  store i32 %1894, i32* %ans_0, align 4
  br label %if_n274
if_n274:
  br label %if_n272
if_n272:
  %1895 = load i32, i32* %x_2, align 4
  %1896 = sdiv i32 %1895, 2
  store i32 %1896, i32* %x_2, align 4
  %1897 = load i32, i32* %y_3, align 4
  %1898 = sdiv i32 %1897, 2
  store i32 %1898, i32* %y_3, align 4
  %1899 = load i32, i32* %i_1, align 4
  %1900 = add i32 %1899, 1
  store i32 %1900, i32* %i_1, align 4
  br label %w_c271
w_n271:
  %1901 = load i32, i32* %ans_0, align 4
  store i32 %1901, i32* %sum_85, align 4
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %1902 = load i32, i32* %al_83, align 4
  store i32 %1902, i32* %x_2, align 4
  %1903 = load i32, i32* %c_84, align 4
  store i32 %1903, i32* %y_3, align 4
  br label %w_c275
w_c275:
  %1904 = load i32, i32* %i_1, align 4
  %1905 = icmp slt i32 %1904, 16
  br i1 %1905, label %w_b275, label %w_n275
w_b275:
  %1906 = load i32, i32* %x_2, align 4
  %1907 = srem i32 %1906, 2
  %1908 = icmp ne i32 %1907, 0
  br i1 %1908, label %and_next_277, label %if_n276
and_next_277:
  %1909 = load i32, i32* %y_3, align 4
  %1910 = srem i32 %1909, 2
  %1911 = icmp ne i32 %1910, 0
  br i1 %1911, label %if_t276, label %if_n276
if_t276:
  %1912 = load i32, i32* %ans_0, align 4
  %1913 = load i32, i32* %i_1, align 4
  %1914 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1913
  %1915 = load i32, i32* %1914, align 4
  %1916 = mul i32 1, %1915
  %1917 = add i32 %1912, %1916
  store i32 %1917, i32* %ans_0, align 4
  br label %if_n276
if_n276:
  %1918 = load i32, i32* %x_2, align 4
  %1919 = sdiv i32 %1918, 2
  store i32 %1919, i32* %x_2, align 4
  %1920 = load i32, i32* %y_3, align 4
  %1921 = sdiv i32 %1920, 2
  store i32 %1921, i32* %y_3, align 4
  %1922 = load i32, i32* %i_1, align 4
  %1923 = add i32 %1922, 1
  store i32 %1923, i32* %i_1, align 4
  br label %w_c275
w_n275:
  %1924 = load i32, i32* %ans_0, align 4
  store i32 %1924, i32* %c_84, align 4
  %1925 = icmp sgt i32 1, 15
  br i1 %1925, label %if_t278, label %if_f278
if_t278:
  store i32 0, i32* %ans_0, align 4
  br label %if_n278
if_f278:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %1926 = load i32, i32* %c_84, align 4
  %1927 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %1928 = load i32, i32* %1927, align 4
  %1929 = mul i32 %1926, %1928
  store i32 %1929, i32* %x_2, align 4
  store i32 65535, i32* %y_3, align 4
  br label %w_c279
w_c279:
  %1930 = load i32, i32* %i_1, align 4
  %1931 = icmp slt i32 %1930, 16
  br i1 %1931, label %w_b279, label %w_n279
w_b279:
  %1932 = load i32, i32* %x_2, align 4
  %1933 = srem i32 %1932, 2
  %1934 = icmp ne i32 %1933, 0
  br i1 %1934, label %and_next_281, label %if_n280
and_next_281:
  %1935 = load i32, i32* %y_3, align 4
  %1936 = srem i32 %1935, 2
  %1937 = icmp ne i32 %1936, 0
  br i1 %1937, label %if_t280, label %if_n280
if_t280:
  %1938 = load i32, i32* %ans_0, align 4
  %1939 = load i32, i32* %i_1, align 4
  %1940 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1939
  %1941 = load i32, i32* %1940, align 4
  %1942 = mul i32 1, %1941
  %1943 = add i32 %1938, %1942
  store i32 %1943, i32* %ans_0, align 4
  br label %if_n280
if_n280:
  %1944 = load i32, i32* %x_2, align 4
  %1945 = sdiv i32 %1944, 2
  store i32 %1945, i32* %x_2, align 4
  %1946 = load i32, i32* %y_3, align 4
  %1947 = sdiv i32 %1946, 2
  store i32 %1947, i32* %y_3, align 4
  %1948 = load i32, i32* %i_1, align 4
  %1949 = add i32 %1948, 1
  store i32 %1949, i32* %i_1, align 4
  br label %w_c279
w_n279:
  br label %if_n278
if_n278:
  %1950 = load i32, i32* %ans_0, align 4
  store i32 %1950, i32* %c_84, align 4
  %1951 = load i32, i32* %sum_85, align 4
  store i32 %1951, i32* %al_83, align 4
  br label %w_c270
w_n270:
  %1952 = load i32, i32* %al_83, align 4
  store i32 %1952, i32* %ans_0, align 4
  %1953 = load i32, i32* %ans_0, align 4
  store i32 %1953, i32* %mres_82, align 4
  br label %if_n269
if_n269:
  %al_86 = alloca i32, align 4
  %1954 = load i32, i32* %ml_80, align 4
  store i32 %1954, i32* %al_86, align 4
  %c_87 = alloca i32, align 4
  %1955 = load i32, i32* %ml_80, align 4
  store i32 %1955, i32* %c_87, align 4
  %sum_88 = alloca i32, align 4
  br label %w_c282
w_c282:
  %1956 = load i32, i32* %c_87, align 4
  %1957 = icmp ne i32 %1956, 0
  br i1 %1957, label %w_b282, label %w_n282
w_b282:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %1958 = load i32, i32* %al_86, align 4
  store i32 %1958, i32* %x_2, align 4
  %1959 = load i32, i32* %c_87, align 4
  store i32 %1959, i32* %y_3, align 4
  br label %w_c283
w_c283:
  %1960 = load i32, i32* %i_1, align 4
  %1961 = icmp slt i32 %1960, 16
  br i1 %1961, label %w_b283, label %w_n283
w_b283:
  %1962 = load i32, i32* %x_2, align 4
  %1963 = srem i32 %1962, 2
  %1964 = icmp ne i32 %1963, 0
  br i1 %1964, label %if_t284, label %if_f284
if_t284:
  %1965 = load i32, i32* %y_3, align 4
  %1966 = srem i32 %1965, 2
  %1967 = icmp eq i32 %1966, 0
  br i1 %1967, label %if_t285, label %if_n285
if_t285:
  %1968 = load i32, i32* %ans_0, align 4
  %1969 = load i32, i32* %i_1, align 4
  %1970 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1969
  %1971 = load i32, i32* %1970, align 4
  %1972 = mul i32 1, %1971
  %1973 = add i32 %1968, %1972
  store i32 %1973, i32* %ans_0, align 4
  br label %if_n285
if_n285:
  br label %if_n284
if_f284:
  %1974 = load i32, i32* %y_3, align 4
  %1975 = srem i32 %1974, 2
  %1976 = icmp ne i32 %1975, 0
  br i1 %1976, label %if_t286, label %if_n286
if_t286:
  %1977 = load i32, i32* %ans_0, align 4
  %1978 = load i32, i32* %i_1, align 4
  %1979 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1978
  %1980 = load i32, i32* %1979, align 4
  %1981 = mul i32 1, %1980
  %1982 = add i32 %1977, %1981
  store i32 %1982, i32* %ans_0, align 4
  br label %if_n286
if_n286:
  br label %if_n284
if_n284:
  %1983 = load i32, i32* %x_2, align 4
  %1984 = sdiv i32 %1983, 2
  store i32 %1984, i32* %x_2, align 4
  %1985 = load i32, i32* %y_3, align 4
  %1986 = sdiv i32 %1985, 2
  store i32 %1986, i32* %y_3, align 4
  %1987 = load i32, i32* %i_1, align 4
  %1988 = add i32 %1987, 1
  store i32 %1988, i32* %i_1, align 4
  br label %w_c283
w_n283:
  %1989 = load i32, i32* %ans_0, align 4
  store i32 %1989, i32* %sum_88, align 4
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %1990 = load i32, i32* %al_86, align 4
  store i32 %1990, i32* %x_2, align 4
  %1991 = load i32, i32* %c_87, align 4
  store i32 %1991, i32* %y_3, align 4
  br label %w_c287
w_c287:
  %1992 = load i32, i32* %i_1, align 4
  %1993 = icmp slt i32 %1992, 16
  br i1 %1993, label %w_b287, label %w_n287
w_b287:
  %1994 = load i32, i32* %x_2, align 4
  %1995 = srem i32 %1994, 2
  %1996 = icmp ne i32 %1995, 0
  br i1 %1996, label %and_next_289, label %if_n288
and_next_289:
  %1997 = load i32, i32* %y_3, align 4
  %1998 = srem i32 %1997, 2
  %1999 = icmp ne i32 %1998, 0
  br i1 %1999, label %if_t288, label %if_n288
if_t288:
  %2000 = load i32, i32* %ans_0, align 4
  %2001 = load i32, i32* %i_1, align 4
  %2002 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2001
  %2003 = load i32, i32* %2002, align 4
  %2004 = mul i32 1, %2003
  %2005 = add i32 %2000, %2004
  store i32 %2005, i32* %ans_0, align 4
  br label %if_n288
if_n288:
  %2006 = load i32, i32* %x_2, align 4
  %2007 = sdiv i32 %2006, 2
  store i32 %2007, i32* %x_2, align 4
  %2008 = load i32, i32* %y_3, align 4
  %2009 = sdiv i32 %2008, 2
  store i32 %2009, i32* %y_3, align 4
  %2010 = load i32, i32* %i_1, align 4
  %2011 = add i32 %2010, 1
  store i32 %2011, i32* %i_1, align 4
  br label %w_c287
w_n287:
  %2012 = load i32, i32* %ans_0, align 4
  store i32 %2012, i32* %c_87, align 4
  %2013 = icmp sgt i32 1, 15
  br i1 %2013, label %if_t290, label %if_f290
if_t290:
  store i32 0, i32* %ans_0, align 4
  br label %if_n290
if_f290:
  store i32 0, i32* %ans_0, align 4
  store i32 0, i32* %i_1, align 4
  %2014 = load i32, i32* %c_87, align 4
  %2015 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %2016 = load i32, i32* %2015, align 4
  %2017 = mul i32 %2014, %2016
  store i32 %2017, i32* %x_2, align 4
  store i32 65535, i32* %y_3, align 4
  br label %w_c291
w_c291:
  %2018 = load i32, i32* %i_1, align 4
  %2019 = icmp slt i32 %2018, 16
  br i1 %2019, label %w_b291, label %w_n291
w_b291:
  %2020 = load i32, i32* %x_2, align 4
  %2021 = srem i32 %2020, 2
  %2022 = icmp ne i32 %2021, 0
  br i1 %2022, label %and_next_293, label %if_n292
and_next_293:
  %2023 = load i32, i32* %y_3, align 4
  %2024 = srem i32 %2023, 2
  %2025 = icmp ne i32 %2024, 0
  br i1 %2025, label %if_t292, label %if_n292
if_t292:
  %2026 = load i32, i32* %ans_0, align 4
  %2027 = load i32, i32* %i_1, align 4
  %2028 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2027
  %2029 = load i32, i32* %2028, align 4
  %2030 = mul i32 1, %2029
  %2031 = add i32 %2026, %2030
  store i32 %2031, i32* %ans_0, align 4
  br label %if_n292
if_n292:
  %2032 = load i32, i32* %x_2, align 4
  %2033 = sdiv i32 %2032, 2
  store i32 %2033, i32* %x_2, align 4
  %2034 = load i32, i32* %y_3, align 4
  %2035 = sdiv i32 %2034, 2
  store i32 %2035, i32* %y_3, align 4
  %2036 = load i32, i32* %i_1, align 4
  %2037 = add i32 %2036, 1
  store i32 %2037, i32* %i_1, align 4
  br label %w_c291
w_n291:
  br label %if_n290
if_n290:
  %2038 = load i32, i32* %ans_0, align 4
  store i32 %2038, i32* %c_87, align 4
  %2039 = load i32, i32* %sum_88, align 4
  store i32 %2039, i32* %al_86, align 4
  br label %w_c282
w_n282:
  %2040 = load i32, i32* %al_86, align 4
  store i32 %2040, i32* %ans_0, align 4
  %2041 = load i32, i32* %ans_0, align 4
  store i32 %2041, i32* %ml_80, align 4
  %2042 = load i32, i32* %mr_81, align 4
  store i32 %2042, i32* %x_2, align 4
  store i32 1, i32* %y_3, align 4
  %2043 = load i32, i32* %y_3, align 4
  %2044 = icmp sge i32 %2043, 15
  br i1 %2044, label %if_t294, label %if_f294
if_t294:
  %2045 = load i32, i32* %x_2, align 4
  %2046 = icmp slt i32 %2045, 0
  br i1 %2046, label %if_t295, label %if_f295
if_t295:
  store i32 65535, i32* %ans_0, align 4
  br label %if_n295
if_f295:
  store i32 0, i32* %ans_0, align 4
  br label %if_n295
if_n295:
  br label %if_n294
if_f294:
  %2047 = load i32, i32* %y_3, align 4
  %2048 = icmp sgt i32 %2047, 0
  br i1 %2048, label %if_t296, label %if_f296
if_t296:
  %2049 = load i32, i32* %x_2, align 4
  %2050 = icmp sgt i32 %2049, 32767
  br i1 %2050, label %if_t297, label %if_f297
if_t297:
  %2051 = load i32, i32* %x_2, align 4
  %2052 = load i32, i32* %y_3, align 4
  %2053 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2052
  %2054 = load i32, i32* %2053, align 4
  %2055 = sdiv i32 %2051, %2054
  store i32 %2055, i32* %x_2, align 4
  %2056 = load i32, i32* %x_2, align 4
  %2057 = add i32 %2056, 65536
  %2058 = load i32, i32* %y_3, align 4
  %2059 = sub i32 15, %2058
  %2060 = add i32 %2059, 1
  %2061 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2060
  %2062 = load i32, i32* %2061, align 4
  %2063 = sub i32 %2057, %2062
  store i32 %2063, i32* %ans_0, align 4
  br label %if_n297
if_f297:
  %2064 = load i32, i32* %x_2, align 4
  %2065 = load i32, i32* %y_3, align 4
  %2066 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2065
  %2067 = load i32, i32* %2066, align 4
  %2068 = sdiv i32 %2064, %2067
  store i32 %2068, i32* %ans_0, align 4
  br label %if_n297
if_n297:
  br label %if_n296
if_f296:
  %2069 = load i32, i32* %x_2, align 4
  store i32 %2069, i32* %ans_0, align 4
  br label %if_n296
if_n296:
  br label %if_n294
if_n294:
  %2070 = load i32, i32* %ans_0, align 4
  store i32 %2070, i32* %mr_81, align 4
  br label %w_c265
w_n265:
  %2071 = load i32, i32* %mres_82, align 4
  store i32 %2071, i32* %ans_0, align 4
  %2072 = load i32, i32* %ans_0, align 4
  store i32 %2072, i32* %pl_68, align 4
  %2073 = load i32, i32* %pr_69, align 4
  store i32 %2073, i32* %x_2, align 4
  store i32 1, i32* %y_3, align 4
  %2074 = load i32, i32* %y_3, align 4
  %2075 = icmp sge i32 %2074, 15
  br i1 %2075, label %if_t298, label %if_f298
if_t298:
  %2076 = load i32, i32* %x_2, align 4
  %2077 = icmp slt i32 %2076, 0
  br i1 %2077, label %if_t299, label %if_f299
if_t299:
  store i32 65535, i32* %ans_0, align 4
  br label %if_n299
if_f299:
  store i32 0, i32* %ans_0, align 4
  br label %if_n299
if_n299:
  br label %if_n298
if_f298:
  %2078 = load i32, i32* %y_3, align 4
  %2079 = icmp sgt i32 %2078, 0
  br i1 %2079, label %if_t300, label %if_f300
if_t300:
  %2080 = load i32, i32* %x_2, align 4
  %2081 = icmp sgt i32 %2080, 32767
  br i1 %2081, label %if_t301, label %if_f301
if_t301:
  %2082 = load i32, i32* %x_2, align 4
  %2083 = load i32, i32* %y_3, align 4
  %2084 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2083
  %2085 = load i32, i32* %2084, align 4
  %2086 = sdiv i32 %2082, %2085
  store i32 %2086, i32* %x_2, align 4
  %2087 = load i32, i32* %x_2, align 4
  %2088 = add i32 %2087, 65536
  %2089 = load i32, i32* %y_3, align 4
  %2090 = sub i32 15, %2089
  %2091 = add i32 %2090, 1
  %2092 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2091
  %2093 = load i32, i32* %2092, align 4
  %2094 = sub i32 %2088, %2093
  store i32 %2094, i32* %ans_0, align 4
  br label %if_n301
if_f301:
  %2095 = load i32, i32* %x_2, align 4
  %2096 = load i32, i32* %y_3, align 4
  %2097 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2096
  %2098 = load i32, i32* %2097, align 4
  %2099 = sdiv i32 %2095, %2098
  store i32 %2099, i32* %ans_0, align 4
  br label %if_n301
if_n301:
  br label %if_n300
if_f300:
  %2100 = load i32, i32* %x_2, align 4
  store i32 %2100, i32* %ans_0, align 4
  br label %if_n300
if_n300:
  br label %if_n298
if_n298:
  %2101 = load i32, i32* %ans_0, align 4
  store i32 %2101, i32* %pr_69, align 4
  br label %w_c227
w_n227:
  %2102 = load i32, i32* %pres_70, align 4
  store i32 %2102, i32* %ans_0, align 4
  %2103 = load i32, i32* %cur_4, align 4
  %2104 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2103
  %2105 = load i32, i32* %2104, align 4
  %2106 = load i32, i32* %ans_0, align 4
  %2107 = icmp ne i32 %2105, %2106
  br i1 %2107, label %if_t302, label %if_n302
if_t302:
  ret i32 1
if_n302:
  %2108 = load i32, i32* %cur_4, align 4
  %2109 = add i32 %2108, 1
  store i32 %2109, i32* %cur_4, align 4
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

