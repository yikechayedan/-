; ModuleID = 'module'
source_filename = "module"

@a1 = global i32 1, align 4
@a2 = global i32 2, align 4
@a3 = global i32 3, align 4
@a4 = global i32 4, align 4
@a5 = global i32 5, align 4
@a6 = global i32 6, align 4
@a7 = global i32 7, align 4
@a8 = global i32 8, align 4
@a9 = global i32 9, align 4
@a10 = global i32 10, align 4
@a11 = global i32 11, align 4
@a12 = global i32 12, align 4
@a13 = global i32 13, align 4
@a14 = global i32 14, align 4
@a15 = global i32 15, align 4
@a16 = global i32 16, align 4
@a17 = global i32 1, align 4
@a18 = global i32 2, align 4
@a19 = global i32 3, align 4
@a20 = global i32 4, align 4
@a21 = global i32 5, align 4
@a22 = global i32 6, align 4
@a23 = global i32 7, align 4
@a24 = global i32 8, align 4
@a25 = global i32 9, align 4
@a26 = global i32 10, align 4
@a27 = global i32 11, align 4
@a28 = global i32 12, align 4
@a29 = global i32 13, align 4
@a30 = global i32 14, align 4
@a31 = global i32 15, align 4
@a32 = global i32 16, align 4

define i32 @func(i32 %arg0, i32 %arg1) {
entry:
  %a_0 = alloca i32, align 4
  store i32 %arg0, i32* %a_0, align 4
  %b_1 = alloca i32, align 4
  store i32 %arg1, i32* %b_1, align 4
  %var_2 = alloca i32, align 4
  %0 = load i32, i32* %var_2, align 4
  %1 = load i32, i32* %a_0, align 4
  %2 = load i32, i32* %b_1, align 4
  %3 = add i32 %1, %2
  store i32 %3, i32* %var_2, align 4
  %var_3 = alloca i32, align 4
  %var_4 = alloca i32, align 4
  %var_5 = alloca i32, align 4
  %var_6 = alloca i32, align 4
  %var_7 = alloca i32, align 4
  %var_8 = alloca i32, align 4
  %var_9 = alloca i32, align 4
  %var_10 = alloca i32, align 4
  %var_11 = alloca i32, align 4
  %var_12 = alloca i32, align 4
  %var_13 = alloca i32, align 4
  %var_14 = alloca i32, align 4
  %var_15 = alloca i32, align 4
  %var_16 = alloca i32, align 4
  %var_17 = alloca i32, align 4
  %var_18 = alloca i32, align 4
  %var_19 = alloca i32, align 4
  %var_20 = alloca i32, align 4
  %var_21 = alloca i32, align 4
  %var_22 = alloca i32, align 4
  %var_23 = alloca i32, align 4
  %var_24 = alloca i32, align 4
  %var_25 = alloca i32, align 4
  %var_26 = alloca i32, align 4
  %var_27 = alloca i32, align 4
  %var_28 = alloca i32, align 4
  %var_29 = alloca i32, align 4
  %var_30 = alloca i32, align 4
  %var_31 = alloca i32, align 4
  %var_32 = alloca i32, align 4
  %var_33 = alloca i32, align 4
  %var_34 = alloca i32, align 4
  %var_35 = alloca i32, align 4
  %var_36 = alloca i32, align 4
  %var_37 = alloca i32, align 4
  %var_38 = alloca i32, align 4
  %4 = load i32, i32* %var_3, align 4
  %5 = call i32 @getint()
  store i32 %5, i32* %var_3, align 4
  %6 = load i32, i32* %var_4, align 4
  %7 = call i32 @getint()
  store i32 %7, i32* %var_4, align 4
  %8 = load i32, i32* %var_5, align 4
  %9 = call i32 @getint()
  store i32 %9, i32* %var_5, align 4
  %10 = load i32, i32* %var_6, align 4
  %11 = call i32 @getint()
  store i32 %11, i32* %var_6, align 4
  %12 = load i32, i32* %var_7, align 4
  %13 = load i32, i32* %var_3, align 4
  %14 = add i32 1, %13
  %15 = load i32, i32* @a1, align 4
  %16 = add i32 %14, %15
  store i32 %16, i32* %var_7, align 4
  %17 = load i32, i32* %var_8, align 4
  %18 = load i32, i32* %var_4, align 4
  %19 = add i32 2, %18
  %20 = load i32, i32* @a2, align 4
  %21 = add i32 %19, %20
  store i32 %21, i32* %var_8, align 4
  %22 = load i32, i32* %var_9, align 4
  %23 = load i32, i32* %var_5, align 4
  %24 = add i32 3, %23
  %25 = load i32, i32* @a3, align 4
  %26 = add i32 %24, %25
  store i32 %26, i32* %var_9, align 4
  %27 = load i32, i32* %var_10, align 4
  %28 = load i32, i32* %var_6, align 4
  %29 = add i32 4, %28
  %30 = load i32, i32* @a4, align 4
  %31 = add i32 %29, %30
  store i32 %31, i32* %var_10, align 4
  %32 = load i32, i32* %var_11, align 4
  %33 = load i32, i32* %var_7, align 4
  %34 = add i32 1, %33
  %35 = load i32, i32* @a5, align 4
  %36 = add i32 %34, %35
  store i32 %36, i32* %var_11, align 4
  %37 = load i32, i32* %var_12, align 4
  %38 = load i32, i32* %var_8, align 4
  %39 = add i32 2, %38
  %40 = load i32, i32* @a6, align 4
  %41 = add i32 %39, %40
  store i32 %41, i32* %var_12, align 4
  %42 = load i32, i32* %var_13, align 4
  %43 = load i32, i32* %var_9, align 4
  %44 = add i32 3, %43
  %45 = load i32, i32* @a7, align 4
  %46 = add i32 %44, %45
  store i32 %46, i32* %var_13, align 4
  %47 = load i32, i32* %var_14, align 4
  %48 = load i32, i32* %var_10, align 4
  %49 = add i32 4, %48
  %50 = load i32, i32* @a8, align 4
  %51 = add i32 %49, %50
  store i32 %51, i32* %var_14, align 4
  %52 = load i32, i32* %var_15, align 4
  %53 = load i32, i32* %var_11, align 4
  %54 = add i32 1, %53
  %55 = load i32, i32* @a9, align 4
  %56 = add i32 %54, %55
  store i32 %56, i32* %var_15, align 4
  %57 = load i32, i32* %var_16, align 4
  %58 = load i32, i32* %var_12, align 4
  %59 = add i32 2, %58
  %60 = load i32, i32* @a10, align 4
  %61 = add i32 %59, %60
  store i32 %61, i32* %var_16, align 4
  %62 = load i32, i32* %var_17, align 4
  %63 = load i32, i32* %var_13, align 4
  %64 = add i32 3, %63
  %65 = load i32, i32* @a11, align 4
  %66 = add i32 %64, %65
  store i32 %66, i32* %var_17, align 4
  %67 = load i32, i32* %var_18, align 4
  %68 = load i32, i32* %var_14, align 4
  %69 = add i32 4, %68
  %70 = load i32, i32* @a12, align 4
  %71 = add i32 %69, %70
  store i32 %71, i32* %var_18, align 4
  %72 = load i32, i32* %var_19, align 4
  %73 = load i32, i32* %var_15, align 4
  %74 = add i32 1, %73
  %75 = load i32, i32* @a13, align 4
  %76 = add i32 %74, %75
  store i32 %76, i32* %var_19, align 4
  %77 = load i32, i32* %var_20, align 4
  %78 = load i32, i32* %var_16, align 4
  %79 = add i32 2, %78
  %80 = load i32, i32* @a14, align 4
  %81 = add i32 %79, %80
  store i32 %81, i32* %var_20, align 4
  %82 = load i32, i32* %var_21, align 4
  %83 = load i32, i32* %var_17, align 4
  %84 = add i32 3, %83
  %85 = load i32, i32* @a15, align 4
  %86 = add i32 %84, %85
  store i32 %86, i32* %var_21, align 4
  %87 = load i32, i32* %var_22, align 4
  %88 = load i32, i32* %var_18, align 4
  %89 = add i32 4, %88
  %90 = load i32, i32* @a16, align 4
  %91 = add i32 %89, %90
  store i32 %91, i32* %var_22, align 4
  %92 = load i32, i32* %var_23, align 4
  %93 = load i32, i32* %var_19, align 4
  %94 = add i32 1, %93
  %95 = load i32, i32* @a17, align 4
  %96 = add i32 %94, %95
  store i32 %96, i32* %var_23, align 4
  %97 = load i32, i32* %var_24, align 4
  %98 = load i32, i32* %var_20, align 4
  %99 = add i32 2, %98
  %100 = load i32, i32* @a18, align 4
  %101 = add i32 %99, %100
  store i32 %101, i32* %var_24, align 4
  %102 = load i32, i32* %var_25, align 4
  %103 = load i32, i32* %var_21, align 4
  %104 = add i32 3, %103
  %105 = load i32, i32* @a19, align 4
  %106 = add i32 %104, %105
  store i32 %106, i32* %var_25, align 4
  %107 = load i32, i32* %var_26, align 4
  %108 = load i32, i32* %var_22, align 4
  %109 = add i32 4, %108
  %110 = load i32, i32* @a20, align 4
  %111 = add i32 %109, %110
  store i32 %111, i32* %var_26, align 4
  %112 = load i32, i32* %var_27, align 4
  %113 = load i32, i32* %var_23, align 4
  %114 = add i32 1, %113
  %115 = load i32, i32* @a21, align 4
  %116 = add i32 %114, %115
  store i32 %116, i32* %var_27, align 4
  %117 = load i32, i32* %var_28, align 4
  %118 = load i32, i32* %var_24, align 4
  %119 = add i32 2, %118
  %120 = load i32, i32* @a22, align 4
  %121 = add i32 %119, %120
  store i32 %121, i32* %var_28, align 4
  %122 = load i32, i32* %var_29, align 4
  %123 = load i32, i32* %var_25, align 4
  %124 = add i32 3, %123
  %125 = load i32, i32* @a23, align 4
  %126 = add i32 %124, %125
  store i32 %126, i32* %var_29, align 4
  %127 = load i32, i32* %var_30, align 4
  %128 = load i32, i32* %var_26, align 4
  %129 = add i32 4, %128
  %130 = load i32, i32* @a24, align 4
  %131 = add i32 %129, %130
  store i32 %131, i32* %var_30, align 4
  %132 = load i32, i32* %var_31, align 4
  %133 = load i32, i32* %var_27, align 4
  %134 = add i32 1, %133
  %135 = load i32, i32* @a25, align 4
  %136 = add i32 %134, %135
  store i32 %136, i32* %var_31, align 4
  %137 = load i32, i32* %var_32, align 4
  %138 = load i32, i32* %var_28, align 4
  %139 = add i32 2, %138
  %140 = load i32, i32* @a26, align 4
  %141 = add i32 %139, %140
  store i32 %141, i32* %var_32, align 4
  %142 = load i32, i32* %var_33, align 4
  %143 = load i32, i32* %var_29, align 4
  %144 = add i32 3, %143
  %145 = load i32, i32* @a27, align 4
  %146 = add i32 %144, %145
  store i32 %146, i32* %var_33, align 4
  %147 = load i32, i32* %var_34, align 4
  %148 = load i32, i32* %var_30, align 4
  %149 = add i32 4, %148
  %150 = load i32, i32* @a28, align 4
  %151 = add i32 %149, %150
  store i32 %151, i32* %var_34, align 4
  %152 = load i32, i32* %var_35, align 4
  %153 = load i32, i32* %var_31, align 4
  %154 = add i32 1, %153
  %155 = load i32, i32* @a29, align 4
  %156 = add i32 %154, %155
  store i32 %156, i32* %var_35, align 4
  %157 = load i32, i32* %var_36, align 4
  %158 = load i32, i32* %var_32, align 4
  %159 = add i32 2, %158
  %160 = load i32, i32* @a30, align 4
  %161 = add i32 %159, %160
  store i32 %161, i32* %var_36, align 4
  %162 = load i32, i32* %var_37, align 4
  %163 = load i32, i32* %var_33, align 4
  %164 = add i32 3, %163
  %165 = load i32, i32* @a31, align 4
  %166 = add i32 %164, %165
  store i32 %166, i32* %var_37, align 4
  %167 = load i32, i32* %var_38, align 4
  %168 = load i32, i32* %var_34, align 4
  %169 = add i32 4, %168
  %170 = load i32, i32* @a32, align 4
  %171 = add i32 %169, %170
  store i32 %171, i32* %var_38, align 4
  %172 = load i32, i32* %var_2, align 4
  %173 = load i32, i32* %a_0, align 4
  %174 = load i32, i32* %b_1, align 4
  %175 = sub i32 %173, %174
  %176 = add i32 %175, 10
  store i32 %176, i32* %var_2, align 4
  %177 = load i32, i32* %var_35, align 4
  %178 = load i32, i32* %var_31, align 4
  %179 = add i32 1, %178
  %180 = load i32, i32* @a29, align 4
  %181 = add i32 %179, %180
  store i32 %181, i32* %var_35, align 4
  %182 = load i32, i32* %var_36, align 4
  %183 = load i32, i32* %var_32, align 4
  %184 = add i32 2, %183
  %185 = load i32, i32* @a30, align 4
  %186 = add i32 %184, %185
  store i32 %186, i32* %var_36, align 4
  %187 = load i32, i32* %var_37, align 4
  %188 = load i32, i32* %var_33, align 4
  %189 = add i32 3, %188
  %190 = load i32, i32* @a31, align 4
  %191 = add i32 %189, %190
  store i32 %191, i32* %var_37, align 4
  %192 = load i32, i32* %var_38, align 4
  %193 = load i32, i32* %var_34, align 4
  %194 = add i32 4, %193
  %195 = load i32, i32* @a32, align 4
  %196 = add i32 %194, %195
  store i32 %196, i32* %var_38, align 4
  %197 = load i32, i32* %var_31, align 4
  %198 = load i32, i32* %var_27, align 4
  %199 = add i32 1, %198
  %200 = load i32, i32* @a25, align 4
  %201 = add i32 %199, %200
  store i32 %201, i32* %var_31, align 4
  %202 = load i32, i32* %var_32, align 4
  %203 = load i32, i32* %var_28, align 4
  %204 = add i32 2, %203
  %205 = load i32, i32* @a26, align 4
  %206 = add i32 %204, %205
  store i32 %206, i32* %var_32, align 4
  %207 = load i32, i32* %var_33, align 4
  %208 = load i32, i32* %var_29, align 4
  %209 = add i32 3, %208
  %210 = load i32, i32* @a27, align 4
  %211 = add i32 %209, %210
  store i32 %211, i32* %var_33, align 4
  %212 = load i32, i32* %var_34, align 4
  %213 = load i32, i32* %var_30, align 4
  %214 = add i32 4, %213
  %215 = load i32, i32* @a28, align 4
  %216 = add i32 %214, %215
  store i32 %216, i32* %var_34, align 4
  %217 = load i32, i32* %var_27, align 4
  %218 = load i32, i32* %var_23, align 4
  %219 = add i32 1, %218
  %220 = load i32, i32* @a21, align 4
  %221 = add i32 %219, %220
  store i32 %221, i32* %var_27, align 4
  %222 = load i32, i32* %var_28, align 4
  %223 = load i32, i32* %var_24, align 4
  %224 = add i32 2, %223
  %225 = load i32, i32* @a22, align 4
  %226 = add i32 %224, %225
  store i32 %226, i32* %var_28, align 4
  %227 = load i32, i32* %var_29, align 4
  %228 = load i32, i32* %var_25, align 4
  %229 = add i32 3, %228
  %230 = load i32, i32* @a23, align 4
  %231 = add i32 %229, %230
  store i32 %231, i32* %var_29, align 4
  %232 = load i32, i32* %var_30, align 4
  %233 = load i32, i32* %var_26, align 4
  %234 = add i32 4, %233
  %235 = load i32, i32* @a24, align 4
  %236 = add i32 %234, %235
  store i32 %236, i32* %var_30, align 4
  %237 = load i32, i32* %var_23, align 4
  %238 = load i32, i32* %var_19, align 4
  %239 = add i32 1, %238
  %240 = load i32, i32* @a17, align 4
  %241 = add i32 %239, %240
  store i32 %241, i32* %var_23, align 4
  %242 = load i32, i32* %var_24, align 4
  %243 = load i32, i32* %var_20, align 4
  %244 = add i32 2, %243
  %245 = load i32, i32* @a18, align 4
  %246 = add i32 %244, %245
  store i32 %246, i32* %var_24, align 4
  %247 = load i32, i32* %var_25, align 4
  %248 = load i32, i32* %var_21, align 4
  %249 = add i32 3, %248
  %250 = load i32, i32* @a19, align 4
  %251 = add i32 %249, %250
  store i32 %251, i32* %var_25, align 4
  %252 = load i32, i32* %var_26, align 4
  %253 = load i32, i32* %var_22, align 4
  %254 = add i32 4, %253
  %255 = load i32, i32* @a20, align 4
  %256 = add i32 %254, %255
  store i32 %256, i32* %var_26, align 4
  %257 = load i32, i32* %var_19, align 4
  %258 = load i32, i32* %var_15, align 4
  %259 = add i32 1, %258
  %260 = load i32, i32* @a13, align 4
  %261 = add i32 %259, %260
  store i32 %261, i32* %var_19, align 4
  %262 = load i32, i32* %var_20, align 4
  %263 = load i32, i32* %var_16, align 4
  %264 = add i32 2, %263
  %265 = load i32, i32* @a14, align 4
  %266 = add i32 %264, %265
  store i32 %266, i32* %var_20, align 4
  %267 = load i32, i32* %var_21, align 4
  %268 = load i32, i32* %var_17, align 4
  %269 = add i32 3, %268
  %270 = load i32, i32* @a15, align 4
  %271 = add i32 %269, %270
  store i32 %271, i32* %var_21, align 4
  %272 = load i32, i32* %var_22, align 4
  %273 = load i32, i32* %var_18, align 4
  %274 = add i32 4, %273
  %275 = load i32, i32* @a16, align 4
  %276 = add i32 %274, %275
  store i32 %276, i32* %var_22, align 4
  %277 = load i32, i32* %var_15, align 4
  %278 = load i32, i32* %var_11, align 4
  %279 = add i32 1, %278
  %280 = load i32, i32* @a9, align 4
  %281 = add i32 %279, %280
  store i32 %281, i32* %var_15, align 4
  %282 = load i32, i32* %var_16, align 4
  %283 = load i32, i32* %var_12, align 4
  %284 = add i32 2, %283
  %285 = load i32, i32* @a10, align 4
  %286 = add i32 %284, %285
  store i32 %286, i32* %var_16, align 4
  %287 = load i32, i32* %var_17, align 4
  %288 = load i32, i32* %var_13, align 4
  %289 = add i32 3, %288
  %290 = load i32, i32* @a11, align 4
  %291 = add i32 %289, %290
  store i32 %291, i32* %var_17, align 4
  %292 = load i32, i32* %var_18, align 4
  %293 = load i32, i32* %var_14, align 4
  %294 = add i32 4, %293
  %295 = load i32, i32* @a12, align 4
  %296 = add i32 %294, %295
  store i32 %296, i32* %var_18, align 4
  %297 = load i32, i32* %var_11, align 4
  %298 = load i32, i32* %var_7, align 4
  %299 = add i32 1, %298
  %300 = load i32, i32* @a5, align 4
  %301 = add i32 %299, %300
  store i32 %301, i32* %var_11, align 4
  %302 = load i32, i32* %var_12, align 4
  %303 = load i32, i32* %var_8, align 4
  %304 = add i32 2, %303
  %305 = load i32, i32* @a6, align 4
  %306 = add i32 %304, %305
  store i32 %306, i32* %var_12, align 4
  %307 = load i32, i32* %var_13, align 4
  %308 = load i32, i32* %var_9, align 4
  %309 = add i32 3, %308
  %310 = load i32, i32* @a7, align 4
  %311 = add i32 %309, %310
  store i32 %311, i32* %var_13, align 4
  %312 = load i32, i32* %var_14, align 4
  %313 = load i32, i32* %var_10, align 4
  %314 = add i32 4, %313
  %315 = load i32, i32* @a8, align 4
  %316 = add i32 %314, %315
  store i32 %316, i32* %var_14, align 4
  %317 = load i32, i32* %var_7, align 4
  %318 = load i32, i32* %var_3, align 4
  %319 = add i32 1, %318
  %320 = load i32, i32* @a1, align 4
  %321 = add i32 %319, %320
  store i32 %321, i32* %var_7, align 4
  %322 = load i32, i32* %var_8, align 4
  %323 = load i32, i32* %var_4, align 4
  %324 = add i32 2, %323
  %325 = load i32, i32* @a2, align 4
  %326 = add i32 %324, %325
  store i32 %326, i32* %var_8, align 4
  %327 = load i32, i32* %var_9, align 4
  %328 = load i32, i32* %var_5, align 4
  %329 = add i32 3, %328
  %330 = load i32, i32* @a3, align 4
  %331 = add i32 %329, %330
  store i32 %331, i32* %var_9, align 4
  %332 = load i32, i32* %var_10, align 4
  %333 = load i32, i32* %var_6, align 4
  %334 = add i32 4, %333
  %335 = load i32, i32* @a4, align 4
  %336 = add i32 %334, %335
  store i32 %336, i32* %var_10, align 4
  %337 = load i32, i32* %var_7, align 4
  %338 = load i32, i32* %var_3, align 4
  %339 = add i32 1, %338
  %340 = load i32, i32* @a1, align 4
  %341 = add i32 %339, %340
  store i32 %341, i32* %var_7, align 4
  %342 = load i32, i32* %var_8, align 4
  %343 = load i32, i32* %var_4, align 4
  %344 = add i32 2, %343
  %345 = load i32, i32* @a2, align 4
  %346 = add i32 %344, %345
  store i32 %346, i32* %var_8, align 4
  %347 = load i32, i32* %var_9, align 4
  %348 = load i32, i32* %var_5, align 4
  %349 = add i32 3, %348
  %350 = load i32, i32* @a3, align 4
  %351 = add i32 %349, %350
  store i32 %351, i32* %var_9, align 4
  %352 = load i32, i32* %var_10, align 4
  %353 = load i32, i32* %var_6, align 4
  %354 = add i32 4, %353
  %355 = load i32, i32* @a4, align 4
  %356 = add i32 %354, %355
  store i32 %356, i32* %var_10, align 4
  %357 = load i32, i32* %var_2, align 4
  %358 = load i32, i32* %var_3, align 4
  %359 = add i32 %357, %358
  %360 = load i32, i32* %var_4, align 4
  %361 = add i32 %359, %360
  %362 = load i32, i32* %var_5, align 4
  %363 = add i32 %361, %362
  %364 = load i32, i32* %var_6, align 4
  %365 = add i32 %363, %364
  %366 = load i32, i32* %var_7, align 4
  %367 = sub i32 %365, %366
  %368 = load i32, i32* %var_8, align 4
  %369 = sub i32 %367, %368
  %370 = load i32, i32* %var_9, align 4
  %371 = sub i32 %369, %370
  %372 = load i32, i32* %var_10, align 4
  %373 = sub i32 %371, %372
  %374 = load i32, i32* %var_11, align 4
  %375 = add i32 %373, %374
  %376 = load i32, i32* %var_12, align 4
  %377 = add i32 %375, %376
  %378 = load i32, i32* %var_13, align 4
  %379 = add i32 %377, %378
  %380 = load i32, i32* %var_14, align 4
  %381 = add i32 %379, %380
  %382 = load i32, i32* %var_15, align 4
  %383 = sub i32 %381, %382
  %384 = load i32, i32* %var_16, align 4
  %385 = sub i32 %383, %384
  %386 = load i32, i32* %var_17, align 4
  %387 = sub i32 %385, %386
  %388 = load i32, i32* %var_18, align 4
  %389 = sub i32 %387, %388
  %390 = load i32, i32* %var_19, align 4
  %391 = add i32 %389, %390
  %392 = load i32, i32* %var_20, align 4
  %393 = add i32 %391, %392
  %394 = load i32, i32* %var_21, align 4
  %395 = add i32 %393, %394
  %396 = load i32, i32* %var_22, align 4
  %397 = add i32 %395, %396
  %398 = load i32, i32* %var_23, align 4
  %399 = sub i32 %397, %398
  %400 = load i32, i32* %var_24, align 4
  %401 = sub i32 %399, %400
  %402 = load i32, i32* %var_25, align 4
  %403 = sub i32 %401, %402
  %404 = load i32, i32* %var_26, align 4
  %405 = sub i32 %403, %404
  %406 = load i32, i32* %var_27, align 4
  %407 = add i32 %405, %406
  %408 = load i32, i32* %var_28, align 4
  %409 = add i32 %407, %408
  %410 = load i32, i32* %var_29, align 4
  %411 = add i32 %409, %410
  %412 = load i32, i32* %var_30, align 4
  %413 = add i32 %411, %412
  %414 = load i32, i32* %var_31, align 4
  %415 = sub i32 %413, %414
  %416 = load i32, i32* %var_32, align 4
  %417 = sub i32 %415, %416
  %418 = load i32, i32* %var_33, align 4
  %419 = sub i32 %417, %418
  %420 = load i32, i32* %var_34, align 4
  %421 = sub i32 %419, %420
  %422 = load i32, i32* %var_35, align 4
  %423 = add i32 %421, %422
  %424 = load i32, i32* %var_36, align 4
  %425 = add i32 %423, %424
  %426 = load i32, i32* %var_37, align 4
  %427 = add i32 %425, %426
  %428 = load i32, i32* %var_38, align 4
  %429 = add i32 %427, %428
  %430 = load i32, i32* @a1, align 4
  %431 = add i32 %429, %430
  %432 = load i32, i32* @a2, align 4
  %433 = sub i32 %431, %432
  %434 = load i32, i32* @a3, align 4
  %435 = add i32 %433, %434
  %436 = load i32, i32* @a4, align 4
  %437 = sub i32 %435, %436
  %438 = load i32, i32* @a5, align 4
  %439 = add i32 %437, %438
  %440 = load i32, i32* @a6, align 4
  %441 = sub i32 %439, %440
  %442 = load i32, i32* @a7, align 4
  %443 = add i32 %441, %442
  %444 = load i32, i32* @a8, align 4
  %445 = sub i32 %443, %444
  %446 = load i32, i32* @a9, align 4
  %447 = add i32 %445, %446
  %448 = load i32, i32* @a10, align 4
  %449 = sub i32 %447, %448
  %450 = load i32, i32* @a11, align 4
  %451 = add i32 %449, %450
  %452 = load i32, i32* @a12, align 4
  %453 = sub i32 %451, %452
  %454 = load i32, i32* @a13, align 4
  %455 = add i32 %453, %454
  %456 = load i32, i32* @a14, align 4
  %457 = sub i32 %455, %456
  %458 = load i32, i32* @a15, align 4
  %459 = add i32 %457, %458
  %460 = load i32, i32* @a16, align 4
  %461 = sub i32 %459, %460
  %462 = load i32, i32* @a17, align 4
  %463 = add i32 %461, %462
  %464 = load i32, i32* @a18, align 4
  %465 = sub i32 %463, %464
  %466 = load i32, i32* @a19, align 4
  %467 = add i32 %465, %466
  %468 = load i32, i32* @a20, align 4
  %469 = sub i32 %467, %468
  %470 = load i32, i32* @a21, align 4
  %471 = add i32 %469, %470
  %472 = load i32, i32* @a22, align 4
  %473 = sub i32 %471, %472
  %474 = load i32, i32* @a23, align 4
  %475 = add i32 %473, %474
  %476 = load i32, i32* @a24, align 4
  %477 = sub i32 %475, %476
  %478 = load i32, i32* @a25, align 4
  %479 = add i32 %477, %478
  %480 = load i32, i32* @a26, align 4
  %481 = sub i32 %479, %480
  %482 = load i32, i32* @a27, align 4
  %483 = add i32 %481, %482
  %484 = load i32, i32* @a28, align 4
  %485 = sub i32 %483, %484
  %486 = load i32, i32* @a29, align 4
  %487 = add i32 %485, %486
  %488 = load i32, i32* @a30, align 4
  %489 = sub i32 %487, %488
  %490 = load i32, i32* @a31, align 4
  %491 = add i32 %489, %490
  %492 = load i32, i32* @a32, align 4
  %493 = sub i32 %491, %492
  ret i32 %493
}

declare i32 @getint()

define i32 @main() {
entry:
  %var_39 = alloca i32, align 4
  %var_40 = alloca i32, align 4
  %0 = load i32, i32* %var_39, align 4
  %1 = call i32 @getint()
  store i32 %1, i32* %var_39, align 4
  %2 = load i32, i32* %var_40, align 4
  %3 = load i32, i32* %var_39, align 4
  %4 = mul i32 2, 9
  %5 = add i32 %3, %4
  store i32 %5, i32* %var_40, align 4
  %6 = load i32, i32* %var_39, align 4
  %7 = load i32, i32* %var_39, align 4
  %8 = load i32, i32* %var_40, align 4
  %9 = call i32 @func(i32 %7, i32 %8)
  store i32 %9, i32* %var_39, align 4
  %10 = load i32, i32* %var_39, align 4
  call void @putint(i32 %10)
  %11 = load i32, i32* %var_39, align 4
  ret i32 %11
}

declare void @putint(i32)

