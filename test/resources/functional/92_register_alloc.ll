; ModuleID = 'moudle'
source_filename = "moudle"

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
  %i_2 = alloca i32, align 4
  %0 = load i32, i32* %a_0, align 4
  %1 = load i32, i32* %b_1, align 4
  %2 = add i32 %0, %1
  store i32 %2, i32* %i_2, align 4
  %c1_3 = alloca i32, align 4
  %c2_4 = alloca i32, align 4
  %c3_5 = alloca i32, align 4
  %c4_6 = alloca i32, align 4
  %d1_7 = alloca i32, align 4
  %d2_8 = alloca i32, align 4
  %d3_9 = alloca i32, align 4
  %d4_10 = alloca i32, align 4
  %e1_11 = alloca i32, align 4
  %e2_12 = alloca i32, align 4
  %e3_13 = alloca i32, align 4
  %e4_14 = alloca i32, align 4
  %f1_15 = alloca i32, align 4
  %f2_16 = alloca i32, align 4
  %f3_17 = alloca i32, align 4
  %f4_18 = alloca i32, align 4
  %g1_19 = alloca i32, align 4
  %g2_20 = alloca i32, align 4
  %g3_21 = alloca i32, align 4
  %g4_22 = alloca i32, align 4
  %h1_23 = alloca i32, align 4
  %h2_24 = alloca i32, align 4
  %h3_25 = alloca i32, align 4
  %h4_26 = alloca i32, align 4
  %i1_27 = alloca i32, align 4
  %i2_28 = alloca i32, align 4
  %i3_29 = alloca i32, align 4
  %i4_30 = alloca i32, align 4
  %j1_31 = alloca i32, align 4
  %j2_32 = alloca i32, align 4
  %j3_33 = alloca i32, align 4
  %j4_34 = alloca i32, align 4
  %k1_35 = alloca i32, align 4
  %k2_36 = alloca i32, align 4
  %k3_37 = alloca i32, align 4
  %k4_38 = alloca i32, align 4
  %3 = call i32 @getint()
  store i32 %3, i32* %c1_3, align 4
  %4 = call i32 @getint()
  store i32 %4, i32* %c2_4, align 4
  %5 = call i32 @getint()
  store i32 %5, i32* %c3_5, align 4
  %6 = call i32 @getint()
  store i32 %6, i32* %c4_6, align 4
  %7 = load i32, i32* %c1_3, align 4
  %8 = add i32 1, %7
  %9 = load i32, i32* @a1, align 4
  %10 = add i32 %8, %9
  store i32 %10, i32* %d1_7, align 4
  %11 = load i32, i32* %c2_4, align 4
  %12 = add i32 2, %11
  %13 = load i32, i32* @a2, align 4
  %14 = add i32 %12, %13
  store i32 %14, i32* %d2_8, align 4
  %15 = load i32, i32* %c3_5, align 4
  %16 = add i32 3, %15
  %17 = load i32, i32* @a3, align 4
  %18 = add i32 %16, %17
  store i32 %18, i32* %d3_9, align 4
  %19 = load i32, i32* %c4_6, align 4
  %20 = add i32 4, %19
  %21 = load i32, i32* @a4, align 4
  %22 = add i32 %20, %21
  store i32 %22, i32* %d4_10, align 4
  %23 = load i32, i32* %d1_7, align 4
  %24 = add i32 1, %23
  %25 = load i32, i32* @a5, align 4
  %26 = add i32 %24, %25
  store i32 %26, i32* %e1_11, align 4
  %27 = load i32, i32* %d2_8, align 4
  %28 = add i32 2, %27
  %29 = load i32, i32* @a6, align 4
  %30 = add i32 %28, %29
  store i32 %30, i32* %e2_12, align 4
  %31 = load i32, i32* %d3_9, align 4
  %32 = add i32 3, %31
  %33 = load i32, i32* @a7, align 4
  %34 = add i32 %32, %33
  store i32 %34, i32* %e3_13, align 4
  %35 = load i32, i32* %d4_10, align 4
  %36 = add i32 4, %35
  %37 = load i32, i32* @a8, align 4
  %38 = add i32 %36, %37
  store i32 %38, i32* %e4_14, align 4
  %39 = load i32, i32* %e1_11, align 4
  %40 = add i32 1, %39
  %41 = load i32, i32* @a9, align 4
  %42 = add i32 %40, %41
  store i32 %42, i32* %f1_15, align 4
  %43 = load i32, i32* %e2_12, align 4
  %44 = add i32 2, %43
  %45 = load i32, i32* @a10, align 4
  %46 = add i32 %44, %45
  store i32 %46, i32* %f2_16, align 4
  %47 = load i32, i32* %e3_13, align 4
  %48 = add i32 3, %47
  %49 = load i32, i32* @a11, align 4
  %50 = add i32 %48, %49
  store i32 %50, i32* %f3_17, align 4
  %51 = load i32, i32* %e4_14, align 4
  %52 = add i32 4, %51
  %53 = load i32, i32* @a12, align 4
  %54 = add i32 %52, %53
  store i32 %54, i32* %f4_18, align 4
  %55 = load i32, i32* %f1_15, align 4
  %56 = add i32 1, %55
  %57 = load i32, i32* @a13, align 4
  %58 = add i32 %56, %57
  store i32 %58, i32* %g1_19, align 4
  %59 = load i32, i32* %f2_16, align 4
  %60 = add i32 2, %59
  %61 = load i32, i32* @a14, align 4
  %62 = add i32 %60, %61
  store i32 %62, i32* %g2_20, align 4
  %63 = load i32, i32* %f3_17, align 4
  %64 = add i32 3, %63
  %65 = load i32, i32* @a15, align 4
  %66 = add i32 %64, %65
  store i32 %66, i32* %g3_21, align 4
  %67 = load i32, i32* %f4_18, align 4
  %68 = add i32 4, %67
  %69 = load i32, i32* @a16, align 4
  %70 = add i32 %68, %69
  store i32 %70, i32* %g4_22, align 4
  %71 = load i32, i32* %g1_19, align 4
  %72 = add i32 1, %71
  %73 = load i32, i32* @a17, align 4
  %74 = add i32 %72, %73
  store i32 %74, i32* %h1_23, align 4
  %75 = load i32, i32* %g2_20, align 4
  %76 = add i32 2, %75
  %77 = load i32, i32* @a18, align 4
  %78 = add i32 %76, %77
  store i32 %78, i32* %h2_24, align 4
  %79 = load i32, i32* %g3_21, align 4
  %80 = add i32 3, %79
  %81 = load i32, i32* @a19, align 4
  %82 = add i32 %80, %81
  store i32 %82, i32* %h3_25, align 4
  %83 = load i32, i32* %g4_22, align 4
  %84 = add i32 4, %83
  %85 = load i32, i32* @a20, align 4
  %86 = add i32 %84, %85
  store i32 %86, i32* %h4_26, align 4
  %87 = load i32, i32* %h1_23, align 4
  %88 = add i32 1, %87
  %89 = load i32, i32* @a21, align 4
  %90 = add i32 %88, %89
  store i32 %90, i32* %i1_27, align 4
  %91 = load i32, i32* %h2_24, align 4
  %92 = add i32 2, %91
  %93 = load i32, i32* @a22, align 4
  %94 = add i32 %92, %93
  store i32 %94, i32* %i2_28, align 4
  %95 = load i32, i32* %h3_25, align 4
  %96 = add i32 3, %95
  %97 = load i32, i32* @a23, align 4
  %98 = add i32 %96, %97
  store i32 %98, i32* %i3_29, align 4
  %99 = load i32, i32* %h4_26, align 4
  %100 = add i32 4, %99
  %101 = load i32, i32* @a24, align 4
  %102 = add i32 %100, %101
  store i32 %102, i32* %i4_30, align 4
  %103 = load i32, i32* %i1_27, align 4
  %104 = add i32 1, %103
  %105 = load i32, i32* @a25, align 4
  %106 = add i32 %104, %105
  store i32 %106, i32* %j1_31, align 4
  %107 = load i32, i32* %i2_28, align 4
  %108 = add i32 2, %107
  %109 = load i32, i32* @a26, align 4
  %110 = add i32 %108, %109
  store i32 %110, i32* %j2_32, align 4
  %111 = load i32, i32* %i3_29, align 4
  %112 = add i32 3, %111
  %113 = load i32, i32* @a27, align 4
  %114 = add i32 %112, %113
  store i32 %114, i32* %j3_33, align 4
  %115 = load i32, i32* %i4_30, align 4
  %116 = add i32 4, %115
  %117 = load i32, i32* @a28, align 4
  %118 = add i32 %116, %117
  store i32 %118, i32* %j4_34, align 4
  %119 = load i32, i32* %j1_31, align 4
  %120 = add i32 1, %119
  %121 = load i32, i32* @a29, align 4
  %122 = add i32 %120, %121
  store i32 %122, i32* %k1_35, align 4
  %123 = load i32, i32* %j2_32, align 4
  %124 = add i32 2, %123
  %125 = load i32, i32* @a30, align 4
  %126 = add i32 %124, %125
  store i32 %126, i32* %k2_36, align 4
  %127 = load i32, i32* %j3_33, align 4
  %128 = add i32 3, %127
  %129 = load i32, i32* @a31, align 4
  %130 = add i32 %128, %129
  store i32 %130, i32* %k3_37, align 4
  %131 = load i32, i32* %j4_34, align 4
  %132 = add i32 4, %131
  %133 = load i32, i32* @a32, align 4
  %134 = add i32 %132, %133
  store i32 %134, i32* %k4_38, align 4
  %135 = load i32, i32* %a_0, align 4
  %136 = load i32, i32* %b_1, align 4
  %137 = sub i32 %135, %136
  %138 = add i32 %137, 10
  store i32 %138, i32* %i_2, align 4
  %139 = load i32, i32* %j1_31, align 4
  %140 = add i32 1, %139
  %141 = load i32, i32* @a29, align 4
  %142 = add i32 %140, %141
  store i32 %142, i32* %k1_35, align 4
  %143 = load i32, i32* %j2_32, align 4
  %144 = add i32 2, %143
  %145 = load i32, i32* @a30, align 4
  %146 = add i32 %144, %145
  store i32 %146, i32* %k2_36, align 4
  %147 = load i32, i32* %j3_33, align 4
  %148 = add i32 3, %147
  %149 = load i32, i32* @a31, align 4
  %150 = add i32 %148, %149
  store i32 %150, i32* %k3_37, align 4
  %151 = load i32, i32* %j4_34, align 4
  %152 = add i32 4, %151
  %153 = load i32, i32* @a32, align 4
  %154 = add i32 %152, %153
  store i32 %154, i32* %k4_38, align 4
  %155 = load i32, i32* %i1_27, align 4
  %156 = add i32 1, %155
  %157 = load i32, i32* @a25, align 4
  %158 = add i32 %156, %157
  store i32 %158, i32* %j1_31, align 4
  %159 = load i32, i32* %i2_28, align 4
  %160 = add i32 2, %159
  %161 = load i32, i32* @a26, align 4
  %162 = add i32 %160, %161
  store i32 %162, i32* %j2_32, align 4
  %163 = load i32, i32* %i3_29, align 4
  %164 = add i32 3, %163
  %165 = load i32, i32* @a27, align 4
  %166 = add i32 %164, %165
  store i32 %166, i32* %j3_33, align 4
  %167 = load i32, i32* %i4_30, align 4
  %168 = add i32 4, %167
  %169 = load i32, i32* @a28, align 4
  %170 = add i32 %168, %169
  store i32 %170, i32* %j4_34, align 4
  %171 = load i32, i32* %h1_23, align 4
  %172 = add i32 1, %171
  %173 = load i32, i32* @a21, align 4
  %174 = add i32 %172, %173
  store i32 %174, i32* %i1_27, align 4
  %175 = load i32, i32* %h2_24, align 4
  %176 = add i32 2, %175
  %177 = load i32, i32* @a22, align 4
  %178 = add i32 %176, %177
  store i32 %178, i32* %i2_28, align 4
  %179 = load i32, i32* %h3_25, align 4
  %180 = add i32 3, %179
  %181 = load i32, i32* @a23, align 4
  %182 = add i32 %180, %181
  store i32 %182, i32* %i3_29, align 4
  %183 = load i32, i32* %h4_26, align 4
  %184 = add i32 4, %183
  %185 = load i32, i32* @a24, align 4
  %186 = add i32 %184, %185
  store i32 %186, i32* %i4_30, align 4
  %187 = load i32, i32* %g1_19, align 4
  %188 = add i32 1, %187
  %189 = load i32, i32* @a17, align 4
  %190 = add i32 %188, %189
  store i32 %190, i32* %h1_23, align 4
  %191 = load i32, i32* %g2_20, align 4
  %192 = add i32 2, %191
  %193 = load i32, i32* @a18, align 4
  %194 = add i32 %192, %193
  store i32 %194, i32* %h2_24, align 4
  %195 = load i32, i32* %g3_21, align 4
  %196 = add i32 3, %195
  %197 = load i32, i32* @a19, align 4
  %198 = add i32 %196, %197
  store i32 %198, i32* %h3_25, align 4
  %199 = load i32, i32* %g4_22, align 4
  %200 = add i32 4, %199
  %201 = load i32, i32* @a20, align 4
  %202 = add i32 %200, %201
  store i32 %202, i32* %h4_26, align 4
  %203 = load i32, i32* %f1_15, align 4
  %204 = add i32 1, %203
  %205 = load i32, i32* @a13, align 4
  %206 = add i32 %204, %205
  store i32 %206, i32* %g1_19, align 4
  %207 = load i32, i32* %f2_16, align 4
  %208 = add i32 2, %207
  %209 = load i32, i32* @a14, align 4
  %210 = add i32 %208, %209
  store i32 %210, i32* %g2_20, align 4
  %211 = load i32, i32* %f3_17, align 4
  %212 = add i32 3, %211
  %213 = load i32, i32* @a15, align 4
  %214 = add i32 %212, %213
  store i32 %214, i32* %g3_21, align 4
  %215 = load i32, i32* %f4_18, align 4
  %216 = add i32 4, %215
  %217 = load i32, i32* @a16, align 4
  %218 = add i32 %216, %217
  store i32 %218, i32* %g4_22, align 4
  %219 = load i32, i32* %e1_11, align 4
  %220 = add i32 1, %219
  %221 = load i32, i32* @a9, align 4
  %222 = add i32 %220, %221
  store i32 %222, i32* %f1_15, align 4
  %223 = load i32, i32* %e2_12, align 4
  %224 = add i32 2, %223
  %225 = load i32, i32* @a10, align 4
  %226 = add i32 %224, %225
  store i32 %226, i32* %f2_16, align 4
  %227 = load i32, i32* %e3_13, align 4
  %228 = add i32 3, %227
  %229 = load i32, i32* @a11, align 4
  %230 = add i32 %228, %229
  store i32 %230, i32* %f3_17, align 4
  %231 = load i32, i32* %e4_14, align 4
  %232 = add i32 4, %231
  %233 = load i32, i32* @a12, align 4
  %234 = add i32 %232, %233
  store i32 %234, i32* %f4_18, align 4
  %235 = load i32, i32* %d1_7, align 4
  %236 = add i32 1, %235
  %237 = load i32, i32* @a5, align 4
  %238 = add i32 %236, %237
  store i32 %238, i32* %e1_11, align 4
  %239 = load i32, i32* %d2_8, align 4
  %240 = add i32 2, %239
  %241 = load i32, i32* @a6, align 4
  %242 = add i32 %240, %241
  store i32 %242, i32* %e2_12, align 4
  %243 = load i32, i32* %d3_9, align 4
  %244 = add i32 3, %243
  %245 = load i32, i32* @a7, align 4
  %246 = add i32 %244, %245
  store i32 %246, i32* %e3_13, align 4
  %247 = load i32, i32* %d4_10, align 4
  %248 = add i32 4, %247
  %249 = load i32, i32* @a8, align 4
  %250 = add i32 %248, %249
  store i32 %250, i32* %e4_14, align 4
  %251 = load i32, i32* %c1_3, align 4
  %252 = add i32 1, %251
  %253 = load i32, i32* @a1, align 4
  %254 = add i32 %252, %253
  store i32 %254, i32* %d1_7, align 4
  %255 = load i32, i32* %c2_4, align 4
  %256 = add i32 2, %255
  %257 = load i32, i32* @a2, align 4
  %258 = add i32 %256, %257
  store i32 %258, i32* %d2_8, align 4
  %259 = load i32, i32* %c3_5, align 4
  %260 = add i32 3, %259
  %261 = load i32, i32* @a3, align 4
  %262 = add i32 %260, %261
  store i32 %262, i32* %d3_9, align 4
  %263 = load i32, i32* %c4_6, align 4
  %264 = add i32 4, %263
  %265 = load i32, i32* @a4, align 4
  %266 = add i32 %264, %265
  store i32 %266, i32* %d4_10, align 4
  %267 = load i32, i32* %c1_3, align 4
  %268 = add i32 1, %267
  %269 = load i32, i32* @a1, align 4
  %270 = add i32 %268, %269
  store i32 %270, i32* %d1_7, align 4
  %271 = load i32, i32* %c2_4, align 4
  %272 = add i32 2, %271
  %273 = load i32, i32* @a2, align 4
  %274 = add i32 %272, %273
  store i32 %274, i32* %d2_8, align 4
  %275 = load i32, i32* %c3_5, align 4
  %276 = add i32 3, %275
  %277 = load i32, i32* @a3, align 4
  %278 = add i32 %276, %277
  store i32 %278, i32* %d3_9, align 4
  %279 = load i32, i32* %c4_6, align 4
  %280 = add i32 4, %279
  %281 = load i32, i32* @a4, align 4
  %282 = add i32 %280, %281
  store i32 %282, i32* %d4_10, align 4
  %283 = load i32, i32* %i_2, align 4
  %284 = load i32, i32* %c1_3, align 4
  %285 = add i32 %283, %284
  %286 = load i32, i32* %c2_4, align 4
  %287 = add i32 %285, %286
  %288 = load i32, i32* %c3_5, align 4
  %289 = add i32 %287, %288
  %290 = load i32, i32* %c4_6, align 4
  %291 = add i32 %289, %290
  %292 = load i32, i32* %d1_7, align 4
  %293 = sub i32 %291, %292
  %294 = load i32, i32* %d2_8, align 4
  %295 = sub i32 %293, %294
  %296 = load i32, i32* %d3_9, align 4
  %297 = sub i32 %295, %296
  %298 = load i32, i32* %d4_10, align 4
  %299 = sub i32 %297, %298
  %300 = load i32, i32* %e1_11, align 4
  %301 = add i32 %299, %300
  %302 = load i32, i32* %e2_12, align 4
  %303 = add i32 %301, %302
  %304 = load i32, i32* %e3_13, align 4
  %305 = add i32 %303, %304
  %306 = load i32, i32* %e4_14, align 4
  %307 = add i32 %305, %306
  %308 = load i32, i32* %f1_15, align 4
  %309 = sub i32 %307, %308
  %310 = load i32, i32* %f2_16, align 4
  %311 = sub i32 %309, %310
  %312 = load i32, i32* %f3_17, align 4
  %313 = sub i32 %311, %312
  %314 = load i32, i32* %f4_18, align 4
  %315 = sub i32 %313, %314
  %316 = load i32, i32* %g1_19, align 4
  %317 = add i32 %315, %316
  %318 = load i32, i32* %g2_20, align 4
  %319 = add i32 %317, %318
  %320 = load i32, i32* %g3_21, align 4
  %321 = add i32 %319, %320
  %322 = load i32, i32* %g4_22, align 4
  %323 = add i32 %321, %322
  %324 = load i32, i32* %h1_23, align 4
  %325 = sub i32 %323, %324
  %326 = load i32, i32* %h2_24, align 4
  %327 = sub i32 %325, %326
  %328 = load i32, i32* %h3_25, align 4
  %329 = sub i32 %327, %328
  %330 = load i32, i32* %h4_26, align 4
  %331 = sub i32 %329, %330
  %332 = load i32, i32* %i1_27, align 4
  %333 = add i32 %331, %332
  %334 = load i32, i32* %i2_28, align 4
  %335 = add i32 %333, %334
  %336 = load i32, i32* %i3_29, align 4
  %337 = add i32 %335, %336
  %338 = load i32, i32* %i4_30, align 4
  %339 = add i32 %337, %338
  %340 = load i32, i32* %j1_31, align 4
  %341 = sub i32 %339, %340
  %342 = load i32, i32* %j2_32, align 4
  %343 = sub i32 %341, %342
  %344 = load i32, i32* %j3_33, align 4
  %345 = sub i32 %343, %344
  %346 = load i32, i32* %j4_34, align 4
  %347 = sub i32 %345, %346
  %348 = load i32, i32* %k1_35, align 4
  %349 = add i32 %347, %348
  %350 = load i32, i32* %k2_36, align 4
  %351 = add i32 %349, %350
  %352 = load i32, i32* %k3_37, align 4
  %353 = add i32 %351, %352
  %354 = load i32, i32* %k4_38, align 4
  %355 = add i32 %353, %354
  %356 = load i32, i32* @a1, align 4
  %357 = add i32 %355, %356
  %358 = load i32, i32* @a2, align 4
  %359 = sub i32 %357, %358
  %360 = load i32, i32* @a3, align 4
  %361 = add i32 %359, %360
  %362 = load i32, i32* @a4, align 4
  %363 = sub i32 %361, %362
  %364 = load i32, i32* @a5, align 4
  %365 = add i32 %363, %364
  %366 = load i32, i32* @a6, align 4
  %367 = sub i32 %365, %366
  %368 = load i32, i32* @a7, align 4
  %369 = add i32 %367, %368
  %370 = load i32, i32* @a8, align 4
  %371 = sub i32 %369, %370
  %372 = load i32, i32* @a9, align 4
  %373 = add i32 %371, %372
  %374 = load i32, i32* @a10, align 4
  %375 = sub i32 %373, %374
  %376 = load i32, i32* @a11, align 4
  %377 = add i32 %375, %376
  %378 = load i32, i32* @a12, align 4
  %379 = sub i32 %377, %378
  %380 = load i32, i32* @a13, align 4
  %381 = add i32 %379, %380
  %382 = load i32, i32* @a14, align 4
  %383 = sub i32 %381, %382
  %384 = load i32, i32* @a15, align 4
  %385 = add i32 %383, %384
  %386 = load i32, i32* @a16, align 4
  %387 = sub i32 %385, %386
  %388 = load i32, i32* @a17, align 4
  %389 = add i32 %387, %388
  %390 = load i32, i32* @a18, align 4
  %391 = sub i32 %389, %390
  %392 = load i32, i32* @a19, align 4
  %393 = add i32 %391, %392
  %394 = load i32, i32* @a20, align 4
  %395 = sub i32 %393, %394
  %396 = load i32, i32* @a21, align 4
  %397 = add i32 %395, %396
  %398 = load i32, i32* @a22, align 4
  %399 = sub i32 %397, %398
  %400 = load i32, i32* @a23, align 4
  %401 = add i32 %399, %400
  %402 = load i32, i32* @a24, align 4
  %403 = sub i32 %401, %402
  %404 = load i32, i32* @a25, align 4
  %405 = add i32 %403, %404
  %406 = load i32, i32* @a26, align 4
  %407 = sub i32 %405, %406
  %408 = load i32, i32* @a27, align 4
  %409 = add i32 %407, %408
  %410 = load i32, i32* @a28, align 4
  %411 = sub i32 %409, %410
  %412 = load i32, i32* @a29, align 4
  %413 = add i32 %411, %412
  %414 = load i32, i32* @a30, align 4
  %415 = sub i32 %413, %414
  %416 = load i32, i32* @a31, align 4
  %417 = add i32 %415, %416
  %418 = load i32, i32* @a32, align 4
  %419 = sub i32 %417, %418
  ret i32 %419
}

declare i32 @getint()

define i32 @main() {
entry:
  %a_39 = alloca i32, align 4
  %b_40 = alloca i32, align 4
  %0 = call i32 @getint()
  store i32 %0, i32* %a_39, align 4
  %1 = load i32, i32* %a_39, align 4
  %2 = mul i32 2, 9
  %3 = add i32 %1, %2
  store i32 %3, i32* %b_40, align 4
  %4 = load i32, i32* %a_39, align 4
  %5 = load i32, i32* %b_40, align 4
  %6 = call i32 @func(i32 %4, i32 %5)
  store i32 %6, i32* %a_39, align 4
  %7 = load i32, i32* %a_39, align 4
  call void @putint(i32 %7)
  %8 = load i32, i32* %a_39, align 4
  ret i32 %8
}

declare void @putint(i32)

