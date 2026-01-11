; ModuleID = 'moudle'
source_filename = "moudle"

@SHIFT_TABLE = global [16 x i32] [i32 1, i32 2, i32 4, i32 8, i32 16, i32 32, i32 64, i32 128, i32 256, i32 512, i32 1024, i32 2048, i32 4096, i32 8192, i32 16384, i32 32768], align 4

define i32 @long_func() {
entry:
  %ans = alloca i32, align 4
  %i = alloca i32, align 4
  %x = alloca i32, align 4
  %y = alloca i32, align 4
  %cur = alloca i32, align 4
  %pl = alloca i32, align 4
  store i32 2, i32* %pl, align 4
  %pr = alloca i32, align 4
  store i32 0, i32* %pr, align 4
  %pres = alloca i32, align 4
  store i32 1, i32* %pres, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %pr, align 4
  %1 = icmp sgt i32 %0, 0
  br i1 %1, label %w_b0, label %w_n0
w_b0:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %2 = load i32, i32* %pr, align 4
  store i32 %2, i32* %x, align 4
  store i32 1, i32* %y, align 4
  br label %w_c1
w_c1:
  %3 = load i32, i32* %i, align 4
  %4 = icmp slt i32 %3, 16
  br i1 %4, label %w_b1, label %w_n1
w_b1:
  %5 = load i32, i32* %x, align 4
  %6 = srem i32 %5, 2
  %7 = load i32, i32* %y, align 4
  %8 = srem i32 %7, 2
  %9 = icmp ne i32 %6, 0
  %10 = icmp ne i32 %8, 0
  %11 = and i1 %9, %10
  br i1 %11, label %if_t2, label %if_n2
if_t2:
  %12 = load i32, i32* %ans, align 4
  %13 = load i32, i32* %i, align 4
  %14 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %13
  %15 = load i32, i32* %14, align 4
  %16 = mul i32 1, %15
  %17 = add i32 %12, %16
  store i32 %17, i32* %ans, align 4
  br label %if_n2
if_n2:
  %18 = load i32, i32* %x, align 4
  %19 = sdiv i32 %18, 2
  store i32 %19, i32* %x, align 4
  %20 = load i32, i32* %y, align 4
  %21 = sdiv i32 %20, 2
  store i32 %21, i32* %y, align 4
  %22 = load i32, i32* %i, align 4
  %23 = add i32 %22, 1
  store i32 %23, i32* %i, align 4
  br label %w_c1
w_n1:
  %24 = load i32, i32* %ans, align 4
  %25 = icmp ne i32 %24, 0
  br i1 %25, label %if_t3, label %if_n3
if_t3:
  %ml = alloca i32, align 4
  %26 = load i32, i32* %pres, align 4
  store i32 %26, i32* %ml, align 4
  %mr = alloca i32, align 4
  %27 = load i32, i32* %pl, align 4
  store i32 %27, i32* %mr, align 4
  %mres = alloca i32, align 4
  store i32 0, i32* %mres, align 4
  br label %w_c4
w_c4:
  %28 = load i32, i32* %mr, align 4
  %29 = icmp ne i32 %28, 0
  br i1 %29, label %w_b4, label %w_n4
w_b4:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %30 = load i32, i32* %mr, align 4
  store i32 %30, i32* %x, align 4
  store i32 1, i32* %y, align 4
  br label %w_c5
w_c5:
  %31 = load i32, i32* %i, align 4
  %32 = icmp slt i32 %31, 16
  br i1 %32, label %w_b5, label %w_n5
w_b5:
  %33 = load i32, i32* %x, align 4
  %34 = srem i32 %33, 2
  %35 = load i32, i32* %y, align 4
  %36 = srem i32 %35, 2
  %37 = icmp ne i32 %34, 0
  %38 = icmp ne i32 %36, 0
  %39 = and i1 %37, %38
  br i1 %39, label %if_t6, label %if_n6
if_t6:
  %40 = load i32, i32* %ans, align 4
  %41 = load i32, i32* %i, align 4
  %42 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %41
  %43 = load i32, i32* %42, align 4
  %44 = mul i32 1, %43
  %45 = add i32 %40, %44
  store i32 %45, i32* %ans, align 4
  br label %if_n6
if_n6:
  %46 = load i32, i32* %x, align 4
  %47 = sdiv i32 %46, 2
  store i32 %47, i32* %x, align 4
  %48 = load i32, i32* %y, align 4
  %49 = sdiv i32 %48, 2
  store i32 %49, i32* %y, align 4
  %50 = load i32, i32* %i, align 4
  %51 = add i32 %50, 1
  store i32 %51, i32* %i, align 4
  br label %w_c5
w_n5:
  %52 = load i32, i32* %ans, align 4
  %53 = icmp ne i32 %52, 0
  br i1 %53, label %if_t7, label %if_n7
if_t7:
  %al = alloca i32, align 4
  %54 = load i32, i32* %mres, align 4
  store i32 %54, i32* %al, align 4
  %c = alloca i32, align 4
  %55 = load i32, i32* %ml, align 4
  store i32 %55, i32* %c, align 4
  %sum = alloca i32, align 4
  br label %w_c8
w_c8:
  %56 = load i32, i32* %c, align 4
  %57 = icmp ne i32 %56, 0
  br i1 %57, label %w_b8, label %w_n8
w_b8:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %58 = load i32, i32* %al, align 4
  store i32 %58, i32* %x, align 4
  %59 = load i32, i32* %c, align 4
  store i32 %59, i32* %y, align 4
  br label %w_c9
w_c9:
  %60 = load i32, i32* %i, align 4
  %61 = icmp slt i32 %60, 16
  br i1 %61, label %w_b9, label %w_n9
w_b9:
  %62 = load i32, i32* %x, align 4
  %63 = srem i32 %62, 2
  %64 = icmp ne i32 %63, 0
  br i1 %64, label %if_t10, label %if_f10
if_t10:
  %65 = load i32, i32* %y, align 4
  %66 = srem i32 %65, 2
  %67 = icmp eq i32 %66, 0
  br i1 %67, label %if_t11, label %if_n11
if_t11:
  %68 = load i32, i32* %ans, align 4
  %69 = load i32, i32* %i, align 4
  %70 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %69
  %71 = load i32, i32* %70, align 4
  %72 = mul i32 1, %71
  %73 = add i32 %68, %72
  store i32 %73, i32* %ans, align 4
  br label %if_n11
if_n11:
  br label %if_n10
if_f10:
  %74 = load i32, i32* %y, align 4
  %75 = srem i32 %74, 2
  %76 = icmp ne i32 %75, 0
  br i1 %76, label %if_t12, label %if_n12
if_t12:
  %77 = load i32, i32* %ans, align 4
  %78 = load i32, i32* %i, align 4
  %79 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %78
  %80 = load i32, i32* %79, align 4
  %81 = mul i32 1, %80
  %82 = add i32 %77, %81
  store i32 %82, i32* %ans, align 4
  br label %if_n12
if_n12:
  br label %if_n10
if_n10:
  %83 = load i32, i32* %x, align 4
  %84 = sdiv i32 %83, 2
  store i32 %84, i32* %x, align 4
  %85 = load i32, i32* %y, align 4
  %86 = sdiv i32 %85, 2
  store i32 %86, i32* %y, align 4
  %87 = load i32, i32* %i, align 4
  %88 = add i32 %87, 1
  store i32 %88, i32* %i, align 4
  br label %w_c9
w_n9:
  %89 = load i32, i32* %ans, align 4
  store i32 %89, i32* %sum, align 4
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %90 = load i32, i32* %al, align 4
  store i32 %90, i32* %x, align 4
  %91 = load i32, i32* %c, align 4
  store i32 %91, i32* %y, align 4
  br label %w_c13
w_c13:
  %92 = load i32, i32* %i, align 4
  %93 = icmp slt i32 %92, 16
  br i1 %93, label %w_b13, label %w_n13
w_b13:
  %94 = load i32, i32* %x, align 4
  %95 = srem i32 %94, 2
  %96 = load i32, i32* %y, align 4
  %97 = srem i32 %96, 2
  %98 = icmp ne i32 %95, 0
  %99 = icmp ne i32 %97, 0
  %100 = and i1 %98, %99
  br i1 %100, label %if_t14, label %if_n14
if_t14:
  %101 = load i32, i32* %ans, align 4
  %102 = load i32, i32* %i, align 4
  %103 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %102
  %104 = load i32, i32* %103, align 4
  %105 = mul i32 1, %104
  %106 = add i32 %101, %105
  store i32 %106, i32* %ans, align 4
  br label %if_n14
if_n14:
  %107 = load i32, i32* %x, align 4
  %108 = sdiv i32 %107, 2
  store i32 %108, i32* %x, align 4
  %109 = load i32, i32* %y, align 4
  %110 = sdiv i32 %109, 2
  store i32 %110, i32* %y, align 4
  %111 = load i32, i32* %i, align 4
  %112 = add i32 %111, 1
  store i32 %112, i32* %i, align 4
  br label %w_c13
w_n13:
  %113 = load i32, i32* %ans, align 4
  store i32 %113, i32* %c, align 4
  %114 = icmp sgt i32 1, 15
  br i1 %114, label %if_t15, label %if_f15
if_t15:
  store i32 0, i32* %ans, align 4
  br label %if_n15
if_f15:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %115 = load i32, i32* %c, align 4
  %116 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %117 = load i32, i32* %116, align 4
  %118 = mul i32 %115, %117
  store i32 %118, i32* %x, align 4
  store i32 65535, i32* %y, align 4
  br label %w_c16
w_c16:
  %119 = load i32, i32* %i, align 4
  %120 = icmp slt i32 %119, 16
  br i1 %120, label %w_b16, label %w_n16
w_b16:
  %121 = load i32, i32* %x, align 4
  %122 = srem i32 %121, 2
  %123 = load i32, i32* %y, align 4
  %124 = srem i32 %123, 2
  %125 = icmp ne i32 %122, 0
  %126 = icmp ne i32 %124, 0
  %127 = and i1 %125, %126
  br i1 %127, label %if_t17, label %if_n17
if_t17:
  %128 = load i32, i32* %ans, align 4
  %129 = load i32, i32* %i, align 4
  %130 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %129
  %131 = load i32, i32* %130, align 4
  %132 = mul i32 1, %131
  %133 = add i32 %128, %132
  store i32 %133, i32* %ans, align 4
  br label %if_n17
if_n17:
  %134 = load i32, i32* %x, align 4
  %135 = sdiv i32 %134, 2
  store i32 %135, i32* %x, align 4
  %136 = load i32, i32* %y, align 4
  %137 = sdiv i32 %136, 2
  store i32 %137, i32* %y, align 4
  %138 = load i32, i32* %i, align 4
  %139 = add i32 %138, 1
  store i32 %139, i32* %i, align 4
  br label %w_c16
w_n16:
  br label %if_n15
if_n15:
  %140 = load i32, i32* %ans, align 4
  store i32 %140, i32* %c, align 4
  %141 = load i32, i32* %sum, align 4
  store i32 %141, i32* %al, align 4
  br label %w_c8
w_n8:
  %142 = load i32, i32* %al, align 4
  store i32 %142, i32* %ans, align 4
  %143 = load i32, i32* %ans, align 4
  store i32 %143, i32* %mres, align 4
  br label %if_n7
if_n7:
  %al = alloca i32, align 4
  %144 = load i32, i32* %ml, align 4
  store i32 %144, i32* %al, align 4
  %c = alloca i32, align 4
  %145 = load i32, i32* %ml, align 4
  store i32 %145, i32* %c, align 4
  %sum = alloca i32, align 4
  br label %w_c18
w_c18:
  %146 = load i32, i32* %c, align 4
  %147 = icmp ne i32 %146, 0
  br i1 %147, label %w_b18, label %w_n18
w_b18:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %148 = load i32, i32* %al, align 4
  store i32 %148, i32* %x, align 4
  %149 = load i32, i32* %c, align 4
  store i32 %149, i32* %y, align 4
  br label %w_c19
w_c19:
  %150 = load i32, i32* %i, align 4
  %151 = icmp slt i32 %150, 16
  br i1 %151, label %w_b19, label %w_n19
w_b19:
  %152 = load i32, i32* %x, align 4
  %153 = srem i32 %152, 2
  %154 = icmp ne i32 %153, 0
  br i1 %154, label %if_t20, label %if_f20
if_t20:
  %155 = load i32, i32* %y, align 4
  %156 = srem i32 %155, 2
  %157 = icmp eq i32 %156, 0
  br i1 %157, label %if_t21, label %if_n21
if_t21:
  %158 = load i32, i32* %ans, align 4
  %159 = load i32, i32* %i, align 4
  %160 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %159
  %161 = load i32, i32* %160, align 4
  %162 = mul i32 1, %161
  %163 = add i32 %158, %162
  store i32 %163, i32* %ans, align 4
  br label %if_n21
if_n21:
  br label %if_n20
if_f20:
  %164 = load i32, i32* %y, align 4
  %165 = srem i32 %164, 2
  %166 = icmp ne i32 %165, 0
  br i1 %166, label %if_t22, label %if_n22
if_t22:
  %167 = load i32, i32* %ans, align 4
  %168 = load i32, i32* %i, align 4
  %169 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %168
  %170 = load i32, i32* %169, align 4
  %171 = mul i32 1, %170
  %172 = add i32 %167, %171
  store i32 %172, i32* %ans, align 4
  br label %if_n22
if_n22:
  br label %if_n20
if_n20:
  %173 = load i32, i32* %x, align 4
  %174 = sdiv i32 %173, 2
  store i32 %174, i32* %x, align 4
  %175 = load i32, i32* %y, align 4
  %176 = sdiv i32 %175, 2
  store i32 %176, i32* %y, align 4
  %177 = load i32, i32* %i, align 4
  %178 = add i32 %177, 1
  store i32 %178, i32* %i, align 4
  br label %w_c19
w_n19:
  %179 = load i32, i32* %ans, align 4
  store i32 %179, i32* %sum, align 4
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %180 = load i32, i32* %al, align 4
  store i32 %180, i32* %x, align 4
  %181 = load i32, i32* %c, align 4
  store i32 %181, i32* %y, align 4
  br label %w_c23
w_c23:
  %182 = load i32, i32* %i, align 4
  %183 = icmp slt i32 %182, 16
  br i1 %183, label %w_b23, label %w_n23
w_b23:
  %184 = load i32, i32* %x, align 4
  %185 = srem i32 %184, 2
  %186 = load i32, i32* %y, align 4
  %187 = srem i32 %186, 2
  %188 = icmp ne i32 %185, 0
  %189 = icmp ne i32 %187, 0
  %190 = and i1 %188, %189
  br i1 %190, label %if_t24, label %if_n24
if_t24:
  %191 = load i32, i32* %ans, align 4
  %192 = load i32, i32* %i, align 4
  %193 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %192
  %194 = load i32, i32* %193, align 4
  %195 = mul i32 1, %194
  %196 = add i32 %191, %195
  store i32 %196, i32* %ans, align 4
  br label %if_n24
if_n24:
  %197 = load i32, i32* %x, align 4
  %198 = sdiv i32 %197, 2
  store i32 %198, i32* %x, align 4
  %199 = load i32, i32* %y, align 4
  %200 = sdiv i32 %199, 2
  store i32 %200, i32* %y, align 4
  %201 = load i32, i32* %i, align 4
  %202 = add i32 %201, 1
  store i32 %202, i32* %i, align 4
  br label %w_c23
w_n23:
  %203 = load i32, i32* %ans, align 4
  store i32 %203, i32* %c, align 4
  %204 = icmp sgt i32 1, 15
  br i1 %204, label %if_t25, label %if_f25
if_t25:
  store i32 0, i32* %ans, align 4
  br label %if_n25
if_f25:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %205 = load i32, i32* %c, align 4
  %206 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %207 = load i32, i32* %206, align 4
  %208 = mul i32 %205, %207
  store i32 %208, i32* %x, align 4
  store i32 65535, i32* %y, align 4
  br label %w_c26
w_c26:
  %209 = load i32, i32* %i, align 4
  %210 = icmp slt i32 %209, 16
  br i1 %210, label %w_b26, label %w_n26
w_b26:
  %211 = load i32, i32* %x, align 4
  %212 = srem i32 %211, 2
  %213 = load i32, i32* %y, align 4
  %214 = srem i32 %213, 2
  %215 = icmp ne i32 %212, 0
  %216 = icmp ne i32 %214, 0
  %217 = and i1 %215, %216
  br i1 %217, label %if_t27, label %if_n27
if_t27:
  %218 = load i32, i32* %ans, align 4
  %219 = load i32, i32* %i, align 4
  %220 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %219
  %221 = load i32, i32* %220, align 4
  %222 = mul i32 1, %221
  %223 = add i32 %218, %222
  store i32 %223, i32* %ans, align 4
  br label %if_n27
if_n27:
  %224 = load i32, i32* %x, align 4
  %225 = sdiv i32 %224, 2
  store i32 %225, i32* %x, align 4
  %226 = load i32, i32* %y, align 4
  %227 = sdiv i32 %226, 2
  store i32 %227, i32* %y, align 4
  %228 = load i32, i32* %i, align 4
  %229 = add i32 %228, 1
  store i32 %229, i32* %i, align 4
  br label %w_c26
w_n26:
  br label %if_n25
if_n25:
  %230 = load i32, i32* %ans, align 4
  store i32 %230, i32* %c, align 4
  %231 = load i32, i32* %sum, align 4
  store i32 %231, i32* %al, align 4
  br label %w_c18
w_n18:
  %232 = load i32, i32* %al, align 4
  store i32 %232, i32* %ans, align 4
  %233 = load i32, i32* %ans, align 4
  store i32 %233, i32* %ml, align 4
  %234 = load i32, i32* %mr, align 4
  store i32 %234, i32* %x, align 4
  store i32 1, i32* %y, align 4
  %235 = load i32, i32* %y, align 4
  %236 = icmp sge i32 %235, 15
  br i1 %236, label %if_t28, label %if_f28
if_t28:
  %237 = load i32, i32* %x, align 4
  %238 = icmp slt i32 %237, 0
  br i1 %238, label %if_t29, label %if_f29
if_t29:
  store i32 65535, i32* %ans, align 4
  br label %if_n29
if_f29:
  store i32 0, i32* %ans, align 4
  br label %if_n29
if_n29:
  br label %if_n28
if_f28:
  %239 = load i32, i32* %y, align 4
  %240 = icmp sgt i32 %239, 0
  br i1 %240, label %if_t30, label %if_f30
if_t30:
  %241 = load i32, i32* %x, align 4
  %242 = icmp sgt i32 %241, 32767
  br i1 %242, label %if_t31, label %if_f31
if_t31:
  %243 = load i32, i32* %x, align 4
  %244 = load i32, i32* %y, align 4
  %245 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %244
  %246 = load i32, i32* %245, align 4
  %247 = sdiv i32 %243, %246
  store i32 %247, i32* %x, align 4
  %248 = load i32, i32* %x, align 4
  %249 = add i32 %248, 65536
  %250 = load i32, i32* %y, align 4
  %251 = sub i32 15, %250
  %252 = add i32 %251, 1
  %253 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %252
  %254 = load i32, i32* %253, align 4
  %255 = sub i32 %249, %254
  store i32 %255, i32* %ans, align 4
  br label %if_n31
if_f31:
  %256 = load i32, i32* %x, align 4
  %257 = load i32, i32* %y, align 4
  %258 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %257
  %259 = load i32, i32* %258, align 4
  %260 = sdiv i32 %256, %259
  store i32 %260, i32* %ans, align 4
  br label %if_n31
if_n31:
  br label %if_n30
if_f30:
  %261 = load i32, i32* %x, align 4
  store i32 %261, i32* %ans, align 4
  br label %if_n30
if_n30:
  br label %if_n28
if_n28:
  %262 = load i32, i32* %ans, align 4
  store i32 %262, i32* %mr, align 4
  br label %w_c4
w_n4:
  %263 = load i32, i32* %mres, align 4
  store i32 %263, i32* %ans, align 4
  %264 = load i32, i32* %ans, align 4
  store i32 %264, i32* %pres, align 4
  br label %if_n3
if_n3:
  %ml = alloca i32, align 4
  %265 = load i32, i32* %pl, align 4
  store i32 %265, i32* %ml, align 4
  %mr = alloca i32, align 4
  %266 = load i32, i32* %pl, align 4
  store i32 %266, i32* %mr, align 4
  %mres = alloca i32, align 4
  store i32 0, i32* %mres, align 4
  br label %w_c32
w_c32:
  %267 = load i32, i32* %mr, align 4
  %268 = icmp ne i32 %267, 0
  br i1 %268, label %w_b32, label %w_n32
w_b32:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %269 = load i32, i32* %mr, align 4
  store i32 %269, i32* %x, align 4
  store i32 1, i32* %y, align 4
  br label %w_c33
w_c33:
  %270 = load i32, i32* %i, align 4
  %271 = icmp slt i32 %270, 16
  br i1 %271, label %w_b33, label %w_n33
w_b33:
  %272 = load i32, i32* %x, align 4
  %273 = srem i32 %272, 2
  %274 = load i32, i32* %y, align 4
  %275 = srem i32 %274, 2
  %276 = icmp ne i32 %273, 0
  %277 = icmp ne i32 %275, 0
  %278 = and i1 %276, %277
  br i1 %278, label %if_t34, label %if_n34
if_t34:
  %279 = load i32, i32* %ans, align 4
  %280 = load i32, i32* %i, align 4
  %281 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %280
  %282 = load i32, i32* %281, align 4
  %283 = mul i32 1, %282
  %284 = add i32 %279, %283
  store i32 %284, i32* %ans, align 4
  br label %if_n34
if_n34:
  %285 = load i32, i32* %x, align 4
  %286 = sdiv i32 %285, 2
  store i32 %286, i32* %x, align 4
  %287 = load i32, i32* %y, align 4
  %288 = sdiv i32 %287, 2
  store i32 %288, i32* %y, align 4
  %289 = load i32, i32* %i, align 4
  %290 = add i32 %289, 1
  store i32 %290, i32* %i, align 4
  br label %w_c33
w_n33:
  %291 = load i32, i32* %ans, align 4
  %292 = icmp ne i32 %291, 0
  br i1 %292, label %if_t35, label %if_n35
if_t35:
  %al = alloca i32, align 4
  %293 = load i32, i32* %mres, align 4
  store i32 %293, i32* %al, align 4
  %c = alloca i32, align 4
  %294 = load i32, i32* %ml, align 4
  store i32 %294, i32* %c, align 4
  %sum = alloca i32, align 4
  br label %w_c36
w_c36:
  %295 = load i32, i32* %c, align 4
  %296 = icmp ne i32 %295, 0
  br i1 %296, label %w_b36, label %w_n36
w_b36:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %297 = load i32, i32* %al, align 4
  store i32 %297, i32* %x, align 4
  %298 = load i32, i32* %c, align 4
  store i32 %298, i32* %y, align 4
  br label %w_c37
w_c37:
  %299 = load i32, i32* %i, align 4
  %300 = icmp slt i32 %299, 16
  br i1 %300, label %w_b37, label %w_n37
w_b37:
  %301 = load i32, i32* %x, align 4
  %302 = srem i32 %301, 2
  %303 = icmp ne i32 %302, 0
  br i1 %303, label %if_t38, label %if_f38
if_t38:
  %304 = load i32, i32* %y, align 4
  %305 = srem i32 %304, 2
  %306 = icmp eq i32 %305, 0
  br i1 %306, label %if_t39, label %if_n39
if_t39:
  %307 = load i32, i32* %ans, align 4
  %308 = load i32, i32* %i, align 4
  %309 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %308
  %310 = load i32, i32* %309, align 4
  %311 = mul i32 1, %310
  %312 = add i32 %307, %311
  store i32 %312, i32* %ans, align 4
  br label %if_n39
if_n39:
  br label %if_n38
if_f38:
  %313 = load i32, i32* %y, align 4
  %314 = srem i32 %313, 2
  %315 = icmp ne i32 %314, 0
  br i1 %315, label %if_t40, label %if_n40
if_t40:
  %316 = load i32, i32* %ans, align 4
  %317 = load i32, i32* %i, align 4
  %318 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %317
  %319 = load i32, i32* %318, align 4
  %320 = mul i32 1, %319
  %321 = add i32 %316, %320
  store i32 %321, i32* %ans, align 4
  br label %if_n40
if_n40:
  br label %if_n38
if_n38:
  %322 = load i32, i32* %x, align 4
  %323 = sdiv i32 %322, 2
  store i32 %323, i32* %x, align 4
  %324 = load i32, i32* %y, align 4
  %325 = sdiv i32 %324, 2
  store i32 %325, i32* %y, align 4
  %326 = load i32, i32* %i, align 4
  %327 = add i32 %326, 1
  store i32 %327, i32* %i, align 4
  br label %w_c37
w_n37:
  %328 = load i32, i32* %ans, align 4
  store i32 %328, i32* %sum, align 4
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %329 = load i32, i32* %al, align 4
  store i32 %329, i32* %x, align 4
  %330 = load i32, i32* %c, align 4
  store i32 %330, i32* %y, align 4
  br label %w_c41
w_c41:
  %331 = load i32, i32* %i, align 4
  %332 = icmp slt i32 %331, 16
  br i1 %332, label %w_b41, label %w_n41
w_b41:
  %333 = load i32, i32* %x, align 4
  %334 = srem i32 %333, 2
  %335 = load i32, i32* %y, align 4
  %336 = srem i32 %335, 2
  %337 = icmp ne i32 %334, 0
  %338 = icmp ne i32 %336, 0
  %339 = and i1 %337, %338
  br i1 %339, label %if_t42, label %if_n42
if_t42:
  %340 = load i32, i32* %ans, align 4
  %341 = load i32, i32* %i, align 4
  %342 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %341
  %343 = load i32, i32* %342, align 4
  %344 = mul i32 1, %343
  %345 = add i32 %340, %344
  store i32 %345, i32* %ans, align 4
  br label %if_n42
if_n42:
  %346 = load i32, i32* %x, align 4
  %347 = sdiv i32 %346, 2
  store i32 %347, i32* %x, align 4
  %348 = load i32, i32* %y, align 4
  %349 = sdiv i32 %348, 2
  store i32 %349, i32* %y, align 4
  %350 = load i32, i32* %i, align 4
  %351 = add i32 %350, 1
  store i32 %351, i32* %i, align 4
  br label %w_c41
w_n41:
  %352 = load i32, i32* %ans, align 4
  store i32 %352, i32* %c, align 4
  %353 = icmp sgt i32 1, 15
  br i1 %353, label %if_t43, label %if_f43
if_t43:
  store i32 0, i32* %ans, align 4
  br label %if_n43
if_f43:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %354 = load i32, i32* %c, align 4
  %355 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %356 = load i32, i32* %355, align 4
  %357 = mul i32 %354, %356
  store i32 %357, i32* %x, align 4
  store i32 65535, i32* %y, align 4
  br label %w_c44
w_c44:
  %358 = load i32, i32* %i, align 4
  %359 = icmp slt i32 %358, 16
  br i1 %359, label %w_b44, label %w_n44
w_b44:
  %360 = load i32, i32* %x, align 4
  %361 = srem i32 %360, 2
  %362 = load i32, i32* %y, align 4
  %363 = srem i32 %362, 2
  %364 = icmp ne i32 %361, 0
  %365 = icmp ne i32 %363, 0
  %366 = and i1 %364, %365
  br i1 %366, label %if_t45, label %if_n45
if_t45:
  %367 = load i32, i32* %ans, align 4
  %368 = load i32, i32* %i, align 4
  %369 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %368
  %370 = load i32, i32* %369, align 4
  %371 = mul i32 1, %370
  %372 = add i32 %367, %371
  store i32 %372, i32* %ans, align 4
  br label %if_n45
if_n45:
  %373 = load i32, i32* %x, align 4
  %374 = sdiv i32 %373, 2
  store i32 %374, i32* %x, align 4
  %375 = load i32, i32* %y, align 4
  %376 = sdiv i32 %375, 2
  store i32 %376, i32* %y, align 4
  %377 = load i32, i32* %i, align 4
  %378 = add i32 %377, 1
  store i32 %378, i32* %i, align 4
  br label %w_c44
w_n44:
  br label %if_n43
if_n43:
  %379 = load i32, i32* %ans, align 4
  store i32 %379, i32* %c, align 4
  %380 = load i32, i32* %sum, align 4
  store i32 %380, i32* %al, align 4
  br label %w_c36
w_n36:
  %381 = load i32, i32* %al, align 4
  store i32 %381, i32* %ans, align 4
  %382 = load i32, i32* %ans, align 4
  store i32 %382, i32* %mres, align 4
  br label %if_n35
if_n35:
  %al = alloca i32, align 4
  %383 = load i32, i32* %ml, align 4
  store i32 %383, i32* %al, align 4
  %c = alloca i32, align 4
  %384 = load i32, i32* %ml, align 4
  store i32 %384, i32* %c, align 4
  %sum = alloca i32, align 4
  br label %w_c46
w_c46:
  %385 = load i32, i32* %c, align 4
  %386 = icmp ne i32 %385, 0
  br i1 %386, label %w_b46, label %w_n46
w_b46:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %387 = load i32, i32* %al, align 4
  store i32 %387, i32* %x, align 4
  %388 = load i32, i32* %c, align 4
  store i32 %388, i32* %y, align 4
  br label %w_c47
w_c47:
  %389 = load i32, i32* %i, align 4
  %390 = icmp slt i32 %389, 16
  br i1 %390, label %w_b47, label %w_n47
w_b47:
  %391 = load i32, i32* %x, align 4
  %392 = srem i32 %391, 2
  %393 = icmp ne i32 %392, 0
  br i1 %393, label %if_t48, label %if_f48
if_t48:
  %394 = load i32, i32* %y, align 4
  %395 = srem i32 %394, 2
  %396 = icmp eq i32 %395, 0
  br i1 %396, label %if_t49, label %if_n49
if_t49:
  %397 = load i32, i32* %ans, align 4
  %398 = load i32, i32* %i, align 4
  %399 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %398
  %400 = load i32, i32* %399, align 4
  %401 = mul i32 1, %400
  %402 = add i32 %397, %401
  store i32 %402, i32* %ans, align 4
  br label %if_n49
if_n49:
  br label %if_n48
if_f48:
  %403 = load i32, i32* %y, align 4
  %404 = srem i32 %403, 2
  %405 = icmp ne i32 %404, 0
  br i1 %405, label %if_t50, label %if_n50
if_t50:
  %406 = load i32, i32* %ans, align 4
  %407 = load i32, i32* %i, align 4
  %408 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %407
  %409 = load i32, i32* %408, align 4
  %410 = mul i32 1, %409
  %411 = add i32 %406, %410
  store i32 %411, i32* %ans, align 4
  br label %if_n50
if_n50:
  br label %if_n48
if_n48:
  %412 = load i32, i32* %x, align 4
  %413 = sdiv i32 %412, 2
  store i32 %413, i32* %x, align 4
  %414 = load i32, i32* %y, align 4
  %415 = sdiv i32 %414, 2
  store i32 %415, i32* %y, align 4
  %416 = load i32, i32* %i, align 4
  %417 = add i32 %416, 1
  store i32 %417, i32* %i, align 4
  br label %w_c47
w_n47:
  %418 = load i32, i32* %ans, align 4
  store i32 %418, i32* %sum, align 4
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %419 = load i32, i32* %al, align 4
  store i32 %419, i32* %x, align 4
  %420 = load i32, i32* %c, align 4
  store i32 %420, i32* %y, align 4
  br label %w_c51
w_c51:
  %421 = load i32, i32* %i, align 4
  %422 = icmp slt i32 %421, 16
  br i1 %422, label %w_b51, label %w_n51
w_b51:
  %423 = load i32, i32* %x, align 4
  %424 = srem i32 %423, 2
  %425 = load i32, i32* %y, align 4
  %426 = srem i32 %425, 2
  %427 = icmp ne i32 %424, 0
  %428 = icmp ne i32 %426, 0
  %429 = and i1 %427, %428
  br i1 %429, label %if_t52, label %if_n52
if_t52:
  %430 = load i32, i32* %ans, align 4
  %431 = load i32, i32* %i, align 4
  %432 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %431
  %433 = load i32, i32* %432, align 4
  %434 = mul i32 1, %433
  %435 = add i32 %430, %434
  store i32 %435, i32* %ans, align 4
  br label %if_n52
if_n52:
  %436 = load i32, i32* %x, align 4
  %437 = sdiv i32 %436, 2
  store i32 %437, i32* %x, align 4
  %438 = load i32, i32* %y, align 4
  %439 = sdiv i32 %438, 2
  store i32 %439, i32* %y, align 4
  %440 = load i32, i32* %i, align 4
  %441 = add i32 %440, 1
  store i32 %441, i32* %i, align 4
  br label %w_c51
w_n51:
  %442 = load i32, i32* %ans, align 4
  store i32 %442, i32* %c, align 4
  %443 = icmp sgt i32 1, 15
  br i1 %443, label %if_t53, label %if_f53
if_t53:
  store i32 0, i32* %ans, align 4
  br label %if_n53
if_f53:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %444 = load i32, i32* %c, align 4
  %445 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %446 = load i32, i32* %445, align 4
  %447 = mul i32 %444, %446
  store i32 %447, i32* %x, align 4
  store i32 65535, i32* %y, align 4
  br label %w_c54
w_c54:
  %448 = load i32, i32* %i, align 4
  %449 = icmp slt i32 %448, 16
  br i1 %449, label %w_b54, label %w_n54
w_b54:
  %450 = load i32, i32* %x, align 4
  %451 = srem i32 %450, 2
  %452 = load i32, i32* %y, align 4
  %453 = srem i32 %452, 2
  %454 = icmp ne i32 %451, 0
  %455 = icmp ne i32 %453, 0
  %456 = and i1 %454, %455
  br i1 %456, label %if_t55, label %if_n55
if_t55:
  %457 = load i32, i32* %ans, align 4
  %458 = load i32, i32* %i, align 4
  %459 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %458
  %460 = load i32, i32* %459, align 4
  %461 = mul i32 1, %460
  %462 = add i32 %457, %461
  store i32 %462, i32* %ans, align 4
  br label %if_n55
if_n55:
  %463 = load i32, i32* %x, align 4
  %464 = sdiv i32 %463, 2
  store i32 %464, i32* %x, align 4
  %465 = load i32, i32* %y, align 4
  %466 = sdiv i32 %465, 2
  store i32 %466, i32* %y, align 4
  %467 = load i32, i32* %i, align 4
  %468 = add i32 %467, 1
  store i32 %468, i32* %i, align 4
  br label %w_c54
w_n54:
  br label %if_n53
if_n53:
  %469 = load i32, i32* %ans, align 4
  store i32 %469, i32* %c, align 4
  %470 = load i32, i32* %sum, align 4
  store i32 %470, i32* %al, align 4
  br label %w_c46
w_n46:
  %471 = load i32, i32* %al, align 4
  store i32 %471, i32* %ans, align 4
  %472 = load i32, i32* %ans, align 4
  store i32 %472, i32* %ml, align 4
  %473 = load i32, i32* %mr, align 4
  store i32 %473, i32* %x, align 4
  store i32 1, i32* %y, align 4
  %474 = load i32, i32* %y, align 4
  %475 = icmp sge i32 %474, 15
  br i1 %475, label %if_t56, label %if_f56
if_t56:
  %476 = load i32, i32* %x, align 4
  %477 = icmp slt i32 %476, 0
  br i1 %477, label %if_t57, label %if_f57
if_t57:
  store i32 65535, i32* %ans, align 4
  br label %if_n57
if_f57:
  store i32 0, i32* %ans, align 4
  br label %if_n57
if_n57:
  br label %if_n56
if_f56:
  %478 = load i32, i32* %y, align 4
  %479 = icmp sgt i32 %478, 0
  br i1 %479, label %if_t58, label %if_f58
if_t58:
  %480 = load i32, i32* %x, align 4
  %481 = icmp sgt i32 %480, 32767
  br i1 %481, label %if_t59, label %if_f59
if_t59:
  %482 = load i32, i32* %x, align 4
  %483 = load i32, i32* %y, align 4
  %484 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %483
  %485 = load i32, i32* %484, align 4
  %486 = sdiv i32 %482, %485
  store i32 %486, i32* %x, align 4
  %487 = load i32, i32* %x, align 4
  %488 = add i32 %487, 65536
  %489 = load i32, i32* %y, align 4
  %490 = sub i32 15, %489
  %491 = add i32 %490, 1
  %492 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %491
  %493 = load i32, i32* %492, align 4
  %494 = sub i32 %488, %493
  store i32 %494, i32* %ans, align 4
  br label %if_n59
if_f59:
  %495 = load i32, i32* %x, align 4
  %496 = load i32, i32* %y, align 4
  %497 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %496
  %498 = load i32, i32* %497, align 4
  %499 = sdiv i32 %495, %498
  store i32 %499, i32* %ans, align 4
  br label %if_n59
if_n59:
  br label %if_n58
if_f58:
  %500 = load i32, i32* %x, align 4
  store i32 %500, i32* %ans, align 4
  br label %if_n58
if_n58:
  br label %if_n56
if_n56:
  %501 = load i32, i32* %ans, align 4
  store i32 %501, i32* %mr, align 4
  br label %w_c32
w_n32:
  %502 = load i32, i32* %mres, align 4
  store i32 %502, i32* %ans, align 4
  %503 = load i32, i32* %ans, align 4
  store i32 %503, i32* %pl, align 4
  %504 = load i32, i32* %pr, align 4
  store i32 %504, i32* %x, align 4
  store i32 1, i32* %y, align 4
  %505 = load i32, i32* %y, align 4
  %506 = icmp sge i32 %505, 15
  br i1 %506, label %if_t60, label %if_f60
if_t60:
  %507 = load i32, i32* %x, align 4
  %508 = icmp slt i32 %507, 0
  br i1 %508, label %if_t61, label %if_f61
if_t61:
  store i32 65535, i32* %ans, align 4
  br label %if_n61
if_f61:
  store i32 0, i32* %ans, align 4
  br label %if_n61
if_n61:
  br label %if_n60
if_f60:
  %509 = load i32, i32* %y, align 4
  %510 = icmp sgt i32 %509, 0
  br i1 %510, label %if_t62, label %if_f62
if_t62:
  %511 = load i32, i32* %x, align 4
  %512 = icmp sgt i32 %511, 32767
  br i1 %512, label %if_t63, label %if_f63
if_t63:
  %513 = load i32, i32* %x, align 4
  %514 = load i32, i32* %y, align 4
  %515 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %514
  %516 = load i32, i32* %515, align 4
  %517 = sdiv i32 %513, %516
  store i32 %517, i32* %x, align 4
  %518 = load i32, i32* %x, align 4
  %519 = add i32 %518, 65536
  %520 = load i32, i32* %y, align 4
  %521 = sub i32 15, %520
  %522 = add i32 %521, 1
  %523 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %522
  %524 = load i32, i32* %523, align 4
  %525 = sub i32 %519, %524
  store i32 %525, i32* %ans, align 4
  br label %if_n63
if_f63:
  %526 = load i32, i32* %x, align 4
  %527 = load i32, i32* %y, align 4
  %528 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %527
  %529 = load i32, i32* %528, align 4
  %530 = sdiv i32 %526, %529
  store i32 %530, i32* %ans, align 4
  br label %if_n63
if_n63:
  br label %if_n62
if_f62:
  %531 = load i32, i32* %x, align 4
  store i32 %531, i32* %ans, align 4
  br label %if_n62
if_n62:
  br label %if_n60
if_n60:
  %532 = load i32, i32* %ans, align 4
  store i32 %532, i32* %pr, align 4
  br label %w_c0
w_n0:
  %533 = load i32, i32* %pres, align 4
  store i32 %533, i32* %ans, align 4
  %534 = load i32, i32* %ans, align 4
  call void @putint(i32 %534)
  call void @putch(i32 10)
  %pl = alloca i32, align 4
  store i32 2, i32* %pl, align 4
  %pr = alloca i32, align 4
  store i32 1, i32* %pr, align 4
  %pres = alloca i32, align 4
  store i32 1, i32* %pres, align 4
  br label %w_c64
w_c64:
  %537 = load i32, i32* %pr, align 4
  %538 = icmp sgt i32 %537, 0
  br i1 %538, label %w_b64, label %w_n64
w_b64:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %539 = load i32, i32* %pr, align 4
  store i32 %539, i32* %x, align 4
  store i32 1, i32* %y, align 4
  br label %w_c65
w_c65:
  %540 = load i32, i32* %i, align 4
  %541 = icmp slt i32 %540, 16
  br i1 %541, label %w_b65, label %w_n65
w_b65:
  %542 = load i32, i32* %x, align 4
  %543 = srem i32 %542, 2
  %544 = load i32, i32* %y, align 4
  %545 = srem i32 %544, 2
  %546 = icmp ne i32 %543, 0
  %547 = icmp ne i32 %545, 0
  %548 = and i1 %546, %547
  br i1 %548, label %if_t66, label %if_n66
if_t66:
  %549 = load i32, i32* %ans, align 4
  %550 = load i32, i32* %i, align 4
  %551 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %550
  %552 = load i32, i32* %551, align 4
  %553 = mul i32 1, %552
  %554 = add i32 %549, %553
  store i32 %554, i32* %ans, align 4
  br label %if_n66
if_n66:
  %555 = load i32, i32* %x, align 4
  %556 = sdiv i32 %555, 2
  store i32 %556, i32* %x, align 4
  %557 = load i32, i32* %y, align 4
  %558 = sdiv i32 %557, 2
  store i32 %558, i32* %y, align 4
  %559 = load i32, i32* %i, align 4
  %560 = add i32 %559, 1
  store i32 %560, i32* %i, align 4
  br label %w_c65
w_n65:
  %561 = load i32, i32* %ans, align 4
  %562 = icmp ne i32 %561, 0
  br i1 %562, label %if_t67, label %if_n67
if_t67:
  %ml = alloca i32, align 4
  %563 = load i32, i32* %pres, align 4
  store i32 %563, i32* %ml, align 4
  %mr = alloca i32, align 4
  %564 = load i32, i32* %pl, align 4
  store i32 %564, i32* %mr, align 4
  %mres = alloca i32, align 4
  store i32 0, i32* %mres, align 4
  br label %w_c68
w_c68:
  %565 = load i32, i32* %mr, align 4
  %566 = icmp ne i32 %565, 0
  br i1 %566, label %w_b68, label %w_n68
w_b68:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %567 = load i32, i32* %mr, align 4
  store i32 %567, i32* %x, align 4
  store i32 1, i32* %y, align 4
  br label %w_c69
w_c69:
  %568 = load i32, i32* %i, align 4
  %569 = icmp slt i32 %568, 16
  br i1 %569, label %w_b69, label %w_n69
w_b69:
  %570 = load i32, i32* %x, align 4
  %571 = srem i32 %570, 2
  %572 = load i32, i32* %y, align 4
  %573 = srem i32 %572, 2
  %574 = icmp ne i32 %571, 0
  %575 = icmp ne i32 %573, 0
  %576 = and i1 %574, %575
  br i1 %576, label %if_t70, label %if_n70
if_t70:
  %577 = load i32, i32* %ans, align 4
  %578 = load i32, i32* %i, align 4
  %579 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %578
  %580 = load i32, i32* %579, align 4
  %581 = mul i32 1, %580
  %582 = add i32 %577, %581
  store i32 %582, i32* %ans, align 4
  br label %if_n70
if_n70:
  %583 = load i32, i32* %x, align 4
  %584 = sdiv i32 %583, 2
  store i32 %584, i32* %x, align 4
  %585 = load i32, i32* %y, align 4
  %586 = sdiv i32 %585, 2
  store i32 %586, i32* %y, align 4
  %587 = load i32, i32* %i, align 4
  %588 = add i32 %587, 1
  store i32 %588, i32* %i, align 4
  br label %w_c69
w_n69:
  %589 = load i32, i32* %ans, align 4
  %590 = icmp ne i32 %589, 0
  br i1 %590, label %if_t71, label %if_n71
if_t71:
  %al = alloca i32, align 4
  %591 = load i32, i32* %mres, align 4
  store i32 %591, i32* %al, align 4
  %c = alloca i32, align 4
  %592 = load i32, i32* %ml, align 4
  store i32 %592, i32* %c, align 4
  %sum = alloca i32, align 4
  br label %w_c72
w_c72:
  %593 = load i32, i32* %c, align 4
  %594 = icmp ne i32 %593, 0
  br i1 %594, label %w_b72, label %w_n72
w_b72:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %595 = load i32, i32* %al, align 4
  store i32 %595, i32* %x, align 4
  %596 = load i32, i32* %c, align 4
  store i32 %596, i32* %y, align 4
  br label %w_c73
w_c73:
  %597 = load i32, i32* %i, align 4
  %598 = icmp slt i32 %597, 16
  br i1 %598, label %w_b73, label %w_n73
w_b73:
  %599 = load i32, i32* %x, align 4
  %600 = srem i32 %599, 2
  %601 = icmp ne i32 %600, 0
  br i1 %601, label %if_t74, label %if_f74
if_t74:
  %602 = load i32, i32* %y, align 4
  %603 = srem i32 %602, 2
  %604 = icmp eq i32 %603, 0
  br i1 %604, label %if_t75, label %if_n75
if_t75:
  %605 = load i32, i32* %ans, align 4
  %606 = load i32, i32* %i, align 4
  %607 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %606
  %608 = load i32, i32* %607, align 4
  %609 = mul i32 1, %608
  %610 = add i32 %605, %609
  store i32 %610, i32* %ans, align 4
  br label %if_n75
if_n75:
  br label %if_n74
if_f74:
  %611 = load i32, i32* %y, align 4
  %612 = srem i32 %611, 2
  %613 = icmp ne i32 %612, 0
  br i1 %613, label %if_t76, label %if_n76
if_t76:
  %614 = load i32, i32* %ans, align 4
  %615 = load i32, i32* %i, align 4
  %616 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %615
  %617 = load i32, i32* %616, align 4
  %618 = mul i32 1, %617
  %619 = add i32 %614, %618
  store i32 %619, i32* %ans, align 4
  br label %if_n76
if_n76:
  br label %if_n74
if_n74:
  %620 = load i32, i32* %x, align 4
  %621 = sdiv i32 %620, 2
  store i32 %621, i32* %x, align 4
  %622 = load i32, i32* %y, align 4
  %623 = sdiv i32 %622, 2
  store i32 %623, i32* %y, align 4
  %624 = load i32, i32* %i, align 4
  %625 = add i32 %624, 1
  store i32 %625, i32* %i, align 4
  br label %w_c73
w_n73:
  %626 = load i32, i32* %ans, align 4
  store i32 %626, i32* %sum, align 4
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %627 = load i32, i32* %al, align 4
  store i32 %627, i32* %x, align 4
  %628 = load i32, i32* %c, align 4
  store i32 %628, i32* %y, align 4
  br label %w_c77
w_c77:
  %629 = load i32, i32* %i, align 4
  %630 = icmp slt i32 %629, 16
  br i1 %630, label %w_b77, label %w_n77
w_b77:
  %631 = load i32, i32* %x, align 4
  %632 = srem i32 %631, 2
  %633 = load i32, i32* %y, align 4
  %634 = srem i32 %633, 2
  %635 = icmp ne i32 %632, 0
  %636 = icmp ne i32 %634, 0
  %637 = and i1 %635, %636
  br i1 %637, label %if_t78, label %if_n78
if_t78:
  %638 = load i32, i32* %ans, align 4
  %639 = load i32, i32* %i, align 4
  %640 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %639
  %641 = load i32, i32* %640, align 4
  %642 = mul i32 1, %641
  %643 = add i32 %638, %642
  store i32 %643, i32* %ans, align 4
  br label %if_n78
if_n78:
  %644 = load i32, i32* %x, align 4
  %645 = sdiv i32 %644, 2
  store i32 %645, i32* %x, align 4
  %646 = load i32, i32* %y, align 4
  %647 = sdiv i32 %646, 2
  store i32 %647, i32* %y, align 4
  %648 = load i32, i32* %i, align 4
  %649 = add i32 %648, 1
  store i32 %649, i32* %i, align 4
  br label %w_c77
w_n77:
  %650 = load i32, i32* %ans, align 4
  store i32 %650, i32* %c, align 4
  %651 = icmp sgt i32 1, 15
  br i1 %651, label %if_t79, label %if_f79
if_t79:
  store i32 0, i32* %ans, align 4
  br label %if_n79
if_f79:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %652 = load i32, i32* %c, align 4
  %653 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %654 = load i32, i32* %653, align 4
  %655 = mul i32 %652, %654
  store i32 %655, i32* %x, align 4
  store i32 65535, i32* %y, align 4
  br label %w_c80
w_c80:
  %656 = load i32, i32* %i, align 4
  %657 = icmp slt i32 %656, 16
  br i1 %657, label %w_b80, label %w_n80
w_b80:
  %658 = load i32, i32* %x, align 4
  %659 = srem i32 %658, 2
  %660 = load i32, i32* %y, align 4
  %661 = srem i32 %660, 2
  %662 = icmp ne i32 %659, 0
  %663 = icmp ne i32 %661, 0
  %664 = and i1 %662, %663
  br i1 %664, label %if_t81, label %if_n81
if_t81:
  %665 = load i32, i32* %ans, align 4
  %666 = load i32, i32* %i, align 4
  %667 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %666
  %668 = load i32, i32* %667, align 4
  %669 = mul i32 1, %668
  %670 = add i32 %665, %669
  store i32 %670, i32* %ans, align 4
  br label %if_n81
if_n81:
  %671 = load i32, i32* %x, align 4
  %672 = sdiv i32 %671, 2
  store i32 %672, i32* %x, align 4
  %673 = load i32, i32* %y, align 4
  %674 = sdiv i32 %673, 2
  store i32 %674, i32* %y, align 4
  %675 = load i32, i32* %i, align 4
  %676 = add i32 %675, 1
  store i32 %676, i32* %i, align 4
  br label %w_c80
w_n80:
  br label %if_n79
if_n79:
  %677 = load i32, i32* %ans, align 4
  store i32 %677, i32* %c, align 4
  %678 = load i32, i32* %sum, align 4
  store i32 %678, i32* %al, align 4
  br label %w_c72
w_n72:
  %679 = load i32, i32* %al, align 4
  store i32 %679, i32* %ans, align 4
  %680 = load i32, i32* %ans, align 4
  store i32 %680, i32* %mres, align 4
  br label %if_n71
if_n71:
  %al = alloca i32, align 4
  %681 = load i32, i32* %ml, align 4
  store i32 %681, i32* %al, align 4
  %c = alloca i32, align 4
  %682 = load i32, i32* %ml, align 4
  store i32 %682, i32* %c, align 4
  %sum = alloca i32, align 4
  br label %w_c82
w_c82:
  %683 = load i32, i32* %c, align 4
  %684 = icmp ne i32 %683, 0
  br i1 %684, label %w_b82, label %w_n82
w_b82:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %685 = load i32, i32* %al, align 4
  store i32 %685, i32* %x, align 4
  %686 = load i32, i32* %c, align 4
  store i32 %686, i32* %y, align 4
  br label %w_c83
w_c83:
  %687 = load i32, i32* %i, align 4
  %688 = icmp slt i32 %687, 16
  br i1 %688, label %w_b83, label %w_n83
w_b83:
  %689 = load i32, i32* %x, align 4
  %690 = srem i32 %689, 2
  %691 = icmp ne i32 %690, 0
  br i1 %691, label %if_t84, label %if_f84
if_t84:
  %692 = load i32, i32* %y, align 4
  %693 = srem i32 %692, 2
  %694 = icmp eq i32 %693, 0
  br i1 %694, label %if_t85, label %if_n85
if_t85:
  %695 = load i32, i32* %ans, align 4
  %696 = load i32, i32* %i, align 4
  %697 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %696
  %698 = load i32, i32* %697, align 4
  %699 = mul i32 1, %698
  %700 = add i32 %695, %699
  store i32 %700, i32* %ans, align 4
  br label %if_n85
if_n85:
  br label %if_n84
if_f84:
  %701 = load i32, i32* %y, align 4
  %702 = srem i32 %701, 2
  %703 = icmp ne i32 %702, 0
  br i1 %703, label %if_t86, label %if_n86
if_t86:
  %704 = load i32, i32* %ans, align 4
  %705 = load i32, i32* %i, align 4
  %706 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %705
  %707 = load i32, i32* %706, align 4
  %708 = mul i32 1, %707
  %709 = add i32 %704, %708
  store i32 %709, i32* %ans, align 4
  br label %if_n86
if_n86:
  br label %if_n84
if_n84:
  %710 = load i32, i32* %x, align 4
  %711 = sdiv i32 %710, 2
  store i32 %711, i32* %x, align 4
  %712 = load i32, i32* %y, align 4
  %713 = sdiv i32 %712, 2
  store i32 %713, i32* %y, align 4
  %714 = load i32, i32* %i, align 4
  %715 = add i32 %714, 1
  store i32 %715, i32* %i, align 4
  br label %w_c83
w_n83:
  %716 = load i32, i32* %ans, align 4
  store i32 %716, i32* %sum, align 4
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %717 = load i32, i32* %al, align 4
  store i32 %717, i32* %x, align 4
  %718 = load i32, i32* %c, align 4
  store i32 %718, i32* %y, align 4
  br label %w_c87
w_c87:
  %719 = load i32, i32* %i, align 4
  %720 = icmp slt i32 %719, 16
  br i1 %720, label %w_b87, label %w_n87
w_b87:
  %721 = load i32, i32* %x, align 4
  %722 = srem i32 %721, 2
  %723 = load i32, i32* %y, align 4
  %724 = srem i32 %723, 2
  %725 = icmp ne i32 %722, 0
  %726 = icmp ne i32 %724, 0
  %727 = and i1 %725, %726
  br i1 %727, label %if_t88, label %if_n88
if_t88:
  %728 = load i32, i32* %ans, align 4
  %729 = load i32, i32* %i, align 4
  %730 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %729
  %731 = load i32, i32* %730, align 4
  %732 = mul i32 1, %731
  %733 = add i32 %728, %732
  store i32 %733, i32* %ans, align 4
  br label %if_n88
if_n88:
  %734 = load i32, i32* %x, align 4
  %735 = sdiv i32 %734, 2
  store i32 %735, i32* %x, align 4
  %736 = load i32, i32* %y, align 4
  %737 = sdiv i32 %736, 2
  store i32 %737, i32* %y, align 4
  %738 = load i32, i32* %i, align 4
  %739 = add i32 %738, 1
  store i32 %739, i32* %i, align 4
  br label %w_c87
w_n87:
  %740 = load i32, i32* %ans, align 4
  store i32 %740, i32* %c, align 4
  %741 = icmp sgt i32 1, 15
  br i1 %741, label %if_t89, label %if_f89
if_t89:
  store i32 0, i32* %ans, align 4
  br label %if_n89
if_f89:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %742 = load i32, i32* %c, align 4
  %743 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %744 = load i32, i32* %743, align 4
  %745 = mul i32 %742, %744
  store i32 %745, i32* %x, align 4
  store i32 65535, i32* %y, align 4
  br label %w_c90
w_c90:
  %746 = load i32, i32* %i, align 4
  %747 = icmp slt i32 %746, 16
  br i1 %747, label %w_b90, label %w_n90
w_b90:
  %748 = load i32, i32* %x, align 4
  %749 = srem i32 %748, 2
  %750 = load i32, i32* %y, align 4
  %751 = srem i32 %750, 2
  %752 = icmp ne i32 %749, 0
  %753 = icmp ne i32 %751, 0
  %754 = and i1 %752, %753
  br i1 %754, label %if_t91, label %if_n91
if_t91:
  %755 = load i32, i32* %ans, align 4
  %756 = load i32, i32* %i, align 4
  %757 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %756
  %758 = load i32, i32* %757, align 4
  %759 = mul i32 1, %758
  %760 = add i32 %755, %759
  store i32 %760, i32* %ans, align 4
  br label %if_n91
if_n91:
  %761 = load i32, i32* %x, align 4
  %762 = sdiv i32 %761, 2
  store i32 %762, i32* %x, align 4
  %763 = load i32, i32* %y, align 4
  %764 = sdiv i32 %763, 2
  store i32 %764, i32* %y, align 4
  %765 = load i32, i32* %i, align 4
  %766 = add i32 %765, 1
  store i32 %766, i32* %i, align 4
  br label %w_c90
w_n90:
  br label %if_n89
if_n89:
  %767 = load i32, i32* %ans, align 4
  store i32 %767, i32* %c, align 4
  %768 = load i32, i32* %sum, align 4
  store i32 %768, i32* %al, align 4
  br label %w_c82
w_n82:
  %769 = load i32, i32* %al, align 4
  store i32 %769, i32* %ans, align 4
  %770 = load i32, i32* %ans, align 4
  store i32 %770, i32* %ml, align 4
  %771 = load i32, i32* %mr, align 4
  store i32 %771, i32* %x, align 4
  store i32 1, i32* %y, align 4
  %772 = load i32, i32* %y, align 4
  %773 = icmp sge i32 %772, 15
  br i1 %773, label %if_t92, label %if_f92
if_t92:
  %774 = load i32, i32* %x, align 4
  %775 = icmp slt i32 %774, 0
  br i1 %775, label %if_t93, label %if_f93
if_t93:
  store i32 65535, i32* %ans, align 4
  br label %if_n93
if_f93:
  store i32 0, i32* %ans, align 4
  br label %if_n93
if_n93:
  br label %if_n92
if_f92:
  %776 = load i32, i32* %y, align 4
  %777 = icmp sgt i32 %776, 0
  br i1 %777, label %if_t94, label %if_f94
if_t94:
  %778 = load i32, i32* %x, align 4
  %779 = icmp sgt i32 %778, 32767
  br i1 %779, label %if_t95, label %if_f95
if_t95:
  %780 = load i32, i32* %x, align 4
  %781 = load i32, i32* %y, align 4
  %782 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %781
  %783 = load i32, i32* %782, align 4
  %784 = sdiv i32 %780, %783
  store i32 %784, i32* %x, align 4
  %785 = load i32, i32* %x, align 4
  %786 = add i32 %785, 65536
  %787 = load i32, i32* %y, align 4
  %788 = sub i32 15, %787
  %789 = add i32 %788, 1
  %790 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %789
  %791 = load i32, i32* %790, align 4
  %792 = sub i32 %786, %791
  store i32 %792, i32* %ans, align 4
  br label %if_n95
if_f95:
  %793 = load i32, i32* %x, align 4
  %794 = load i32, i32* %y, align 4
  %795 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %794
  %796 = load i32, i32* %795, align 4
  %797 = sdiv i32 %793, %796
  store i32 %797, i32* %ans, align 4
  br label %if_n95
if_n95:
  br label %if_n94
if_f94:
  %798 = load i32, i32* %x, align 4
  store i32 %798, i32* %ans, align 4
  br label %if_n94
if_n94:
  br label %if_n92
if_n92:
  %799 = load i32, i32* %ans, align 4
  store i32 %799, i32* %mr, align 4
  br label %w_c68
w_n68:
  %800 = load i32, i32* %mres, align 4
  store i32 %800, i32* %ans, align 4
  %801 = load i32, i32* %ans, align 4
  store i32 %801, i32* %pres, align 4
  br label %if_n67
if_n67:
  %ml = alloca i32, align 4
  %802 = load i32, i32* %pl, align 4
  store i32 %802, i32* %ml, align 4
  %mr = alloca i32, align 4
  %803 = load i32, i32* %pl, align 4
  store i32 %803, i32* %mr, align 4
  %mres = alloca i32, align 4
  store i32 0, i32* %mres, align 4
  br label %w_c96
w_c96:
  %804 = load i32, i32* %mr, align 4
  %805 = icmp ne i32 %804, 0
  br i1 %805, label %w_b96, label %w_n96
w_b96:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %806 = load i32, i32* %mr, align 4
  store i32 %806, i32* %x, align 4
  store i32 1, i32* %y, align 4
  br label %w_c97
w_c97:
  %807 = load i32, i32* %i, align 4
  %808 = icmp slt i32 %807, 16
  br i1 %808, label %w_b97, label %w_n97
w_b97:
  %809 = load i32, i32* %x, align 4
  %810 = srem i32 %809, 2
  %811 = load i32, i32* %y, align 4
  %812 = srem i32 %811, 2
  %813 = icmp ne i32 %810, 0
  %814 = icmp ne i32 %812, 0
  %815 = and i1 %813, %814
  br i1 %815, label %if_t98, label %if_n98
if_t98:
  %816 = load i32, i32* %ans, align 4
  %817 = load i32, i32* %i, align 4
  %818 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %817
  %819 = load i32, i32* %818, align 4
  %820 = mul i32 1, %819
  %821 = add i32 %816, %820
  store i32 %821, i32* %ans, align 4
  br label %if_n98
if_n98:
  %822 = load i32, i32* %x, align 4
  %823 = sdiv i32 %822, 2
  store i32 %823, i32* %x, align 4
  %824 = load i32, i32* %y, align 4
  %825 = sdiv i32 %824, 2
  store i32 %825, i32* %y, align 4
  %826 = load i32, i32* %i, align 4
  %827 = add i32 %826, 1
  store i32 %827, i32* %i, align 4
  br label %w_c97
w_n97:
  %828 = load i32, i32* %ans, align 4
  %829 = icmp ne i32 %828, 0
  br i1 %829, label %if_t99, label %if_n99
if_t99:
  %al = alloca i32, align 4
  %830 = load i32, i32* %mres, align 4
  store i32 %830, i32* %al, align 4
  %c = alloca i32, align 4
  %831 = load i32, i32* %ml, align 4
  store i32 %831, i32* %c, align 4
  %sum = alloca i32, align 4
  br label %w_c100
w_c100:
  %832 = load i32, i32* %c, align 4
  %833 = icmp ne i32 %832, 0
  br i1 %833, label %w_b100, label %w_n100
w_b100:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %834 = load i32, i32* %al, align 4
  store i32 %834, i32* %x, align 4
  %835 = load i32, i32* %c, align 4
  store i32 %835, i32* %y, align 4
  br label %w_c101
w_c101:
  %836 = load i32, i32* %i, align 4
  %837 = icmp slt i32 %836, 16
  br i1 %837, label %w_b101, label %w_n101
w_b101:
  %838 = load i32, i32* %x, align 4
  %839 = srem i32 %838, 2
  %840 = icmp ne i32 %839, 0
  br i1 %840, label %if_t102, label %if_f102
if_t102:
  %841 = load i32, i32* %y, align 4
  %842 = srem i32 %841, 2
  %843 = icmp eq i32 %842, 0
  br i1 %843, label %if_t103, label %if_n103
if_t103:
  %844 = load i32, i32* %ans, align 4
  %845 = load i32, i32* %i, align 4
  %846 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %845
  %847 = load i32, i32* %846, align 4
  %848 = mul i32 1, %847
  %849 = add i32 %844, %848
  store i32 %849, i32* %ans, align 4
  br label %if_n103
if_n103:
  br label %if_n102
if_f102:
  %850 = load i32, i32* %y, align 4
  %851 = srem i32 %850, 2
  %852 = icmp ne i32 %851, 0
  br i1 %852, label %if_t104, label %if_n104
if_t104:
  %853 = load i32, i32* %ans, align 4
  %854 = load i32, i32* %i, align 4
  %855 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %854
  %856 = load i32, i32* %855, align 4
  %857 = mul i32 1, %856
  %858 = add i32 %853, %857
  store i32 %858, i32* %ans, align 4
  br label %if_n104
if_n104:
  br label %if_n102
if_n102:
  %859 = load i32, i32* %x, align 4
  %860 = sdiv i32 %859, 2
  store i32 %860, i32* %x, align 4
  %861 = load i32, i32* %y, align 4
  %862 = sdiv i32 %861, 2
  store i32 %862, i32* %y, align 4
  %863 = load i32, i32* %i, align 4
  %864 = add i32 %863, 1
  store i32 %864, i32* %i, align 4
  br label %w_c101
w_n101:
  %865 = load i32, i32* %ans, align 4
  store i32 %865, i32* %sum, align 4
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %866 = load i32, i32* %al, align 4
  store i32 %866, i32* %x, align 4
  %867 = load i32, i32* %c, align 4
  store i32 %867, i32* %y, align 4
  br label %w_c105
w_c105:
  %868 = load i32, i32* %i, align 4
  %869 = icmp slt i32 %868, 16
  br i1 %869, label %w_b105, label %w_n105
w_b105:
  %870 = load i32, i32* %x, align 4
  %871 = srem i32 %870, 2
  %872 = load i32, i32* %y, align 4
  %873 = srem i32 %872, 2
  %874 = icmp ne i32 %871, 0
  %875 = icmp ne i32 %873, 0
  %876 = and i1 %874, %875
  br i1 %876, label %if_t106, label %if_n106
if_t106:
  %877 = load i32, i32* %ans, align 4
  %878 = load i32, i32* %i, align 4
  %879 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %878
  %880 = load i32, i32* %879, align 4
  %881 = mul i32 1, %880
  %882 = add i32 %877, %881
  store i32 %882, i32* %ans, align 4
  br label %if_n106
if_n106:
  %883 = load i32, i32* %x, align 4
  %884 = sdiv i32 %883, 2
  store i32 %884, i32* %x, align 4
  %885 = load i32, i32* %y, align 4
  %886 = sdiv i32 %885, 2
  store i32 %886, i32* %y, align 4
  %887 = load i32, i32* %i, align 4
  %888 = add i32 %887, 1
  store i32 %888, i32* %i, align 4
  br label %w_c105
w_n105:
  %889 = load i32, i32* %ans, align 4
  store i32 %889, i32* %c, align 4
  %890 = icmp sgt i32 1, 15
  br i1 %890, label %if_t107, label %if_f107
if_t107:
  store i32 0, i32* %ans, align 4
  br label %if_n107
if_f107:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %891 = load i32, i32* %c, align 4
  %892 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %893 = load i32, i32* %892, align 4
  %894 = mul i32 %891, %893
  store i32 %894, i32* %x, align 4
  store i32 65535, i32* %y, align 4
  br label %w_c108
w_c108:
  %895 = load i32, i32* %i, align 4
  %896 = icmp slt i32 %895, 16
  br i1 %896, label %w_b108, label %w_n108
w_b108:
  %897 = load i32, i32* %x, align 4
  %898 = srem i32 %897, 2
  %899 = load i32, i32* %y, align 4
  %900 = srem i32 %899, 2
  %901 = icmp ne i32 %898, 0
  %902 = icmp ne i32 %900, 0
  %903 = and i1 %901, %902
  br i1 %903, label %if_t109, label %if_n109
if_t109:
  %904 = load i32, i32* %ans, align 4
  %905 = load i32, i32* %i, align 4
  %906 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %905
  %907 = load i32, i32* %906, align 4
  %908 = mul i32 1, %907
  %909 = add i32 %904, %908
  store i32 %909, i32* %ans, align 4
  br label %if_n109
if_n109:
  %910 = load i32, i32* %x, align 4
  %911 = sdiv i32 %910, 2
  store i32 %911, i32* %x, align 4
  %912 = load i32, i32* %y, align 4
  %913 = sdiv i32 %912, 2
  store i32 %913, i32* %y, align 4
  %914 = load i32, i32* %i, align 4
  %915 = add i32 %914, 1
  store i32 %915, i32* %i, align 4
  br label %w_c108
w_n108:
  br label %if_n107
if_n107:
  %916 = load i32, i32* %ans, align 4
  store i32 %916, i32* %c, align 4
  %917 = load i32, i32* %sum, align 4
  store i32 %917, i32* %al, align 4
  br label %w_c100
w_n100:
  %918 = load i32, i32* %al, align 4
  store i32 %918, i32* %ans, align 4
  %919 = load i32, i32* %ans, align 4
  store i32 %919, i32* %mres, align 4
  br label %if_n99
if_n99:
  %al = alloca i32, align 4
  %920 = load i32, i32* %ml, align 4
  store i32 %920, i32* %al, align 4
  %c = alloca i32, align 4
  %921 = load i32, i32* %ml, align 4
  store i32 %921, i32* %c, align 4
  %sum = alloca i32, align 4
  br label %w_c110
w_c110:
  %922 = load i32, i32* %c, align 4
  %923 = icmp ne i32 %922, 0
  br i1 %923, label %w_b110, label %w_n110
w_b110:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %924 = load i32, i32* %al, align 4
  store i32 %924, i32* %x, align 4
  %925 = load i32, i32* %c, align 4
  store i32 %925, i32* %y, align 4
  br label %w_c111
w_c111:
  %926 = load i32, i32* %i, align 4
  %927 = icmp slt i32 %926, 16
  br i1 %927, label %w_b111, label %w_n111
w_b111:
  %928 = load i32, i32* %x, align 4
  %929 = srem i32 %928, 2
  %930 = icmp ne i32 %929, 0
  br i1 %930, label %if_t112, label %if_f112
if_t112:
  %931 = load i32, i32* %y, align 4
  %932 = srem i32 %931, 2
  %933 = icmp eq i32 %932, 0
  br i1 %933, label %if_t113, label %if_n113
if_t113:
  %934 = load i32, i32* %ans, align 4
  %935 = load i32, i32* %i, align 4
  %936 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %935
  %937 = load i32, i32* %936, align 4
  %938 = mul i32 1, %937
  %939 = add i32 %934, %938
  store i32 %939, i32* %ans, align 4
  br label %if_n113
if_n113:
  br label %if_n112
if_f112:
  %940 = load i32, i32* %y, align 4
  %941 = srem i32 %940, 2
  %942 = icmp ne i32 %941, 0
  br i1 %942, label %if_t114, label %if_n114
if_t114:
  %943 = load i32, i32* %ans, align 4
  %944 = load i32, i32* %i, align 4
  %945 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %944
  %946 = load i32, i32* %945, align 4
  %947 = mul i32 1, %946
  %948 = add i32 %943, %947
  store i32 %948, i32* %ans, align 4
  br label %if_n114
if_n114:
  br label %if_n112
if_n112:
  %949 = load i32, i32* %x, align 4
  %950 = sdiv i32 %949, 2
  store i32 %950, i32* %x, align 4
  %951 = load i32, i32* %y, align 4
  %952 = sdiv i32 %951, 2
  store i32 %952, i32* %y, align 4
  %953 = load i32, i32* %i, align 4
  %954 = add i32 %953, 1
  store i32 %954, i32* %i, align 4
  br label %w_c111
w_n111:
  %955 = load i32, i32* %ans, align 4
  store i32 %955, i32* %sum, align 4
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %956 = load i32, i32* %al, align 4
  store i32 %956, i32* %x, align 4
  %957 = load i32, i32* %c, align 4
  store i32 %957, i32* %y, align 4
  br label %w_c115
w_c115:
  %958 = load i32, i32* %i, align 4
  %959 = icmp slt i32 %958, 16
  br i1 %959, label %w_b115, label %w_n115
w_b115:
  %960 = load i32, i32* %x, align 4
  %961 = srem i32 %960, 2
  %962 = load i32, i32* %y, align 4
  %963 = srem i32 %962, 2
  %964 = icmp ne i32 %961, 0
  %965 = icmp ne i32 %963, 0
  %966 = and i1 %964, %965
  br i1 %966, label %if_t116, label %if_n116
if_t116:
  %967 = load i32, i32* %ans, align 4
  %968 = load i32, i32* %i, align 4
  %969 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %968
  %970 = load i32, i32* %969, align 4
  %971 = mul i32 1, %970
  %972 = add i32 %967, %971
  store i32 %972, i32* %ans, align 4
  br label %if_n116
if_n116:
  %973 = load i32, i32* %x, align 4
  %974 = sdiv i32 %973, 2
  store i32 %974, i32* %x, align 4
  %975 = load i32, i32* %y, align 4
  %976 = sdiv i32 %975, 2
  store i32 %976, i32* %y, align 4
  %977 = load i32, i32* %i, align 4
  %978 = add i32 %977, 1
  store i32 %978, i32* %i, align 4
  br label %w_c115
w_n115:
  %979 = load i32, i32* %ans, align 4
  store i32 %979, i32* %c, align 4
  %980 = icmp sgt i32 1, 15
  br i1 %980, label %if_t117, label %if_f117
if_t117:
  store i32 0, i32* %ans, align 4
  br label %if_n117
if_f117:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %981 = load i32, i32* %c, align 4
  %982 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %983 = load i32, i32* %982, align 4
  %984 = mul i32 %981, %983
  store i32 %984, i32* %x, align 4
  store i32 65535, i32* %y, align 4
  br label %w_c118
w_c118:
  %985 = load i32, i32* %i, align 4
  %986 = icmp slt i32 %985, 16
  br i1 %986, label %w_b118, label %w_n118
w_b118:
  %987 = load i32, i32* %x, align 4
  %988 = srem i32 %987, 2
  %989 = load i32, i32* %y, align 4
  %990 = srem i32 %989, 2
  %991 = icmp ne i32 %988, 0
  %992 = icmp ne i32 %990, 0
  %993 = and i1 %991, %992
  br i1 %993, label %if_t119, label %if_n119
if_t119:
  %994 = load i32, i32* %ans, align 4
  %995 = load i32, i32* %i, align 4
  %996 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %995
  %997 = load i32, i32* %996, align 4
  %998 = mul i32 1, %997
  %999 = add i32 %994, %998
  store i32 %999, i32* %ans, align 4
  br label %if_n119
if_n119:
  %1000 = load i32, i32* %x, align 4
  %1001 = sdiv i32 %1000, 2
  store i32 %1001, i32* %x, align 4
  %1002 = load i32, i32* %y, align 4
  %1003 = sdiv i32 %1002, 2
  store i32 %1003, i32* %y, align 4
  %1004 = load i32, i32* %i, align 4
  %1005 = add i32 %1004, 1
  store i32 %1005, i32* %i, align 4
  br label %w_c118
w_n118:
  br label %if_n117
if_n117:
  %1006 = load i32, i32* %ans, align 4
  store i32 %1006, i32* %c, align 4
  %1007 = load i32, i32* %sum, align 4
  store i32 %1007, i32* %al, align 4
  br label %w_c110
w_n110:
  %1008 = load i32, i32* %al, align 4
  store i32 %1008, i32* %ans, align 4
  %1009 = load i32, i32* %ans, align 4
  store i32 %1009, i32* %ml, align 4
  %1010 = load i32, i32* %mr, align 4
  store i32 %1010, i32* %x, align 4
  store i32 1, i32* %y, align 4
  %1011 = load i32, i32* %y, align 4
  %1012 = icmp sge i32 %1011, 15
  br i1 %1012, label %if_t120, label %if_f120
if_t120:
  %1013 = load i32, i32* %x, align 4
  %1014 = icmp slt i32 %1013, 0
  br i1 %1014, label %if_t121, label %if_f121
if_t121:
  store i32 65535, i32* %ans, align 4
  br label %if_n121
if_f121:
  store i32 0, i32* %ans, align 4
  br label %if_n121
if_n121:
  br label %if_n120
if_f120:
  %1015 = load i32, i32* %y, align 4
  %1016 = icmp sgt i32 %1015, 0
  br i1 %1016, label %if_t122, label %if_f122
if_t122:
  %1017 = load i32, i32* %x, align 4
  %1018 = icmp sgt i32 %1017, 32767
  br i1 %1018, label %if_t123, label %if_f123
if_t123:
  %1019 = load i32, i32* %x, align 4
  %1020 = load i32, i32* %y, align 4
  %1021 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1020
  %1022 = load i32, i32* %1021, align 4
  %1023 = sdiv i32 %1019, %1022
  store i32 %1023, i32* %x, align 4
  %1024 = load i32, i32* %x, align 4
  %1025 = add i32 %1024, 65536
  %1026 = load i32, i32* %y, align 4
  %1027 = sub i32 15, %1026
  %1028 = add i32 %1027, 1
  %1029 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1028
  %1030 = load i32, i32* %1029, align 4
  %1031 = sub i32 %1025, %1030
  store i32 %1031, i32* %ans, align 4
  br label %if_n123
if_f123:
  %1032 = load i32, i32* %x, align 4
  %1033 = load i32, i32* %y, align 4
  %1034 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1033
  %1035 = load i32, i32* %1034, align 4
  %1036 = sdiv i32 %1032, %1035
  store i32 %1036, i32* %ans, align 4
  br label %if_n123
if_n123:
  br label %if_n122
if_f122:
  %1037 = load i32, i32* %x, align 4
  store i32 %1037, i32* %ans, align 4
  br label %if_n122
if_n122:
  br label %if_n120
if_n120:
  %1038 = load i32, i32* %ans, align 4
  store i32 %1038, i32* %mr, align 4
  br label %w_c96
w_n96:
  %1039 = load i32, i32* %mres, align 4
  store i32 %1039, i32* %ans, align 4
  %1040 = load i32, i32* %ans, align 4
  store i32 %1040, i32* %pl, align 4
  %1041 = load i32, i32* %pr, align 4
  store i32 %1041, i32* %x, align 4
  store i32 1, i32* %y, align 4
  %1042 = load i32, i32* %y, align 4
  %1043 = icmp sge i32 %1042, 15
  br i1 %1043, label %if_t124, label %if_f124
if_t124:
  %1044 = load i32, i32* %x, align 4
  %1045 = icmp slt i32 %1044, 0
  br i1 %1045, label %if_t125, label %if_f125
if_t125:
  store i32 65535, i32* %ans, align 4
  br label %if_n125
if_f125:
  store i32 0, i32* %ans, align 4
  br label %if_n125
if_n125:
  br label %if_n124
if_f124:
  %1046 = load i32, i32* %y, align 4
  %1047 = icmp sgt i32 %1046, 0
  br i1 %1047, label %if_t126, label %if_f126
if_t126:
  %1048 = load i32, i32* %x, align 4
  %1049 = icmp sgt i32 %1048, 32767
  br i1 %1049, label %if_t127, label %if_f127
if_t127:
  %1050 = load i32, i32* %x, align 4
  %1051 = load i32, i32* %y, align 4
  %1052 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1051
  %1053 = load i32, i32* %1052, align 4
  %1054 = sdiv i32 %1050, %1053
  store i32 %1054, i32* %x, align 4
  %1055 = load i32, i32* %x, align 4
  %1056 = add i32 %1055, 65536
  %1057 = load i32, i32* %y, align 4
  %1058 = sub i32 15, %1057
  %1059 = add i32 %1058, 1
  %1060 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1059
  %1061 = load i32, i32* %1060, align 4
  %1062 = sub i32 %1056, %1061
  store i32 %1062, i32* %ans, align 4
  br label %if_n127
if_f127:
  %1063 = load i32, i32* %x, align 4
  %1064 = load i32, i32* %y, align 4
  %1065 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1064
  %1066 = load i32, i32* %1065, align 4
  %1067 = sdiv i32 %1063, %1066
  store i32 %1067, i32* %ans, align 4
  br label %if_n127
if_n127:
  br label %if_n126
if_f126:
  %1068 = load i32, i32* %x, align 4
  store i32 %1068, i32* %ans, align 4
  br label %if_n126
if_n126:
  br label %if_n124
if_n124:
  %1069 = load i32, i32* %ans, align 4
  store i32 %1069, i32* %pr, align 4
  br label %w_c64
w_n64:
  %1070 = load i32, i32* %pres, align 4
  store i32 %1070, i32* %ans, align 4
  %1071 = load i32, i32* %ans, align 4
  call void @putint(i32 %1071)
  call void @putch(i32 10)
  store i32 2, i32* %cur, align 4
  br label %w_c128
w_c128:
  %1074 = load i32, i32* %cur, align 4
  %1075 = icmp slt i32 %1074, 16
  br i1 %1075, label %w_b128, label %w_n128
w_b128:
  %pl = alloca i32, align 4
  store i32 2, i32* %pl, align 4
  %pr = alloca i32, align 4
  %1076 = load i32, i32* %cur, align 4
  store i32 %1076, i32* %pr, align 4
  %pres = alloca i32, align 4
  store i32 1, i32* %pres, align 4
  br label %w_c129
w_c129:
  %1077 = load i32, i32* %pr, align 4
  %1078 = icmp sgt i32 %1077, 0
  br i1 %1078, label %w_b129, label %w_n129
w_b129:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %1079 = load i32, i32* %pr, align 4
  store i32 %1079, i32* %x, align 4
  store i32 1, i32* %y, align 4
  br label %w_c130
w_c130:
  %1080 = load i32, i32* %i, align 4
  %1081 = icmp slt i32 %1080, 16
  br i1 %1081, label %w_b130, label %w_n130
w_b130:
  %1082 = load i32, i32* %x, align 4
  %1083 = srem i32 %1082, 2
  %1084 = load i32, i32* %y, align 4
  %1085 = srem i32 %1084, 2
  %1086 = icmp ne i32 %1083, 0
  %1087 = icmp ne i32 %1085, 0
  %1088 = and i1 %1086, %1087
  br i1 %1088, label %if_t131, label %if_n131
if_t131:
  %1089 = load i32, i32* %ans, align 4
  %1090 = load i32, i32* %i, align 4
  %1091 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1090
  %1092 = load i32, i32* %1091, align 4
  %1093 = mul i32 1, %1092
  %1094 = add i32 %1089, %1093
  store i32 %1094, i32* %ans, align 4
  br label %if_n131
if_n131:
  %1095 = load i32, i32* %x, align 4
  %1096 = sdiv i32 %1095, 2
  store i32 %1096, i32* %x, align 4
  %1097 = load i32, i32* %y, align 4
  %1098 = sdiv i32 %1097, 2
  store i32 %1098, i32* %y, align 4
  %1099 = load i32, i32* %i, align 4
  %1100 = add i32 %1099, 1
  store i32 %1100, i32* %i, align 4
  br label %w_c130
w_n130:
  %1101 = load i32, i32* %ans, align 4
  %1102 = icmp ne i32 %1101, 0
  br i1 %1102, label %if_t132, label %if_n132
if_t132:
  %ml = alloca i32, align 4
  %1103 = load i32, i32* %pres, align 4
  store i32 %1103, i32* %ml, align 4
  %mr = alloca i32, align 4
  %1104 = load i32, i32* %pl, align 4
  store i32 %1104, i32* %mr, align 4
  %mres = alloca i32, align 4
  store i32 0, i32* %mres, align 4
  br label %w_c133
w_c133:
  %1105 = load i32, i32* %mr, align 4
  %1106 = icmp ne i32 %1105, 0
  br i1 %1106, label %w_b133, label %w_n133
w_b133:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %1107 = load i32, i32* %mr, align 4
  store i32 %1107, i32* %x, align 4
  store i32 1, i32* %y, align 4
  br label %w_c134
w_c134:
  %1108 = load i32, i32* %i, align 4
  %1109 = icmp slt i32 %1108, 16
  br i1 %1109, label %w_b134, label %w_n134
w_b134:
  %1110 = load i32, i32* %x, align 4
  %1111 = srem i32 %1110, 2
  %1112 = load i32, i32* %y, align 4
  %1113 = srem i32 %1112, 2
  %1114 = icmp ne i32 %1111, 0
  %1115 = icmp ne i32 %1113, 0
  %1116 = and i1 %1114, %1115
  br i1 %1116, label %if_t135, label %if_n135
if_t135:
  %1117 = load i32, i32* %ans, align 4
  %1118 = load i32, i32* %i, align 4
  %1119 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1118
  %1120 = load i32, i32* %1119, align 4
  %1121 = mul i32 1, %1120
  %1122 = add i32 %1117, %1121
  store i32 %1122, i32* %ans, align 4
  br label %if_n135
if_n135:
  %1123 = load i32, i32* %x, align 4
  %1124 = sdiv i32 %1123, 2
  store i32 %1124, i32* %x, align 4
  %1125 = load i32, i32* %y, align 4
  %1126 = sdiv i32 %1125, 2
  store i32 %1126, i32* %y, align 4
  %1127 = load i32, i32* %i, align 4
  %1128 = add i32 %1127, 1
  store i32 %1128, i32* %i, align 4
  br label %w_c134
w_n134:
  %1129 = load i32, i32* %ans, align 4
  %1130 = icmp ne i32 %1129, 0
  br i1 %1130, label %if_t136, label %if_n136
if_t136:
  %al = alloca i32, align 4
  %1131 = load i32, i32* %mres, align 4
  store i32 %1131, i32* %al, align 4
  %c = alloca i32, align 4
  %1132 = load i32, i32* %ml, align 4
  store i32 %1132, i32* %c, align 4
  %sum = alloca i32, align 4
  br label %w_c137
w_c137:
  %1133 = load i32, i32* %c, align 4
  %1134 = icmp ne i32 %1133, 0
  br i1 %1134, label %w_b137, label %w_n137
w_b137:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %1135 = load i32, i32* %al, align 4
  store i32 %1135, i32* %x, align 4
  %1136 = load i32, i32* %c, align 4
  store i32 %1136, i32* %y, align 4
  br label %w_c138
w_c138:
  %1137 = load i32, i32* %i, align 4
  %1138 = icmp slt i32 %1137, 16
  br i1 %1138, label %w_b138, label %w_n138
w_b138:
  %1139 = load i32, i32* %x, align 4
  %1140 = srem i32 %1139, 2
  %1141 = icmp ne i32 %1140, 0
  br i1 %1141, label %if_t139, label %if_f139
if_t139:
  %1142 = load i32, i32* %y, align 4
  %1143 = srem i32 %1142, 2
  %1144 = icmp eq i32 %1143, 0
  br i1 %1144, label %if_t140, label %if_n140
if_t140:
  %1145 = load i32, i32* %ans, align 4
  %1146 = load i32, i32* %i, align 4
  %1147 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1146
  %1148 = load i32, i32* %1147, align 4
  %1149 = mul i32 1, %1148
  %1150 = add i32 %1145, %1149
  store i32 %1150, i32* %ans, align 4
  br label %if_n140
if_n140:
  br label %if_n139
if_f139:
  %1151 = load i32, i32* %y, align 4
  %1152 = srem i32 %1151, 2
  %1153 = icmp ne i32 %1152, 0
  br i1 %1153, label %if_t141, label %if_n141
if_t141:
  %1154 = load i32, i32* %ans, align 4
  %1155 = load i32, i32* %i, align 4
  %1156 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1155
  %1157 = load i32, i32* %1156, align 4
  %1158 = mul i32 1, %1157
  %1159 = add i32 %1154, %1158
  store i32 %1159, i32* %ans, align 4
  br label %if_n141
if_n141:
  br label %if_n139
if_n139:
  %1160 = load i32, i32* %x, align 4
  %1161 = sdiv i32 %1160, 2
  store i32 %1161, i32* %x, align 4
  %1162 = load i32, i32* %y, align 4
  %1163 = sdiv i32 %1162, 2
  store i32 %1163, i32* %y, align 4
  %1164 = load i32, i32* %i, align 4
  %1165 = add i32 %1164, 1
  store i32 %1165, i32* %i, align 4
  br label %w_c138
w_n138:
  %1166 = load i32, i32* %ans, align 4
  store i32 %1166, i32* %sum, align 4
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %1167 = load i32, i32* %al, align 4
  store i32 %1167, i32* %x, align 4
  %1168 = load i32, i32* %c, align 4
  store i32 %1168, i32* %y, align 4
  br label %w_c142
w_c142:
  %1169 = load i32, i32* %i, align 4
  %1170 = icmp slt i32 %1169, 16
  br i1 %1170, label %w_b142, label %w_n142
w_b142:
  %1171 = load i32, i32* %x, align 4
  %1172 = srem i32 %1171, 2
  %1173 = load i32, i32* %y, align 4
  %1174 = srem i32 %1173, 2
  %1175 = icmp ne i32 %1172, 0
  %1176 = icmp ne i32 %1174, 0
  %1177 = and i1 %1175, %1176
  br i1 %1177, label %if_t143, label %if_n143
if_t143:
  %1178 = load i32, i32* %ans, align 4
  %1179 = load i32, i32* %i, align 4
  %1180 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1179
  %1181 = load i32, i32* %1180, align 4
  %1182 = mul i32 1, %1181
  %1183 = add i32 %1178, %1182
  store i32 %1183, i32* %ans, align 4
  br label %if_n143
if_n143:
  %1184 = load i32, i32* %x, align 4
  %1185 = sdiv i32 %1184, 2
  store i32 %1185, i32* %x, align 4
  %1186 = load i32, i32* %y, align 4
  %1187 = sdiv i32 %1186, 2
  store i32 %1187, i32* %y, align 4
  %1188 = load i32, i32* %i, align 4
  %1189 = add i32 %1188, 1
  store i32 %1189, i32* %i, align 4
  br label %w_c142
w_n142:
  %1190 = load i32, i32* %ans, align 4
  store i32 %1190, i32* %c, align 4
  %1191 = icmp sgt i32 1, 15
  br i1 %1191, label %if_t144, label %if_f144
if_t144:
  store i32 0, i32* %ans, align 4
  br label %if_n144
if_f144:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %1192 = load i32, i32* %c, align 4
  %1193 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %1194 = load i32, i32* %1193, align 4
  %1195 = mul i32 %1192, %1194
  store i32 %1195, i32* %x, align 4
  store i32 65535, i32* %y, align 4
  br label %w_c145
w_c145:
  %1196 = load i32, i32* %i, align 4
  %1197 = icmp slt i32 %1196, 16
  br i1 %1197, label %w_b145, label %w_n145
w_b145:
  %1198 = load i32, i32* %x, align 4
  %1199 = srem i32 %1198, 2
  %1200 = load i32, i32* %y, align 4
  %1201 = srem i32 %1200, 2
  %1202 = icmp ne i32 %1199, 0
  %1203 = icmp ne i32 %1201, 0
  %1204 = and i1 %1202, %1203
  br i1 %1204, label %if_t146, label %if_n146
if_t146:
  %1205 = load i32, i32* %ans, align 4
  %1206 = load i32, i32* %i, align 4
  %1207 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1206
  %1208 = load i32, i32* %1207, align 4
  %1209 = mul i32 1, %1208
  %1210 = add i32 %1205, %1209
  store i32 %1210, i32* %ans, align 4
  br label %if_n146
if_n146:
  %1211 = load i32, i32* %x, align 4
  %1212 = sdiv i32 %1211, 2
  store i32 %1212, i32* %x, align 4
  %1213 = load i32, i32* %y, align 4
  %1214 = sdiv i32 %1213, 2
  store i32 %1214, i32* %y, align 4
  %1215 = load i32, i32* %i, align 4
  %1216 = add i32 %1215, 1
  store i32 %1216, i32* %i, align 4
  br label %w_c145
w_n145:
  br label %if_n144
if_n144:
  %1217 = load i32, i32* %ans, align 4
  store i32 %1217, i32* %c, align 4
  %1218 = load i32, i32* %sum, align 4
  store i32 %1218, i32* %al, align 4
  br label %w_c137
w_n137:
  %1219 = load i32, i32* %al, align 4
  store i32 %1219, i32* %ans, align 4
  %1220 = load i32, i32* %ans, align 4
  store i32 %1220, i32* %mres, align 4
  br label %if_n136
if_n136:
  %al = alloca i32, align 4
  %1221 = load i32, i32* %ml, align 4
  store i32 %1221, i32* %al, align 4
  %c = alloca i32, align 4
  %1222 = load i32, i32* %ml, align 4
  store i32 %1222, i32* %c, align 4
  %sum = alloca i32, align 4
  br label %w_c147
w_c147:
  %1223 = load i32, i32* %c, align 4
  %1224 = icmp ne i32 %1223, 0
  br i1 %1224, label %w_b147, label %w_n147
w_b147:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %1225 = load i32, i32* %al, align 4
  store i32 %1225, i32* %x, align 4
  %1226 = load i32, i32* %c, align 4
  store i32 %1226, i32* %y, align 4
  br label %w_c148
w_c148:
  %1227 = load i32, i32* %i, align 4
  %1228 = icmp slt i32 %1227, 16
  br i1 %1228, label %w_b148, label %w_n148
w_b148:
  %1229 = load i32, i32* %x, align 4
  %1230 = srem i32 %1229, 2
  %1231 = icmp ne i32 %1230, 0
  br i1 %1231, label %if_t149, label %if_f149
if_t149:
  %1232 = load i32, i32* %y, align 4
  %1233 = srem i32 %1232, 2
  %1234 = icmp eq i32 %1233, 0
  br i1 %1234, label %if_t150, label %if_n150
if_t150:
  %1235 = load i32, i32* %ans, align 4
  %1236 = load i32, i32* %i, align 4
  %1237 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1236
  %1238 = load i32, i32* %1237, align 4
  %1239 = mul i32 1, %1238
  %1240 = add i32 %1235, %1239
  store i32 %1240, i32* %ans, align 4
  br label %if_n150
if_n150:
  br label %if_n149
if_f149:
  %1241 = load i32, i32* %y, align 4
  %1242 = srem i32 %1241, 2
  %1243 = icmp ne i32 %1242, 0
  br i1 %1243, label %if_t151, label %if_n151
if_t151:
  %1244 = load i32, i32* %ans, align 4
  %1245 = load i32, i32* %i, align 4
  %1246 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1245
  %1247 = load i32, i32* %1246, align 4
  %1248 = mul i32 1, %1247
  %1249 = add i32 %1244, %1248
  store i32 %1249, i32* %ans, align 4
  br label %if_n151
if_n151:
  br label %if_n149
if_n149:
  %1250 = load i32, i32* %x, align 4
  %1251 = sdiv i32 %1250, 2
  store i32 %1251, i32* %x, align 4
  %1252 = load i32, i32* %y, align 4
  %1253 = sdiv i32 %1252, 2
  store i32 %1253, i32* %y, align 4
  %1254 = load i32, i32* %i, align 4
  %1255 = add i32 %1254, 1
  store i32 %1255, i32* %i, align 4
  br label %w_c148
w_n148:
  %1256 = load i32, i32* %ans, align 4
  store i32 %1256, i32* %sum, align 4
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %1257 = load i32, i32* %al, align 4
  store i32 %1257, i32* %x, align 4
  %1258 = load i32, i32* %c, align 4
  store i32 %1258, i32* %y, align 4
  br label %w_c152
w_c152:
  %1259 = load i32, i32* %i, align 4
  %1260 = icmp slt i32 %1259, 16
  br i1 %1260, label %w_b152, label %w_n152
w_b152:
  %1261 = load i32, i32* %x, align 4
  %1262 = srem i32 %1261, 2
  %1263 = load i32, i32* %y, align 4
  %1264 = srem i32 %1263, 2
  %1265 = icmp ne i32 %1262, 0
  %1266 = icmp ne i32 %1264, 0
  %1267 = and i1 %1265, %1266
  br i1 %1267, label %if_t153, label %if_n153
if_t153:
  %1268 = load i32, i32* %ans, align 4
  %1269 = load i32, i32* %i, align 4
  %1270 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1269
  %1271 = load i32, i32* %1270, align 4
  %1272 = mul i32 1, %1271
  %1273 = add i32 %1268, %1272
  store i32 %1273, i32* %ans, align 4
  br label %if_n153
if_n153:
  %1274 = load i32, i32* %x, align 4
  %1275 = sdiv i32 %1274, 2
  store i32 %1275, i32* %x, align 4
  %1276 = load i32, i32* %y, align 4
  %1277 = sdiv i32 %1276, 2
  store i32 %1277, i32* %y, align 4
  %1278 = load i32, i32* %i, align 4
  %1279 = add i32 %1278, 1
  store i32 %1279, i32* %i, align 4
  br label %w_c152
w_n152:
  %1280 = load i32, i32* %ans, align 4
  store i32 %1280, i32* %c, align 4
  %1281 = icmp sgt i32 1, 15
  br i1 %1281, label %if_t154, label %if_f154
if_t154:
  store i32 0, i32* %ans, align 4
  br label %if_n154
if_f154:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %1282 = load i32, i32* %c, align 4
  %1283 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %1284 = load i32, i32* %1283, align 4
  %1285 = mul i32 %1282, %1284
  store i32 %1285, i32* %x, align 4
  store i32 65535, i32* %y, align 4
  br label %w_c155
w_c155:
  %1286 = load i32, i32* %i, align 4
  %1287 = icmp slt i32 %1286, 16
  br i1 %1287, label %w_b155, label %w_n155
w_b155:
  %1288 = load i32, i32* %x, align 4
  %1289 = srem i32 %1288, 2
  %1290 = load i32, i32* %y, align 4
  %1291 = srem i32 %1290, 2
  %1292 = icmp ne i32 %1289, 0
  %1293 = icmp ne i32 %1291, 0
  %1294 = and i1 %1292, %1293
  br i1 %1294, label %if_t156, label %if_n156
if_t156:
  %1295 = load i32, i32* %ans, align 4
  %1296 = load i32, i32* %i, align 4
  %1297 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1296
  %1298 = load i32, i32* %1297, align 4
  %1299 = mul i32 1, %1298
  %1300 = add i32 %1295, %1299
  store i32 %1300, i32* %ans, align 4
  br label %if_n156
if_n156:
  %1301 = load i32, i32* %x, align 4
  %1302 = sdiv i32 %1301, 2
  store i32 %1302, i32* %x, align 4
  %1303 = load i32, i32* %y, align 4
  %1304 = sdiv i32 %1303, 2
  store i32 %1304, i32* %y, align 4
  %1305 = load i32, i32* %i, align 4
  %1306 = add i32 %1305, 1
  store i32 %1306, i32* %i, align 4
  br label %w_c155
w_n155:
  br label %if_n154
if_n154:
  %1307 = load i32, i32* %ans, align 4
  store i32 %1307, i32* %c, align 4
  %1308 = load i32, i32* %sum, align 4
  store i32 %1308, i32* %al, align 4
  br label %w_c147
w_n147:
  %1309 = load i32, i32* %al, align 4
  store i32 %1309, i32* %ans, align 4
  %1310 = load i32, i32* %ans, align 4
  store i32 %1310, i32* %ml, align 4
  %1311 = load i32, i32* %mr, align 4
  store i32 %1311, i32* %x, align 4
  store i32 1, i32* %y, align 4
  %1312 = load i32, i32* %y, align 4
  %1313 = icmp sge i32 %1312, 15
  br i1 %1313, label %if_t157, label %if_f157
if_t157:
  %1314 = load i32, i32* %x, align 4
  %1315 = icmp slt i32 %1314, 0
  br i1 %1315, label %if_t158, label %if_f158
if_t158:
  store i32 65535, i32* %ans, align 4
  br label %if_n158
if_f158:
  store i32 0, i32* %ans, align 4
  br label %if_n158
if_n158:
  br label %if_n157
if_f157:
  %1316 = load i32, i32* %y, align 4
  %1317 = icmp sgt i32 %1316, 0
  br i1 %1317, label %if_t159, label %if_f159
if_t159:
  %1318 = load i32, i32* %x, align 4
  %1319 = icmp sgt i32 %1318, 32767
  br i1 %1319, label %if_t160, label %if_f160
if_t160:
  %1320 = load i32, i32* %x, align 4
  %1321 = load i32, i32* %y, align 4
  %1322 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1321
  %1323 = load i32, i32* %1322, align 4
  %1324 = sdiv i32 %1320, %1323
  store i32 %1324, i32* %x, align 4
  %1325 = load i32, i32* %x, align 4
  %1326 = add i32 %1325, 65536
  %1327 = load i32, i32* %y, align 4
  %1328 = sub i32 15, %1327
  %1329 = add i32 %1328, 1
  %1330 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1329
  %1331 = load i32, i32* %1330, align 4
  %1332 = sub i32 %1326, %1331
  store i32 %1332, i32* %ans, align 4
  br label %if_n160
if_f160:
  %1333 = load i32, i32* %x, align 4
  %1334 = load i32, i32* %y, align 4
  %1335 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1334
  %1336 = load i32, i32* %1335, align 4
  %1337 = sdiv i32 %1333, %1336
  store i32 %1337, i32* %ans, align 4
  br label %if_n160
if_n160:
  br label %if_n159
if_f159:
  %1338 = load i32, i32* %x, align 4
  store i32 %1338, i32* %ans, align 4
  br label %if_n159
if_n159:
  br label %if_n157
if_n157:
  %1339 = load i32, i32* %ans, align 4
  store i32 %1339, i32* %mr, align 4
  br label %w_c133
w_n133:
  %1340 = load i32, i32* %mres, align 4
  store i32 %1340, i32* %ans, align 4
  %1341 = load i32, i32* %ans, align 4
  store i32 %1341, i32* %pres, align 4
  br label %if_n132
if_n132:
  %ml = alloca i32, align 4
  %1342 = load i32, i32* %pl, align 4
  store i32 %1342, i32* %ml, align 4
  %mr = alloca i32, align 4
  %1343 = load i32, i32* %pl, align 4
  store i32 %1343, i32* %mr, align 4
  %mres = alloca i32, align 4
  store i32 0, i32* %mres, align 4
  br label %w_c161
w_c161:
  %1344 = load i32, i32* %mr, align 4
  %1345 = icmp ne i32 %1344, 0
  br i1 %1345, label %w_b161, label %w_n161
w_b161:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %1346 = load i32, i32* %mr, align 4
  store i32 %1346, i32* %x, align 4
  store i32 1, i32* %y, align 4
  br label %w_c162
w_c162:
  %1347 = load i32, i32* %i, align 4
  %1348 = icmp slt i32 %1347, 16
  br i1 %1348, label %w_b162, label %w_n162
w_b162:
  %1349 = load i32, i32* %x, align 4
  %1350 = srem i32 %1349, 2
  %1351 = load i32, i32* %y, align 4
  %1352 = srem i32 %1351, 2
  %1353 = icmp ne i32 %1350, 0
  %1354 = icmp ne i32 %1352, 0
  %1355 = and i1 %1353, %1354
  br i1 %1355, label %if_t163, label %if_n163
if_t163:
  %1356 = load i32, i32* %ans, align 4
  %1357 = load i32, i32* %i, align 4
  %1358 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1357
  %1359 = load i32, i32* %1358, align 4
  %1360 = mul i32 1, %1359
  %1361 = add i32 %1356, %1360
  store i32 %1361, i32* %ans, align 4
  br label %if_n163
if_n163:
  %1362 = load i32, i32* %x, align 4
  %1363 = sdiv i32 %1362, 2
  store i32 %1363, i32* %x, align 4
  %1364 = load i32, i32* %y, align 4
  %1365 = sdiv i32 %1364, 2
  store i32 %1365, i32* %y, align 4
  %1366 = load i32, i32* %i, align 4
  %1367 = add i32 %1366, 1
  store i32 %1367, i32* %i, align 4
  br label %w_c162
w_n162:
  %1368 = load i32, i32* %ans, align 4
  %1369 = icmp ne i32 %1368, 0
  br i1 %1369, label %if_t164, label %if_n164
if_t164:
  %al = alloca i32, align 4
  %1370 = load i32, i32* %mres, align 4
  store i32 %1370, i32* %al, align 4
  %c = alloca i32, align 4
  %1371 = load i32, i32* %ml, align 4
  store i32 %1371, i32* %c, align 4
  %sum = alloca i32, align 4
  br label %w_c165
w_c165:
  %1372 = load i32, i32* %c, align 4
  %1373 = icmp ne i32 %1372, 0
  br i1 %1373, label %w_b165, label %w_n165
w_b165:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %1374 = load i32, i32* %al, align 4
  store i32 %1374, i32* %x, align 4
  %1375 = load i32, i32* %c, align 4
  store i32 %1375, i32* %y, align 4
  br label %w_c166
w_c166:
  %1376 = load i32, i32* %i, align 4
  %1377 = icmp slt i32 %1376, 16
  br i1 %1377, label %w_b166, label %w_n166
w_b166:
  %1378 = load i32, i32* %x, align 4
  %1379 = srem i32 %1378, 2
  %1380 = icmp ne i32 %1379, 0
  br i1 %1380, label %if_t167, label %if_f167
if_t167:
  %1381 = load i32, i32* %y, align 4
  %1382 = srem i32 %1381, 2
  %1383 = icmp eq i32 %1382, 0
  br i1 %1383, label %if_t168, label %if_n168
if_t168:
  %1384 = load i32, i32* %ans, align 4
  %1385 = load i32, i32* %i, align 4
  %1386 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1385
  %1387 = load i32, i32* %1386, align 4
  %1388 = mul i32 1, %1387
  %1389 = add i32 %1384, %1388
  store i32 %1389, i32* %ans, align 4
  br label %if_n168
if_n168:
  br label %if_n167
if_f167:
  %1390 = load i32, i32* %y, align 4
  %1391 = srem i32 %1390, 2
  %1392 = icmp ne i32 %1391, 0
  br i1 %1392, label %if_t169, label %if_n169
if_t169:
  %1393 = load i32, i32* %ans, align 4
  %1394 = load i32, i32* %i, align 4
  %1395 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1394
  %1396 = load i32, i32* %1395, align 4
  %1397 = mul i32 1, %1396
  %1398 = add i32 %1393, %1397
  store i32 %1398, i32* %ans, align 4
  br label %if_n169
if_n169:
  br label %if_n167
if_n167:
  %1399 = load i32, i32* %x, align 4
  %1400 = sdiv i32 %1399, 2
  store i32 %1400, i32* %x, align 4
  %1401 = load i32, i32* %y, align 4
  %1402 = sdiv i32 %1401, 2
  store i32 %1402, i32* %y, align 4
  %1403 = load i32, i32* %i, align 4
  %1404 = add i32 %1403, 1
  store i32 %1404, i32* %i, align 4
  br label %w_c166
w_n166:
  %1405 = load i32, i32* %ans, align 4
  store i32 %1405, i32* %sum, align 4
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %1406 = load i32, i32* %al, align 4
  store i32 %1406, i32* %x, align 4
  %1407 = load i32, i32* %c, align 4
  store i32 %1407, i32* %y, align 4
  br label %w_c170
w_c170:
  %1408 = load i32, i32* %i, align 4
  %1409 = icmp slt i32 %1408, 16
  br i1 %1409, label %w_b170, label %w_n170
w_b170:
  %1410 = load i32, i32* %x, align 4
  %1411 = srem i32 %1410, 2
  %1412 = load i32, i32* %y, align 4
  %1413 = srem i32 %1412, 2
  %1414 = icmp ne i32 %1411, 0
  %1415 = icmp ne i32 %1413, 0
  %1416 = and i1 %1414, %1415
  br i1 %1416, label %if_t171, label %if_n171
if_t171:
  %1417 = load i32, i32* %ans, align 4
  %1418 = load i32, i32* %i, align 4
  %1419 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1418
  %1420 = load i32, i32* %1419, align 4
  %1421 = mul i32 1, %1420
  %1422 = add i32 %1417, %1421
  store i32 %1422, i32* %ans, align 4
  br label %if_n171
if_n171:
  %1423 = load i32, i32* %x, align 4
  %1424 = sdiv i32 %1423, 2
  store i32 %1424, i32* %x, align 4
  %1425 = load i32, i32* %y, align 4
  %1426 = sdiv i32 %1425, 2
  store i32 %1426, i32* %y, align 4
  %1427 = load i32, i32* %i, align 4
  %1428 = add i32 %1427, 1
  store i32 %1428, i32* %i, align 4
  br label %w_c170
w_n170:
  %1429 = load i32, i32* %ans, align 4
  store i32 %1429, i32* %c, align 4
  %1430 = icmp sgt i32 1, 15
  br i1 %1430, label %if_t172, label %if_f172
if_t172:
  store i32 0, i32* %ans, align 4
  br label %if_n172
if_f172:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %1431 = load i32, i32* %c, align 4
  %1432 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %1433 = load i32, i32* %1432, align 4
  %1434 = mul i32 %1431, %1433
  store i32 %1434, i32* %x, align 4
  store i32 65535, i32* %y, align 4
  br label %w_c173
w_c173:
  %1435 = load i32, i32* %i, align 4
  %1436 = icmp slt i32 %1435, 16
  br i1 %1436, label %w_b173, label %w_n173
w_b173:
  %1437 = load i32, i32* %x, align 4
  %1438 = srem i32 %1437, 2
  %1439 = load i32, i32* %y, align 4
  %1440 = srem i32 %1439, 2
  %1441 = icmp ne i32 %1438, 0
  %1442 = icmp ne i32 %1440, 0
  %1443 = and i1 %1441, %1442
  br i1 %1443, label %if_t174, label %if_n174
if_t174:
  %1444 = load i32, i32* %ans, align 4
  %1445 = load i32, i32* %i, align 4
  %1446 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1445
  %1447 = load i32, i32* %1446, align 4
  %1448 = mul i32 1, %1447
  %1449 = add i32 %1444, %1448
  store i32 %1449, i32* %ans, align 4
  br label %if_n174
if_n174:
  %1450 = load i32, i32* %x, align 4
  %1451 = sdiv i32 %1450, 2
  store i32 %1451, i32* %x, align 4
  %1452 = load i32, i32* %y, align 4
  %1453 = sdiv i32 %1452, 2
  store i32 %1453, i32* %y, align 4
  %1454 = load i32, i32* %i, align 4
  %1455 = add i32 %1454, 1
  store i32 %1455, i32* %i, align 4
  br label %w_c173
w_n173:
  br label %if_n172
if_n172:
  %1456 = load i32, i32* %ans, align 4
  store i32 %1456, i32* %c, align 4
  %1457 = load i32, i32* %sum, align 4
  store i32 %1457, i32* %al, align 4
  br label %w_c165
w_n165:
  %1458 = load i32, i32* %al, align 4
  store i32 %1458, i32* %ans, align 4
  %1459 = load i32, i32* %ans, align 4
  store i32 %1459, i32* %mres, align 4
  br label %if_n164
if_n164:
  %al = alloca i32, align 4
  %1460 = load i32, i32* %ml, align 4
  store i32 %1460, i32* %al, align 4
  %c = alloca i32, align 4
  %1461 = load i32, i32* %ml, align 4
  store i32 %1461, i32* %c, align 4
  %sum = alloca i32, align 4
  br label %w_c175
w_c175:
  %1462 = load i32, i32* %c, align 4
  %1463 = icmp ne i32 %1462, 0
  br i1 %1463, label %w_b175, label %w_n175
w_b175:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %1464 = load i32, i32* %al, align 4
  store i32 %1464, i32* %x, align 4
  %1465 = load i32, i32* %c, align 4
  store i32 %1465, i32* %y, align 4
  br label %w_c176
w_c176:
  %1466 = load i32, i32* %i, align 4
  %1467 = icmp slt i32 %1466, 16
  br i1 %1467, label %w_b176, label %w_n176
w_b176:
  %1468 = load i32, i32* %x, align 4
  %1469 = srem i32 %1468, 2
  %1470 = icmp ne i32 %1469, 0
  br i1 %1470, label %if_t177, label %if_f177
if_t177:
  %1471 = load i32, i32* %y, align 4
  %1472 = srem i32 %1471, 2
  %1473 = icmp eq i32 %1472, 0
  br i1 %1473, label %if_t178, label %if_n178
if_t178:
  %1474 = load i32, i32* %ans, align 4
  %1475 = load i32, i32* %i, align 4
  %1476 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1475
  %1477 = load i32, i32* %1476, align 4
  %1478 = mul i32 1, %1477
  %1479 = add i32 %1474, %1478
  store i32 %1479, i32* %ans, align 4
  br label %if_n178
if_n178:
  br label %if_n177
if_f177:
  %1480 = load i32, i32* %y, align 4
  %1481 = srem i32 %1480, 2
  %1482 = icmp ne i32 %1481, 0
  br i1 %1482, label %if_t179, label %if_n179
if_t179:
  %1483 = load i32, i32* %ans, align 4
  %1484 = load i32, i32* %i, align 4
  %1485 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1484
  %1486 = load i32, i32* %1485, align 4
  %1487 = mul i32 1, %1486
  %1488 = add i32 %1483, %1487
  store i32 %1488, i32* %ans, align 4
  br label %if_n179
if_n179:
  br label %if_n177
if_n177:
  %1489 = load i32, i32* %x, align 4
  %1490 = sdiv i32 %1489, 2
  store i32 %1490, i32* %x, align 4
  %1491 = load i32, i32* %y, align 4
  %1492 = sdiv i32 %1491, 2
  store i32 %1492, i32* %y, align 4
  %1493 = load i32, i32* %i, align 4
  %1494 = add i32 %1493, 1
  store i32 %1494, i32* %i, align 4
  br label %w_c176
w_n176:
  %1495 = load i32, i32* %ans, align 4
  store i32 %1495, i32* %sum, align 4
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %1496 = load i32, i32* %al, align 4
  store i32 %1496, i32* %x, align 4
  %1497 = load i32, i32* %c, align 4
  store i32 %1497, i32* %y, align 4
  br label %w_c180
w_c180:
  %1498 = load i32, i32* %i, align 4
  %1499 = icmp slt i32 %1498, 16
  br i1 %1499, label %w_b180, label %w_n180
w_b180:
  %1500 = load i32, i32* %x, align 4
  %1501 = srem i32 %1500, 2
  %1502 = load i32, i32* %y, align 4
  %1503 = srem i32 %1502, 2
  %1504 = icmp ne i32 %1501, 0
  %1505 = icmp ne i32 %1503, 0
  %1506 = and i1 %1504, %1505
  br i1 %1506, label %if_t181, label %if_n181
if_t181:
  %1507 = load i32, i32* %ans, align 4
  %1508 = load i32, i32* %i, align 4
  %1509 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1508
  %1510 = load i32, i32* %1509, align 4
  %1511 = mul i32 1, %1510
  %1512 = add i32 %1507, %1511
  store i32 %1512, i32* %ans, align 4
  br label %if_n181
if_n181:
  %1513 = load i32, i32* %x, align 4
  %1514 = sdiv i32 %1513, 2
  store i32 %1514, i32* %x, align 4
  %1515 = load i32, i32* %y, align 4
  %1516 = sdiv i32 %1515, 2
  store i32 %1516, i32* %y, align 4
  %1517 = load i32, i32* %i, align 4
  %1518 = add i32 %1517, 1
  store i32 %1518, i32* %i, align 4
  br label %w_c180
w_n180:
  %1519 = load i32, i32* %ans, align 4
  store i32 %1519, i32* %c, align 4
  %1520 = icmp sgt i32 1, 15
  br i1 %1520, label %if_t182, label %if_f182
if_t182:
  store i32 0, i32* %ans, align 4
  br label %if_n182
if_f182:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %1521 = load i32, i32* %c, align 4
  %1522 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %1523 = load i32, i32* %1522, align 4
  %1524 = mul i32 %1521, %1523
  store i32 %1524, i32* %x, align 4
  store i32 65535, i32* %y, align 4
  br label %w_c183
w_c183:
  %1525 = load i32, i32* %i, align 4
  %1526 = icmp slt i32 %1525, 16
  br i1 %1526, label %w_b183, label %w_n183
w_b183:
  %1527 = load i32, i32* %x, align 4
  %1528 = srem i32 %1527, 2
  %1529 = load i32, i32* %y, align 4
  %1530 = srem i32 %1529, 2
  %1531 = icmp ne i32 %1528, 0
  %1532 = icmp ne i32 %1530, 0
  %1533 = and i1 %1531, %1532
  br i1 %1533, label %if_t184, label %if_n184
if_t184:
  %1534 = load i32, i32* %ans, align 4
  %1535 = load i32, i32* %i, align 4
  %1536 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1535
  %1537 = load i32, i32* %1536, align 4
  %1538 = mul i32 1, %1537
  %1539 = add i32 %1534, %1538
  store i32 %1539, i32* %ans, align 4
  br label %if_n184
if_n184:
  %1540 = load i32, i32* %x, align 4
  %1541 = sdiv i32 %1540, 2
  store i32 %1541, i32* %x, align 4
  %1542 = load i32, i32* %y, align 4
  %1543 = sdiv i32 %1542, 2
  store i32 %1543, i32* %y, align 4
  %1544 = load i32, i32* %i, align 4
  %1545 = add i32 %1544, 1
  store i32 %1545, i32* %i, align 4
  br label %w_c183
w_n183:
  br label %if_n182
if_n182:
  %1546 = load i32, i32* %ans, align 4
  store i32 %1546, i32* %c, align 4
  %1547 = load i32, i32* %sum, align 4
  store i32 %1547, i32* %al, align 4
  br label %w_c175
w_n175:
  %1548 = load i32, i32* %al, align 4
  store i32 %1548, i32* %ans, align 4
  %1549 = load i32, i32* %ans, align 4
  store i32 %1549, i32* %ml, align 4
  %1550 = load i32, i32* %mr, align 4
  store i32 %1550, i32* %x, align 4
  store i32 1, i32* %y, align 4
  %1551 = load i32, i32* %y, align 4
  %1552 = icmp sge i32 %1551, 15
  br i1 %1552, label %if_t185, label %if_f185
if_t185:
  %1553 = load i32, i32* %x, align 4
  %1554 = icmp slt i32 %1553, 0
  br i1 %1554, label %if_t186, label %if_f186
if_t186:
  store i32 65535, i32* %ans, align 4
  br label %if_n186
if_f186:
  store i32 0, i32* %ans, align 4
  br label %if_n186
if_n186:
  br label %if_n185
if_f185:
  %1555 = load i32, i32* %y, align 4
  %1556 = icmp sgt i32 %1555, 0
  br i1 %1556, label %if_t187, label %if_f187
if_t187:
  %1557 = load i32, i32* %x, align 4
  %1558 = icmp sgt i32 %1557, 32767
  br i1 %1558, label %if_t188, label %if_f188
if_t188:
  %1559 = load i32, i32* %x, align 4
  %1560 = load i32, i32* %y, align 4
  %1561 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1560
  %1562 = load i32, i32* %1561, align 4
  %1563 = sdiv i32 %1559, %1562
  store i32 %1563, i32* %x, align 4
  %1564 = load i32, i32* %x, align 4
  %1565 = add i32 %1564, 65536
  %1566 = load i32, i32* %y, align 4
  %1567 = sub i32 15, %1566
  %1568 = add i32 %1567, 1
  %1569 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1568
  %1570 = load i32, i32* %1569, align 4
  %1571 = sub i32 %1565, %1570
  store i32 %1571, i32* %ans, align 4
  br label %if_n188
if_f188:
  %1572 = load i32, i32* %x, align 4
  %1573 = load i32, i32* %y, align 4
  %1574 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1573
  %1575 = load i32, i32* %1574, align 4
  %1576 = sdiv i32 %1572, %1575
  store i32 %1576, i32* %ans, align 4
  br label %if_n188
if_n188:
  br label %if_n187
if_f187:
  %1577 = load i32, i32* %x, align 4
  store i32 %1577, i32* %ans, align 4
  br label %if_n187
if_n187:
  br label %if_n185
if_n185:
  %1578 = load i32, i32* %ans, align 4
  store i32 %1578, i32* %mr, align 4
  br label %w_c161
w_n161:
  %1579 = load i32, i32* %mres, align 4
  store i32 %1579, i32* %ans, align 4
  %1580 = load i32, i32* %ans, align 4
  store i32 %1580, i32* %pl, align 4
  %1581 = load i32, i32* %pr, align 4
  store i32 %1581, i32* %x, align 4
  store i32 1, i32* %y, align 4
  %1582 = load i32, i32* %y, align 4
  %1583 = icmp sge i32 %1582, 15
  br i1 %1583, label %if_t189, label %if_f189
if_t189:
  %1584 = load i32, i32* %x, align 4
  %1585 = icmp slt i32 %1584, 0
  br i1 %1585, label %if_t190, label %if_f190
if_t190:
  store i32 65535, i32* %ans, align 4
  br label %if_n190
if_f190:
  store i32 0, i32* %ans, align 4
  br label %if_n190
if_n190:
  br label %if_n189
if_f189:
  %1586 = load i32, i32* %y, align 4
  %1587 = icmp sgt i32 %1586, 0
  br i1 %1587, label %if_t191, label %if_f191
if_t191:
  %1588 = load i32, i32* %x, align 4
  %1589 = icmp sgt i32 %1588, 32767
  br i1 %1589, label %if_t192, label %if_f192
if_t192:
  %1590 = load i32, i32* %x, align 4
  %1591 = load i32, i32* %y, align 4
  %1592 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1591
  %1593 = load i32, i32* %1592, align 4
  %1594 = sdiv i32 %1590, %1593
  store i32 %1594, i32* %x, align 4
  %1595 = load i32, i32* %x, align 4
  %1596 = add i32 %1595, 65536
  %1597 = load i32, i32* %y, align 4
  %1598 = sub i32 15, %1597
  %1599 = add i32 %1598, 1
  %1600 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1599
  %1601 = load i32, i32* %1600, align 4
  %1602 = sub i32 %1596, %1601
  store i32 %1602, i32* %ans, align 4
  br label %if_n192
if_f192:
  %1603 = load i32, i32* %x, align 4
  %1604 = load i32, i32* %y, align 4
  %1605 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1604
  %1606 = load i32, i32* %1605, align 4
  %1607 = sdiv i32 %1603, %1606
  store i32 %1607, i32* %ans, align 4
  br label %if_n192
if_n192:
  br label %if_n191
if_f191:
  %1608 = load i32, i32* %x, align 4
  store i32 %1608, i32* %ans, align 4
  br label %if_n191
if_n191:
  br label %if_n189
if_n189:
  %1609 = load i32, i32* %ans, align 4
  store i32 %1609, i32* %pr, align 4
  br label %w_c129
w_n129:
  %1610 = load i32, i32* %pres, align 4
  store i32 %1610, i32* %ans, align 4
  %1611 = load i32, i32* %ans, align 4
  call void @putint(i32 %1611)
  call void @putch(i32 10)
  %1614 = load i32, i32* %cur, align 4
  %1615 = add i32 %1614, 1
  store i32 %1615, i32* %cur, align 4
  br label %w_c128
w_n128:
  store i32 0, i32* %cur, align 4
  br label %w_c193
w_c193:
  %1616 = load i32, i32* %cur, align 4
  %1617 = icmp slt i32 %1616, 16
  br i1 %1617, label %w_b193, label %w_n193
w_b193:
  %pl = alloca i32, align 4
  store i32 2, i32* %pl, align 4
  %pr = alloca i32, align 4
  %1618 = load i32, i32* %cur, align 4
  store i32 %1618, i32* %pr, align 4
  %pres = alloca i32, align 4
  store i32 1, i32* %pres, align 4
  br label %w_c194
w_c194:
  %1619 = load i32, i32* %pr, align 4
  %1620 = icmp sgt i32 %1619, 0
  br i1 %1620, label %w_b194, label %w_n194
w_b194:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %1621 = load i32, i32* %pr, align 4
  store i32 %1621, i32* %x, align 4
  store i32 1, i32* %y, align 4
  br label %w_c195
w_c195:
  %1622 = load i32, i32* %i, align 4
  %1623 = icmp slt i32 %1622, 16
  br i1 %1623, label %w_b195, label %w_n195
w_b195:
  %1624 = load i32, i32* %x, align 4
  %1625 = srem i32 %1624, 2
  %1626 = load i32, i32* %y, align 4
  %1627 = srem i32 %1626, 2
  %1628 = icmp ne i32 %1625, 0
  %1629 = icmp ne i32 %1627, 0
  %1630 = and i1 %1628, %1629
  br i1 %1630, label %if_t196, label %if_n196
if_t196:
  %1631 = load i32, i32* %ans, align 4
  %1632 = load i32, i32* %i, align 4
  %1633 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1632
  %1634 = load i32, i32* %1633, align 4
  %1635 = mul i32 1, %1634
  %1636 = add i32 %1631, %1635
  store i32 %1636, i32* %ans, align 4
  br label %if_n196
if_n196:
  %1637 = load i32, i32* %x, align 4
  %1638 = sdiv i32 %1637, 2
  store i32 %1638, i32* %x, align 4
  %1639 = load i32, i32* %y, align 4
  %1640 = sdiv i32 %1639, 2
  store i32 %1640, i32* %y, align 4
  %1641 = load i32, i32* %i, align 4
  %1642 = add i32 %1641, 1
  store i32 %1642, i32* %i, align 4
  br label %w_c195
w_n195:
  %1643 = load i32, i32* %ans, align 4
  %1644 = icmp ne i32 %1643, 0
  br i1 %1644, label %if_t197, label %if_n197
if_t197:
  %ml = alloca i32, align 4
  %1645 = load i32, i32* %pres, align 4
  store i32 %1645, i32* %ml, align 4
  %mr = alloca i32, align 4
  %1646 = load i32, i32* %pl, align 4
  store i32 %1646, i32* %mr, align 4
  %mres = alloca i32, align 4
  store i32 0, i32* %mres, align 4
  br label %w_c198
w_c198:
  %1647 = load i32, i32* %mr, align 4
  %1648 = icmp ne i32 %1647, 0
  br i1 %1648, label %w_b198, label %w_n198
w_b198:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %1649 = load i32, i32* %mr, align 4
  store i32 %1649, i32* %x, align 4
  store i32 1, i32* %y, align 4
  br label %w_c199
w_c199:
  %1650 = load i32, i32* %i, align 4
  %1651 = icmp slt i32 %1650, 16
  br i1 %1651, label %w_b199, label %w_n199
w_b199:
  %1652 = load i32, i32* %x, align 4
  %1653 = srem i32 %1652, 2
  %1654 = load i32, i32* %y, align 4
  %1655 = srem i32 %1654, 2
  %1656 = icmp ne i32 %1653, 0
  %1657 = icmp ne i32 %1655, 0
  %1658 = and i1 %1656, %1657
  br i1 %1658, label %if_t200, label %if_n200
if_t200:
  %1659 = load i32, i32* %ans, align 4
  %1660 = load i32, i32* %i, align 4
  %1661 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1660
  %1662 = load i32, i32* %1661, align 4
  %1663 = mul i32 1, %1662
  %1664 = add i32 %1659, %1663
  store i32 %1664, i32* %ans, align 4
  br label %if_n200
if_n200:
  %1665 = load i32, i32* %x, align 4
  %1666 = sdiv i32 %1665, 2
  store i32 %1666, i32* %x, align 4
  %1667 = load i32, i32* %y, align 4
  %1668 = sdiv i32 %1667, 2
  store i32 %1668, i32* %y, align 4
  %1669 = load i32, i32* %i, align 4
  %1670 = add i32 %1669, 1
  store i32 %1670, i32* %i, align 4
  br label %w_c199
w_n199:
  %1671 = load i32, i32* %ans, align 4
  %1672 = icmp ne i32 %1671, 0
  br i1 %1672, label %if_t201, label %if_n201
if_t201:
  %al = alloca i32, align 4
  %1673 = load i32, i32* %mres, align 4
  store i32 %1673, i32* %al, align 4
  %c = alloca i32, align 4
  %1674 = load i32, i32* %ml, align 4
  store i32 %1674, i32* %c, align 4
  %sum = alloca i32, align 4
  br label %w_c202
w_c202:
  %1675 = load i32, i32* %c, align 4
  %1676 = icmp ne i32 %1675, 0
  br i1 %1676, label %w_b202, label %w_n202
w_b202:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %1677 = load i32, i32* %al, align 4
  store i32 %1677, i32* %x, align 4
  %1678 = load i32, i32* %c, align 4
  store i32 %1678, i32* %y, align 4
  br label %w_c203
w_c203:
  %1679 = load i32, i32* %i, align 4
  %1680 = icmp slt i32 %1679, 16
  br i1 %1680, label %w_b203, label %w_n203
w_b203:
  %1681 = load i32, i32* %x, align 4
  %1682 = srem i32 %1681, 2
  %1683 = icmp ne i32 %1682, 0
  br i1 %1683, label %if_t204, label %if_f204
if_t204:
  %1684 = load i32, i32* %y, align 4
  %1685 = srem i32 %1684, 2
  %1686 = icmp eq i32 %1685, 0
  br i1 %1686, label %if_t205, label %if_n205
if_t205:
  %1687 = load i32, i32* %ans, align 4
  %1688 = load i32, i32* %i, align 4
  %1689 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1688
  %1690 = load i32, i32* %1689, align 4
  %1691 = mul i32 1, %1690
  %1692 = add i32 %1687, %1691
  store i32 %1692, i32* %ans, align 4
  br label %if_n205
if_n205:
  br label %if_n204
if_f204:
  %1693 = load i32, i32* %y, align 4
  %1694 = srem i32 %1693, 2
  %1695 = icmp ne i32 %1694, 0
  br i1 %1695, label %if_t206, label %if_n206
if_t206:
  %1696 = load i32, i32* %ans, align 4
  %1697 = load i32, i32* %i, align 4
  %1698 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1697
  %1699 = load i32, i32* %1698, align 4
  %1700 = mul i32 1, %1699
  %1701 = add i32 %1696, %1700
  store i32 %1701, i32* %ans, align 4
  br label %if_n206
if_n206:
  br label %if_n204
if_n204:
  %1702 = load i32, i32* %x, align 4
  %1703 = sdiv i32 %1702, 2
  store i32 %1703, i32* %x, align 4
  %1704 = load i32, i32* %y, align 4
  %1705 = sdiv i32 %1704, 2
  store i32 %1705, i32* %y, align 4
  %1706 = load i32, i32* %i, align 4
  %1707 = add i32 %1706, 1
  store i32 %1707, i32* %i, align 4
  br label %w_c203
w_n203:
  %1708 = load i32, i32* %ans, align 4
  store i32 %1708, i32* %sum, align 4
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %1709 = load i32, i32* %al, align 4
  store i32 %1709, i32* %x, align 4
  %1710 = load i32, i32* %c, align 4
  store i32 %1710, i32* %y, align 4
  br label %w_c207
w_c207:
  %1711 = load i32, i32* %i, align 4
  %1712 = icmp slt i32 %1711, 16
  br i1 %1712, label %w_b207, label %w_n207
w_b207:
  %1713 = load i32, i32* %x, align 4
  %1714 = srem i32 %1713, 2
  %1715 = load i32, i32* %y, align 4
  %1716 = srem i32 %1715, 2
  %1717 = icmp ne i32 %1714, 0
  %1718 = icmp ne i32 %1716, 0
  %1719 = and i1 %1717, %1718
  br i1 %1719, label %if_t208, label %if_n208
if_t208:
  %1720 = load i32, i32* %ans, align 4
  %1721 = load i32, i32* %i, align 4
  %1722 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1721
  %1723 = load i32, i32* %1722, align 4
  %1724 = mul i32 1, %1723
  %1725 = add i32 %1720, %1724
  store i32 %1725, i32* %ans, align 4
  br label %if_n208
if_n208:
  %1726 = load i32, i32* %x, align 4
  %1727 = sdiv i32 %1726, 2
  store i32 %1727, i32* %x, align 4
  %1728 = load i32, i32* %y, align 4
  %1729 = sdiv i32 %1728, 2
  store i32 %1729, i32* %y, align 4
  %1730 = load i32, i32* %i, align 4
  %1731 = add i32 %1730, 1
  store i32 %1731, i32* %i, align 4
  br label %w_c207
w_n207:
  %1732 = load i32, i32* %ans, align 4
  store i32 %1732, i32* %c, align 4
  %1733 = icmp sgt i32 1, 15
  br i1 %1733, label %if_t209, label %if_f209
if_t209:
  store i32 0, i32* %ans, align 4
  br label %if_n209
if_f209:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %1734 = load i32, i32* %c, align 4
  %1735 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %1736 = load i32, i32* %1735, align 4
  %1737 = mul i32 %1734, %1736
  store i32 %1737, i32* %x, align 4
  store i32 65535, i32* %y, align 4
  br label %w_c210
w_c210:
  %1738 = load i32, i32* %i, align 4
  %1739 = icmp slt i32 %1738, 16
  br i1 %1739, label %w_b210, label %w_n210
w_b210:
  %1740 = load i32, i32* %x, align 4
  %1741 = srem i32 %1740, 2
  %1742 = load i32, i32* %y, align 4
  %1743 = srem i32 %1742, 2
  %1744 = icmp ne i32 %1741, 0
  %1745 = icmp ne i32 %1743, 0
  %1746 = and i1 %1744, %1745
  br i1 %1746, label %if_t211, label %if_n211
if_t211:
  %1747 = load i32, i32* %ans, align 4
  %1748 = load i32, i32* %i, align 4
  %1749 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1748
  %1750 = load i32, i32* %1749, align 4
  %1751 = mul i32 1, %1750
  %1752 = add i32 %1747, %1751
  store i32 %1752, i32* %ans, align 4
  br label %if_n211
if_n211:
  %1753 = load i32, i32* %x, align 4
  %1754 = sdiv i32 %1753, 2
  store i32 %1754, i32* %x, align 4
  %1755 = load i32, i32* %y, align 4
  %1756 = sdiv i32 %1755, 2
  store i32 %1756, i32* %y, align 4
  %1757 = load i32, i32* %i, align 4
  %1758 = add i32 %1757, 1
  store i32 %1758, i32* %i, align 4
  br label %w_c210
w_n210:
  br label %if_n209
if_n209:
  %1759 = load i32, i32* %ans, align 4
  store i32 %1759, i32* %c, align 4
  %1760 = load i32, i32* %sum, align 4
  store i32 %1760, i32* %al, align 4
  br label %w_c202
w_n202:
  %1761 = load i32, i32* %al, align 4
  store i32 %1761, i32* %ans, align 4
  %1762 = load i32, i32* %ans, align 4
  store i32 %1762, i32* %mres, align 4
  br label %if_n201
if_n201:
  %al = alloca i32, align 4
  %1763 = load i32, i32* %ml, align 4
  store i32 %1763, i32* %al, align 4
  %c = alloca i32, align 4
  %1764 = load i32, i32* %ml, align 4
  store i32 %1764, i32* %c, align 4
  %sum = alloca i32, align 4
  br label %w_c212
w_c212:
  %1765 = load i32, i32* %c, align 4
  %1766 = icmp ne i32 %1765, 0
  br i1 %1766, label %w_b212, label %w_n212
w_b212:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %1767 = load i32, i32* %al, align 4
  store i32 %1767, i32* %x, align 4
  %1768 = load i32, i32* %c, align 4
  store i32 %1768, i32* %y, align 4
  br label %w_c213
w_c213:
  %1769 = load i32, i32* %i, align 4
  %1770 = icmp slt i32 %1769, 16
  br i1 %1770, label %w_b213, label %w_n213
w_b213:
  %1771 = load i32, i32* %x, align 4
  %1772 = srem i32 %1771, 2
  %1773 = icmp ne i32 %1772, 0
  br i1 %1773, label %if_t214, label %if_f214
if_t214:
  %1774 = load i32, i32* %y, align 4
  %1775 = srem i32 %1774, 2
  %1776 = icmp eq i32 %1775, 0
  br i1 %1776, label %if_t215, label %if_n215
if_t215:
  %1777 = load i32, i32* %ans, align 4
  %1778 = load i32, i32* %i, align 4
  %1779 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1778
  %1780 = load i32, i32* %1779, align 4
  %1781 = mul i32 1, %1780
  %1782 = add i32 %1777, %1781
  store i32 %1782, i32* %ans, align 4
  br label %if_n215
if_n215:
  br label %if_n214
if_f214:
  %1783 = load i32, i32* %y, align 4
  %1784 = srem i32 %1783, 2
  %1785 = icmp ne i32 %1784, 0
  br i1 %1785, label %if_t216, label %if_n216
if_t216:
  %1786 = load i32, i32* %ans, align 4
  %1787 = load i32, i32* %i, align 4
  %1788 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1787
  %1789 = load i32, i32* %1788, align 4
  %1790 = mul i32 1, %1789
  %1791 = add i32 %1786, %1790
  store i32 %1791, i32* %ans, align 4
  br label %if_n216
if_n216:
  br label %if_n214
if_n214:
  %1792 = load i32, i32* %x, align 4
  %1793 = sdiv i32 %1792, 2
  store i32 %1793, i32* %x, align 4
  %1794 = load i32, i32* %y, align 4
  %1795 = sdiv i32 %1794, 2
  store i32 %1795, i32* %y, align 4
  %1796 = load i32, i32* %i, align 4
  %1797 = add i32 %1796, 1
  store i32 %1797, i32* %i, align 4
  br label %w_c213
w_n213:
  %1798 = load i32, i32* %ans, align 4
  store i32 %1798, i32* %sum, align 4
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %1799 = load i32, i32* %al, align 4
  store i32 %1799, i32* %x, align 4
  %1800 = load i32, i32* %c, align 4
  store i32 %1800, i32* %y, align 4
  br label %w_c217
w_c217:
  %1801 = load i32, i32* %i, align 4
  %1802 = icmp slt i32 %1801, 16
  br i1 %1802, label %w_b217, label %w_n217
w_b217:
  %1803 = load i32, i32* %x, align 4
  %1804 = srem i32 %1803, 2
  %1805 = load i32, i32* %y, align 4
  %1806 = srem i32 %1805, 2
  %1807 = icmp ne i32 %1804, 0
  %1808 = icmp ne i32 %1806, 0
  %1809 = and i1 %1807, %1808
  br i1 %1809, label %if_t218, label %if_n218
if_t218:
  %1810 = load i32, i32* %ans, align 4
  %1811 = load i32, i32* %i, align 4
  %1812 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1811
  %1813 = load i32, i32* %1812, align 4
  %1814 = mul i32 1, %1813
  %1815 = add i32 %1810, %1814
  store i32 %1815, i32* %ans, align 4
  br label %if_n218
if_n218:
  %1816 = load i32, i32* %x, align 4
  %1817 = sdiv i32 %1816, 2
  store i32 %1817, i32* %x, align 4
  %1818 = load i32, i32* %y, align 4
  %1819 = sdiv i32 %1818, 2
  store i32 %1819, i32* %y, align 4
  %1820 = load i32, i32* %i, align 4
  %1821 = add i32 %1820, 1
  store i32 %1821, i32* %i, align 4
  br label %w_c217
w_n217:
  %1822 = load i32, i32* %ans, align 4
  store i32 %1822, i32* %c, align 4
  %1823 = icmp sgt i32 1, 15
  br i1 %1823, label %if_t219, label %if_f219
if_t219:
  store i32 0, i32* %ans, align 4
  br label %if_n219
if_f219:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %1824 = load i32, i32* %c, align 4
  %1825 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %1826 = load i32, i32* %1825, align 4
  %1827 = mul i32 %1824, %1826
  store i32 %1827, i32* %x, align 4
  store i32 65535, i32* %y, align 4
  br label %w_c220
w_c220:
  %1828 = load i32, i32* %i, align 4
  %1829 = icmp slt i32 %1828, 16
  br i1 %1829, label %w_b220, label %w_n220
w_b220:
  %1830 = load i32, i32* %x, align 4
  %1831 = srem i32 %1830, 2
  %1832 = load i32, i32* %y, align 4
  %1833 = srem i32 %1832, 2
  %1834 = icmp ne i32 %1831, 0
  %1835 = icmp ne i32 %1833, 0
  %1836 = and i1 %1834, %1835
  br i1 %1836, label %if_t221, label %if_n221
if_t221:
  %1837 = load i32, i32* %ans, align 4
  %1838 = load i32, i32* %i, align 4
  %1839 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1838
  %1840 = load i32, i32* %1839, align 4
  %1841 = mul i32 1, %1840
  %1842 = add i32 %1837, %1841
  store i32 %1842, i32* %ans, align 4
  br label %if_n221
if_n221:
  %1843 = load i32, i32* %x, align 4
  %1844 = sdiv i32 %1843, 2
  store i32 %1844, i32* %x, align 4
  %1845 = load i32, i32* %y, align 4
  %1846 = sdiv i32 %1845, 2
  store i32 %1846, i32* %y, align 4
  %1847 = load i32, i32* %i, align 4
  %1848 = add i32 %1847, 1
  store i32 %1848, i32* %i, align 4
  br label %w_c220
w_n220:
  br label %if_n219
if_n219:
  %1849 = load i32, i32* %ans, align 4
  store i32 %1849, i32* %c, align 4
  %1850 = load i32, i32* %sum, align 4
  store i32 %1850, i32* %al, align 4
  br label %w_c212
w_n212:
  %1851 = load i32, i32* %al, align 4
  store i32 %1851, i32* %ans, align 4
  %1852 = load i32, i32* %ans, align 4
  store i32 %1852, i32* %ml, align 4
  %1853 = load i32, i32* %mr, align 4
  store i32 %1853, i32* %x, align 4
  store i32 1, i32* %y, align 4
  %1854 = load i32, i32* %y, align 4
  %1855 = icmp sge i32 %1854, 15
  br i1 %1855, label %if_t222, label %if_f222
if_t222:
  %1856 = load i32, i32* %x, align 4
  %1857 = icmp slt i32 %1856, 0
  br i1 %1857, label %if_t223, label %if_f223
if_t223:
  store i32 65535, i32* %ans, align 4
  br label %if_n223
if_f223:
  store i32 0, i32* %ans, align 4
  br label %if_n223
if_n223:
  br label %if_n222
if_f222:
  %1858 = load i32, i32* %y, align 4
  %1859 = icmp sgt i32 %1858, 0
  br i1 %1859, label %if_t224, label %if_f224
if_t224:
  %1860 = load i32, i32* %x, align 4
  %1861 = icmp sgt i32 %1860, 32767
  br i1 %1861, label %if_t225, label %if_f225
if_t225:
  %1862 = load i32, i32* %x, align 4
  %1863 = load i32, i32* %y, align 4
  %1864 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1863
  %1865 = load i32, i32* %1864, align 4
  %1866 = sdiv i32 %1862, %1865
  store i32 %1866, i32* %x, align 4
  %1867 = load i32, i32* %x, align 4
  %1868 = add i32 %1867, 65536
  %1869 = load i32, i32* %y, align 4
  %1870 = sub i32 15, %1869
  %1871 = add i32 %1870, 1
  %1872 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1871
  %1873 = load i32, i32* %1872, align 4
  %1874 = sub i32 %1868, %1873
  store i32 %1874, i32* %ans, align 4
  br label %if_n225
if_f225:
  %1875 = load i32, i32* %x, align 4
  %1876 = load i32, i32* %y, align 4
  %1877 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1876
  %1878 = load i32, i32* %1877, align 4
  %1879 = sdiv i32 %1875, %1878
  store i32 %1879, i32* %ans, align 4
  br label %if_n225
if_n225:
  br label %if_n224
if_f224:
  %1880 = load i32, i32* %x, align 4
  store i32 %1880, i32* %ans, align 4
  br label %if_n224
if_n224:
  br label %if_n222
if_n222:
  %1881 = load i32, i32* %ans, align 4
  store i32 %1881, i32* %mr, align 4
  br label %w_c198
w_n198:
  %1882 = load i32, i32* %mres, align 4
  store i32 %1882, i32* %ans, align 4
  %1883 = load i32, i32* %ans, align 4
  store i32 %1883, i32* %pres, align 4
  br label %if_n197
if_n197:
  %ml = alloca i32, align 4
  %1884 = load i32, i32* %pl, align 4
  store i32 %1884, i32* %ml, align 4
  %mr = alloca i32, align 4
  %1885 = load i32, i32* %pl, align 4
  store i32 %1885, i32* %mr, align 4
  %mres = alloca i32, align 4
  store i32 0, i32* %mres, align 4
  br label %w_c226
w_c226:
  %1886 = load i32, i32* %mr, align 4
  %1887 = icmp ne i32 %1886, 0
  br i1 %1887, label %w_b226, label %w_n226
w_b226:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %1888 = load i32, i32* %mr, align 4
  store i32 %1888, i32* %x, align 4
  store i32 1, i32* %y, align 4
  br label %w_c227
w_c227:
  %1889 = load i32, i32* %i, align 4
  %1890 = icmp slt i32 %1889, 16
  br i1 %1890, label %w_b227, label %w_n227
w_b227:
  %1891 = load i32, i32* %x, align 4
  %1892 = srem i32 %1891, 2
  %1893 = load i32, i32* %y, align 4
  %1894 = srem i32 %1893, 2
  %1895 = icmp ne i32 %1892, 0
  %1896 = icmp ne i32 %1894, 0
  %1897 = and i1 %1895, %1896
  br i1 %1897, label %if_t228, label %if_n228
if_t228:
  %1898 = load i32, i32* %ans, align 4
  %1899 = load i32, i32* %i, align 4
  %1900 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1899
  %1901 = load i32, i32* %1900, align 4
  %1902 = mul i32 1, %1901
  %1903 = add i32 %1898, %1902
  store i32 %1903, i32* %ans, align 4
  br label %if_n228
if_n228:
  %1904 = load i32, i32* %x, align 4
  %1905 = sdiv i32 %1904, 2
  store i32 %1905, i32* %x, align 4
  %1906 = load i32, i32* %y, align 4
  %1907 = sdiv i32 %1906, 2
  store i32 %1907, i32* %y, align 4
  %1908 = load i32, i32* %i, align 4
  %1909 = add i32 %1908, 1
  store i32 %1909, i32* %i, align 4
  br label %w_c227
w_n227:
  %1910 = load i32, i32* %ans, align 4
  %1911 = icmp ne i32 %1910, 0
  br i1 %1911, label %if_t229, label %if_n229
if_t229:
  %al = alloca i32, align 4
  %1912 = load i32, i32* %mres, align 4
  store i32 %1912, i32* %al, align 4
  %c = alloca i32, align 4
  %1913 = load i32, i32* %ml, align 4
  store i32 %1913, i32* %c, align 4
  %sum = alloca i32, align 4
  br label %w_c230
w_c230:
  %1914 = load i32, i32* %c, align 4
  %1915 = icmp ne i32 %1914, 0
  br i1 %1915, label %w_b230, label %w_n230
w_b230:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %1916 = load i32, i32* %al, align 4
  store i32 %1916, i32* %x, align 4
  %1917 = load i32, i32* %c, align 4
  store i32 %1917, i32* %y, align 4
  br label %w_c231
w_c231:
  %1918 = load i32, i32* %i, align 4
  %1919 = icmp slt i32 %1918, 16
  br i1 %1919, label %w_b231, label %w_n231
w_b231:
  %1920 = load i32, i32* %x, align 4
  %1921 = srem i32 %1920, 2
  %1922 = icmp ne i32 %1921, 0
  br i1 %1922, label %if_t232, label %if_f232
if_t232:
  %1923 = load i32, i32* %y, align 4
  %1924 = srem i32 %1923, 2
  %1925 = icmp eq i32 %1924, 0
  br i1 %1925, label %if_t233, label %if_n233
if_t233:
  %1926 = load i32, i32* %ans, align 4
  %1927 = load i32, i32* %i, align 4
  %1928 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1927
  %1929 = load i32, i32* %1928, align 4
  %1930 = mul i32 1, %1929
  %1931 = add i32 %1926, %1930
  store i32 %1931, i32* %ans, align 4
  br label %if_n233
if_n233:
  br label %if_n232
if_f232:
  %1932 = load i32, i32* %y, align 4
  %1933 = srem i32 %1932, 2
  %1934 = icmp ne i32 %1933, 0
  br i1 %1934, label %if_t234, label %if_n234
if_t234:
  %1935 = load i32, i32* %ans, align 4
  %1936 = load i32, i32* %i, align 4
  %1937 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1936
  %1938 = load i32, i32* %1937, align 4
  %1939 = mul i32 1, %1938
  %1940 = add i32 %1935, %1939
  store i32 %1940, i32* %ans, align 4
  br label %if_n234
if_n234:
  br label %if_n232
if_n232:
  %1941 = load i32, i32* %x, align 4
  %1942 = sdiv i32 %1941, 2
  store i32 %1942, i32* %x, align 4
  %1943 = load i32, i32* %y, align 4
  %1944 = sdiv i32 %1943, 2
  store i32 %1944, i32* %y, align 4
  %1945 = load i32, i32* %i, align 4
  %1946 = add i32 %1945, 1
  store i32 %1946, i32* %i, align 4
  br label %w_c231
w_n231:
  %1947 = load i32, i32* %ans, align 4
  store i32 %1947, i32* %sum, align 4
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %1948 = load i32, i32* %al, align 4
  store i32 %1948, i32* %x, align 4
  %1949 = load i32, i32* %c, align 4
  store i32 %1949, i32* %y, align 4
  br label %w_c235
w_c235:
  %1950 = load i32, i32* %i, align 4
  %1951 = icmp slt i32 %1950, 16
  br i1 %1951, label %w_b235, label %w_n235
w_b235:
  %1952 = load i32, i32* %x, align 4
  %1953 = srem i32 %1952, 2
  %1954 = load i32, i32* %y, align 4
  %1955 = srem i32 %1954, 2
  %1956 = icmp ne i32 %1953, 0
  %1957 = icmp ne i32 %1955, 0
  %1958 = and i1 %1956, %1957
  br i1 %1958, label %if_t236, label %if_n236
if_t236:
  %1959 = load i32, i32* %ans, align 4
  %1960 = load i32, i32* %i, align 4
  %1961 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1960
  %1962 = load i32, i32* %1961, align 4
  %1963 = mul i32 1, %1962
  %1964 = add i32 %1959, %1963
  store i32 %1964, i32* %ans, align 4
  br label %if_n236
if_n236:
  %1965 = load i32, i32* %x, align 4
  %1966 = sdiv i32 %1965, 2
  store i32 %1966, i32* %x, align 4
  %1967 = load i32, i32* %y, align 4
  %1968 = sdiv i32 %1967, 2
  store i32 %1968, i32* %y, align 4
  %1969 = load i32, i32* %i, align 4
  %1970 = add i32 %1969, 1
  store i32 %1970, i32* %i, align 4
  br label %w_c235
w_n235:
  %1971 = load i32, i32* %ans, align 4
  store i32 %1971, i32* %c, align 4
  %1972 = icmp sgt i32 1, 15
  br i1 %1972, label %if_t237, label %if_f237
if_t237:
  store i32 0, i32* %ans, align 4
  br label %if_n237
if_f237:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %1973 = load i32, i32* %c, align 4
  %1974 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %1975 = load i32, i32* %1974, align 4
  %1976 = mul i32 %1973, %1975
  store i32 %1976, i32* %x, align 4
  store i32 65535, i32* %y, align 4
  br label %w_c238
w_c238:
  %1977 = load i32, i32* %i, align 4
  %1978 = icmp slt i32 %1977, 16
  br i1 %1978, label %w_b238, label %w_n238
w_b238:
  %1979 = load i32, i32* %x, align 4
  %1980 = srem i32 %1979, 2
  %1981 = load i32, i32* %y, align 4
  %1982 = srem i32 %1981, 2
  %1983 = icmp ne i32 %1980, 0
  %1984 = icmp ne i32 %1982, 0
  %1985 = and i1 %1983, %1984
  br i1 %1985, label %if_t239, label %if_n239
if_t239:
  %1986 = load i32, i32* %ans, align 4
  %1987 = load i32, i32* %i, align 4
  %1988 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %1987
  %1989 = load i32, i32* %1988, align 4
  %1990 = mul i32 1, %1989
  %1991 = add i32 %1986, %1990
  store i32 %1991, i32* %ans, align 4
  br label %if_n239
if_n239:
  %1992 = load i32, i32* %x, align 4
  %1993 = sdiv i32 %1992, 2
  store i32 %1993, i32* %x, align 4
  %1994 = load i32, i32* %y, align 4
  %1995 = sdiv i32 %1994, 2
  store i32 %1995, i32* %y, align 4
  %1996 = load i32, i32* %i, align 4
  %1997 = add i32 %1996, 1
  store i32 %1997, i32* %i, align 4
  br label %w_c238
w_n238:
  br label %if_n237
if_n237:
  %1998 = load i32, i32* %ans, align 4
  store i32 %1998, i32* %c, align 4
  %1999 = load i32, i32* %sum, align 4
  store i32 %1999, i32* %al, align 4
  br label %w_c230
w_n230:
  %2000 = load i32, i32* %al, align 4
  store i32 %2000, i32* %ans, align 4
  %2001 = load i32, i32* %ans, align 4
  store i32 %2001, i32* %mres, align 4
  br label %if_n229
if_n229:
  %al = alloca i32, align 4
  %2002 = load i32, i32* %ml, align 4
  store i32 %2002, i32* %al, align 4
  %c = alloca i32, align 4
  %2003 = load i32, i32* %ml, align 4
  store i32 %2003, i32* %c, align 4
  %sum = alloca i32, align 4
  br label %w_c240
w_c240:
  %2004 = load i32, i32* %c, align 4
  %2005 = icmp ne i32 %2004, 0
  br i1 %2005, label %w_b240, label %w_n240
w_b240:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %2006 = load i32, i32* %al, align 4
  store i32 %2006, i32* %x, align 4
  %2007 = load i32, i32* %c, align 4
  store i32 %2007, i32* %y, align 4
  br label %w_c241
w_c241:
  %2008 = load i32, i32* %i, align 4
  %2009 = icmp slt i32 %2008, 16
  br i1 %2009, label %w_b241, label %w_n241
w_b241:
  %2010 = load i32, i32* %x, align 4
  %2011 = srem i32 %2010, 2
  %2012 = icmp ne i32 %2011, 0
  br i1 %2012, label %if_t242, label %if_f242
if_t242:
  %2013 = load i32, i32* %y, align 4
  %2014 = srem i32 %2013, 2
  %2015 = icmp eq i32 %2014, 0
  br i1 %2015, label %if_t243, label %if_n243
if_t243:
  %2016 = load i32, i32* %ans, align 4
  %2017 = load i32, i32* %i, align 4
  %2018 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2017
  %2019 = load i32, i32* %2018, align 4
  %2020 = mul i32 1, %2019
  %2021 = add i32 %2016, %2020
  store i32 %2021, i32* %ans, align 4
  br label %if_n243
if_n243:
  br label %if_n242
if_f242:
  %2022 = load i32, i32* %y, align 4
  %2023 = srem i32 %2022, 2
  %2024 = icmp ne i32 %2023, 0
  br i1 %2024, label %if_t244, label %if_n244
if_t244:
  %2025 = load i32, i32* %ans, align 4
  %2026 = load i32, i32* %i, align 4
  %2027 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2026
  %2028 = load i32, i32* %2027, align 4
  %2029 = mul i32 1, %2028
  %2030 = add i32 %2025, %2029
  store i32 %2030, i32* %ans, align 4
  br label %if_n244
if_n244:
  br label %if_n242
if_n242:
  %2031 = load i32, i32* %x, align 4
  %2032 = sdiv i32 %2031, 2
  store i32 %2032, i32* %x, align 4
  %2033 = load i32, i32* %y, align 4
  %2034 = sdiv i32 %2033, 2
  store i32 %2034, i32* %y, align 4
  %2035 = load i32, i32* %i, align 4
  %2036 = add i32 %2035, 1
  store i32 %2036, i32* %i, align 4
  br label %w_c241
w_n241:
  %2037 = load i32, i32* %ans, align 4
  store i32 %2037, i32* %sum, align 4
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %2038 = load i32, i32* %al, align 4
  store i32 %2038, i32* %x, align 4
  %2039 = load i32, i32* %c, align 4
  store i32 %2039, i32* %y, align 4
  br label %w_c245
w_c245:
  %2040 = load i32, i32* %i, align 4
  %2041 = icmp slt i32 %2040, 16
  br i1 %2041, label %w_b245, label %w_n245
w_b245:
  %2042 = load i32, i32* %x, align 4
  %2043 = srem i32 %2042, 2
  %2044 = load i32, i32* %y, align 4
  %2045 = srem i32 %2044, 2
  %2046 = icmp ne i32 %2043, 0
  %2047 = icmp ne i32 %2045, 0
  %2048 = and i1 %2046, %2047
  br i1 %2048, label %if_t246, label %if_n246
if_t246:
  %2049 = load i32, i32* %ans, align 4
  %2050 = load i32, i32* %i, align 4
  %2051 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2050
  %2052 = load i32, i32* %2051, align 4
  %2053 = mul i32 1, %2052
  %2054 = add i32 %2049, %2053
  store i32 %2054, i32* %ans, align 4
  br label %if_n246
if_n246:
  %2055 = load i32, i32* %x, align 4
  %2056 = sdiv i32 %2055, 2
  store i32 %2056, i32* %x, align 4
  %2057 = load i32, i32* %y, align 4
  %2058 = sdiv i32 %2057, 2
  store i32 %2058, i32* %y, align 4
  %2059 = load i32, i32* %i, align 4
  %2060 = add i32 %2059, 1
  store i32 %2060, i32* %i, align 4
  br label %w_c245
w_n245:
  %2061 = load i32, i32* %ans, align 4
  store i32 %2061, i32* %c, align 4
  %2062 = icmp sgt i32 1, 15
  br i1 %2062, label %if_t247, label %if_f247
if_t247:
  store i32 0, i32* %ans, align 4
  br label %if_n247
if_f247:
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  %2063 = load i32, i32* %c, align 4
  %2064 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 1
  %2065 = load i32, i32* %2064, align 4
  %2066 = mul i32 %2063, %2065
  store i32 %2066, i32* %x, align 4
  store i32 65535, i32* %y, align 4
  br label %w_c248
w_c248:
  %2067 = load i32, i32* %i, align 4
  %2068 = icmp slt i32 %2067, 16
  br i1 %2068, label %w_b248, label %w_n248
w_b248:
  %2069 = load i32, i32* %x, align 4
  %2070 = srem i32 %2069, 2
  %2071 = load i32, i32* %y, align 4
  %2072 = srem i32 %2071, 2
  %2073 = icmp ne i32 %2070, 0
  %2074 = icmp ne i32 %2072, 0
  %2075 = and i1 %2073, %2074
  br i1 %2075, label %if_t249, label %if_n249
if_t249:
  %2076 = load i32, i32* %ans, align 4
  %2077 = load i32, i32* %i, align 4
  %2078 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2077
  %2079 = load i32, i32* %2078, align 4
  %2080 = mul i32 1, %2079
  %2081 = add i32 %2076, %2080
  store i32 %2081, i32* %ans, align 4
  br label %if_n249
if_n249:
  %2082 = load i32, i32* %x, align 4
  %2083 = sdiv i32 %2082, 2
  store i32 %2083, i32* %x, align 4
  %2084 = load i32, i32* %y, align 4
  %2085 = sdiv i32 %2084, 2
  store i32 %2085, i32* %y, align 4
  %2086 = load i32, i32* %i, align 4
  %2087 = add i32 %2086, 1
  store i32 %2087, i32* %i, align 4
  br label %w_c248
w_n248:
  br label %if_n247
if_n247:
  %2088 = load i32, i32* %ans, align 4
  store i32 %2088, i32* %c, align 4
  %2089 = load i32, i32* %sum, align 4
  store i32 %2089, i32* %al, align 4
  br label %w_c240
w_n240:
  %2090 = load i32, i32* %al, align 4
  store i32 %2090, i32* %ans, align 4
  %2091 = load i32, i32* %ans, align 4
  store i32 %2091, i32* %ml, align 4
  %2092 = load i32, i32* %mr, align 4
  store i32 %2092, i32* %x, align 4
  store i32 1, i32* %y, align 4
  %2093 = load i32, i32* %y, align 4
  %2094 = icmp sge i32 %2093, 15
  br i1 %2094, label %if_t250, label %if_f250
if_t250:
  %2095 = load i32, i32* %x, align 4
  %2096 = icmp slt i32 %2095, 0
  br i1 %2096, label %if_t251, label %if_f251
if_t251:
  store i32 65535, i32* %ans, align 4
  br label %if_n251
if_f251:
  store i32 0, i32* %ans, align 4
  br label %if_n251
if_n251:
  br label %if_n250
if_f250:
  %2097 = load i32, i32* %y, align 4
  %2098 = icmp sgt i32 %2097, 0
  br i1 %2098, label %if_t252, label %if_f252
if_t252:
  %2099 = load i32, i32* %x, align 4
  %2100 = icmp sgt i32 %2099, 32767
  br i1 %2100, label %if_t253, label %if_f253
if_t253:
  %2101 = load i32, i32* %x, align 4
  %2102 = load i32, i32* %y, align 4
  %2103 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2102
  %2104 = load i32, i32* %2103, align 4
  %2105 = sdiv i32 %2101, %2104
  store i32 %2105, i32* %x, align 4
  %2106 = load i32, i32* %x, align 4
  %2107 = add i32 %2106, 65536
  %2108 = load i32, i32* %y, align 4
  %2109 = sub i32 15, %2108
  %2110 = add i32 %2109, 1
  %2111 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2110
  %2112 = load i32, i32* %2111, align 4
  %2113 = sub i32 %2107, %2112
  store i32 %2113, i32* %ans, align 4
  br label %if_n253
if_f253:
  %2114 = load i32, i32* %x, align 4
  %2115 = load i32, i32* %y, align 4
  %2116 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2115
  %2117 = load i32, i32* %2116, align 4
  %2118 = sdiv i32 %2114, %2117
  store i32 %2118, i32* %ans, align 4
  br label %if_n253
if_n253:
  br label %if_n252
if_f252:
  %2119 = load i32, i32* %x, align 4
  store i32 %2119, i32* %ans, align 4
  br label %if_n252
if_n252:
  br label %if_n250
if_n250:
  %2120 = load i32, i32* %ans, align 4
  store i32 %2120, i32* %mr, align 4
  br label %w_c226
w_n226:
  %2121 = load i32, i32* %mres, align 4
  store i32 %2121, i32* %ans, align 4
  %2122 = load i32, i32* %ans, align 4
  store i32 %2122, i32* %pl, align 4
  %2123 = load i32, i32* %pr, align 4
  store i32 %2123, i32* %x, align 4
  store i32 1, i32* %y, align 4
  %2124 = load i32, i32* %y, align 4
  %2125 = icmp sge i32 %2124, 15
  br i1 %2125, label %if_t254, label %if_f254
if_t254:
  %2126 = load i32, i32* %x, align 4
  %2127 = icmp slt i32 %2126, 0
  br i1 %2127, label %if_t255, label %if_f255
if_t255:
  store i32 65535, i32* %ans, align 4
  br label %if_n255
if_f255:
  store i32 0, i32* %ans, align 4
  br label %if_n255
if_n255:
  br label %if_n254
if_f254:
  %2128 = load i32, i32* %y, align 4
  %2129 = icmp sgt i32 %2128, 0
  br i1 %2129, label %if_t256, label %if_f256
if_t256:
  %2130 = load i32, i32* %x, align 4
  %2131 = icmp sgt i32 %2130, 32767
  br i1 %2131, label %if_t257, label %if_f257
if_t257:
  %2132 = load i32, i32* %x, align 4
  %2133 = load i32, i32* %y, align 4
  %2134 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2133
  %2135 = load i32, i32* %2134, align 4
  %2136 = sdiv i32 %2132, %2135
  store i32 %2136, i32* %x, align 4
  %2137 = load i32, i32* %x, align 4
  %2138 = add i32 %2137, 65536
  %2139 = load i32, i32* %y, align 4
  %2140 = sub i32 15, %2139
  %2141 = add i32 %2140, 1
  %2142 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2141
  %2143 = load i32, i32* %2142, align 4
  %2144 = sub i32 %2138, %2143
  store i32 %2144, i32* %ans, align 4
  br label %if_n257
if_f257:
  %2145 = load i32, i32* %x, align 4
  %2146 = load i32, i32* %y, align 4
  %2147 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2146
  %2148 = load i32, i32* %2147, align 4
  %2149 = sdiv i32 %2145, %2148
  store i32 %2149, i32* %ans, align 4
  br label %if_n257
if_n257:
  br label %if_n256
if_f256:
  %2150 = load i32, i32* %x, align 4
  store i32 %2150, i32* %ans, align 4
  br label %if_n256
if_n256:
  br label %if_n254
if_n254:
  %2151 = load i32, i32* %ans, align 4
  store i32 %2151, i32* %pr, align 4
  br label %w_c194
w_n194:
  %2152 = load i32, i32* %pres, align 4
  store i32 %2152, i32* %ans, align 4
  %2153 = load i32, i32* %cur, align 4
  %2154 = getelementptr [16 x i32], [16 x i32]* @SHIFT_TABLE, i32 0, i32 %2153
  %2155 = load i32, i32* %2154, align 4
  %2156 = load i32, i32* %ans, align 4
  %2157 = icmp ne i32 %2155, %2156
  br i1 %2157, label %if_t258, label %if_n258
if_t258:
  ret i32 1
if_n258:
  %2158 = load i32, i32* %cur, align 4
  %2159 = add i32 %2158, 1
  store i32 %2159, i32* %cur, align 4
  br label %w_c193
w_n193:
  ret i32 0
}

declare void @putint(i32)

declare void @putch(i32)

define i32 @main() {
entry:
  %0 = call i32 @long_func()
  ret i32 %0
}

