; ModuleID = 'moudle'
source_filename = "moudle"

define void @sort(i32* %arg0, i32 %arg1) {
entry:
  %arr_0 = alloca i32*, align 4
  store i32* %arg0, i32** %arr_0, align 4
  %len_1 = alloca i32, align 4
  store i32 %arg1, i32* %len_1, align 4
  %i_2 = alloca i32, align 4
  store i32 0, i32* %i_2, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %i_2, align 4
  %1 = load i32, i32* %len_1, align 4
  %2 = sub i32 %1, 1
  %3 = icmp slt i32 %0, %2
  br i1 %3, label %w_b0, label %w_n0
w_b0:
  %j_3 = alloca i32, align 4
  %4 = load i32, i32* %i_2, align 4
  %5 = add i32 %4, 1
  store i32 %5, i32* %j_3, align 4
  br label %w_c1
w_c1:
  %6 = load i32, i32* %j_3, align 4
  %7 = load i32, i32* %len_1, align 4
  %8 = icmp slt i32 %6, %7
  br i1 %8, label %w_b1, label %w_n1
w_b1:
  %9 = load i32*, i32** %arr_0, align 4
  %10 = load i32, i32* %i_2, align 4
  %11 = getelementptr i32, i32* %9, i32 %10
  %12 = load i32, i32* %11, align 4
  %13 = load i32*, i32** %arr_0, align 4
  %14 = load i32, i32* %j_3, align 4
  %15 = getelementptr i32, i32* %13, i32 %14
  %16 = load i32, i32* %15, align 4
  %17 = icmp slt i32 %12, %16
  br i1 %17, label %if_t2, label %if_n2
if_t2:
  %temp_4 = alloca i32, align 4
  %18 = load i32*, i32** %arr_0, align 4
  %19 = load i32, i32* %i_2, align 4
  %20 = getelementptr i32, i32* %18, i32 %19
  %21 = load i32, i32* %20, align 4
  store i32 %21, i32* %temp_4, align 4
  %22 = load i32*, i32** %arr_0, align 4
  %23 = load i32, i32* %i_2, align 4
  %24 = getelementptr i32, i32* %22, i32 %23
  %25 = load i32*, i32** %arr_0, align 4
  %26 = load i32, i32* %j_3, align 4
  %27 = getelementptr i32, i32* %25, i32 %26
  %28 = load i32, i32* %27, align 4
  store i32 %28, i32* %24, align 4
  %29 = load i32*, i32** %arr_0, align 4
  %30 = load i32, i32* %j_3, align 4
  %31 = getelementptr i32, i32* %29, i32 %30
  %32 = load i32, i32* %temp_4, align 4
  store i32 %32, i32* %31, align 4
  br label %if_n2
if_n2:
  %33 = load i32, i32* %j_3, align 4
  %34 = add i32 %33, 1
  store i32 %34, i32* %j_3, align 4
  br label %w_c1
w_n1:
  %35 = load i32, i32* %i_2, align 4
  %36 = add i32 %35, 1
  store i32 %36, i32* %i_2, align 4
  br label %w_c0
w_n0:
  ret void
}

define i32 @param32_rec(i32 %arg0, i32 %arg1, i32 %arg2, i32 %arg3, i32 %arg4, i32 %arg5, i32 %arg6, i32 %arg7, i32 %arg8, i32 %arg9, i32 %arg10, i32 %arg11, i32 %arg12, i32 %arg13, i32 %arg14, i32 %arg15, i32 %arg16, i32 %arg17, i32 %arg18, i32 %arg19, i32 %arg20, i32 %arg21, i32 %arg22, i32 %arg23, i32 %arg24, i32 %arg25, i32 %arg26, i32 %arg27, i32 %arg28, i32 %arg29, i32 %arg30, i32 %arg31) {
entry:
  %a1_5 = alloca i32, align 4
  store i32 %arg0, i32* %a1_5, align 4
  %a2_6 = alloca i32, align 4
  store i32 %arg1, i32* %a2_6, align 4
  %a3_7 = alloca i32, align 4
  store i32 %arg2, i32* %a3_7, align 4
  %a4_8 = alloca i32, align 4
  store i32 %arg3, i32* %a4_8, align 4
  %a5_9 = alloca i32, align 4
  store i32 %arg4, i32* %a5_9, align 4
  %a6_10 = alloca i32, align 4
  store i32 %arg5, i32* %a6_10, align 4
  %a7_11 = alloca i32, align 4
  store i32 %arg6, i32* %a7_11, align 4
  %a8_12 = alloca i32, align 4
  store i32 %arg7, i32* %a8_12, align 4
  %a9_13 = alloca i32, align 4
  store i32 %arg8, i32* %a9_13, align 4
  %a10_14 = alloca i32, align 4
  store i32 %arg9, i32* %a10_14, align 4
  %a11_15 = alloca i32, align 4
  store i32 %arg10, i32* %a11_15, align 4
  %a12_16 = alloca i32, align 4
  store i32 %arg11, i32* %a12_16, align 4
  %a13_17 = alloca i32, align 4
  store i32 %arg12, i32* %a13_17, align 4
  %a14_18 = alloca i32, align 4
  store i32 %arg13, i32* %a14_18, align 4
  %a15_19 = alloca i32, align 4
  store i32 %arg14, i32* %a15_19, align 4
  %a16_20 = alloca i32, align 4
  store i32 %arg15, i32* %a16_20, align 4
  %a17_21 = alloca i32, align 4
  store i32 %arg16, i32* %a17_21, align 4
  %a18_22 = alloca i32, align 4
  store i32 %arg17, i32* %a18_22, align 4
  %a19_23 = alloca i32, align 4
  store i32 %arg18, i32* %a19_23, align 4
  %a20_24 = alloca i32, align 4
  store i32 %arg19, i32* %a20_24, align 4
  %a21_25 = alloca i32, align 4
  store i32 %arg20, i32* %a21_25, align 4
  %a22_26 = alloca i32, align 4
  store i32 %arg21, i32* %a22_26, align 4
  %a23_27 = alloca i32, align 4
  store i32 %arg22, i32* %a23_27, align 4
  %a24_28 = alloca i32, align 4
  store i32 %arg23, i32* %a24_28, align 4
  %a25_29 = alloca i32, align 4
  store i32 %arg24, i32* %a25_29, align 4
  %a26_30 = alloca i32, align 4
  store i32 %arg25, i32* %a26_30, align 4
  %a27_31 = alloca i32, align 4
  store i32 %arg26, i32* %a27_31, align 4
  %a28_32 = alloca i32, align 4
  store i32 %arg27, i32* %a28_32, align 4
  %a29_33 = alloca i32, align 4
  store i32 %arg28, i32* %a29_33, align 4
  %a30_34 = alloca i32, align 4
  store i32 %arg29, i32* %a30_34, align 4
  %a31_35 = alloca i32, align 4
  store i32 %arg30, i32* %a31_35, align 4
  %a32_36 = alloca i32, align 4
  store i32 %arg31, i32* %a32_36, align 4
  %0 = load i32, i32* %a1_5, align 4
  %1 = icmp eq i32 %0, 0
  br i1 %1, label %if_t0, label %if_f0
if_t0:
  %2 = load i32, i32* %a2_6, align 4
  ret i32 %2
if_f0:
  %3 = load i32, i32* %a1_5, align 4
  %4 = sub i32 %3, 1
  %5 = load i32, i32* %a2_6, align 4
  %6 = load i32, i32* %a3_7, align 4
  %7 = add i32 %5, %6
  %8 = srem i32 %7, 998244353
  %9 = load i32, i32* %a4_8, align 4
  %10 = load i32, i32* %a5_9, align 4
  %11 = load i32, i32* %a6_10, align 4
  %12 = load i32, i32* %a7_11, align 4
  %13 = load i32, i32* %a8_12, align 4
  %14 = load i32, i32* %a9_13, align 4
  %15 = load i32, i32* %a10_14, align 4
  %16 = load i32, i32* %a11_15, align 4
  %17 = load i32, i32* %a12_16, align 4
  %18 = load i32, i32* %a13_17, align 4
  %19 = load i32, i32* %a14_18, align 4
  %20 = load i32, i32* %a15_19, align 4
  %21 = load i32, i32* %a16_20, align 4
  %22 = load i32, i32* %a17_21, align 4
  %23 = load i32, i32* %a18_22, align 4
  %24 = load i32, i32* %a19_23, align 4
  %25 = load i32, i32* %a20_24, align 4
  %26 = load i32, i32* %a21_25, align 4
  %27 = load i32, i32* %a22_26, align 4
  %28 = load i32, i32* %a23_27, align 4
  %29 = load i32, i32* %a24_28, align 4
  %30 = load i32, i32* %a25_29, align 4
  %31 = load i32, i32* %a26_30, align 4
  %32 = load i32, i32* %a27_31, align 4
  %33 = load i32, i32* %a28_32, align 4
  %34 = load i32, i32* %a29_33, align 4
  %35 = load i32, i32* %a30_34, align 4
  %36 = load i32, i32* %a31_35, align 4
  %37 = load i32, i32* %a32_36, align 4
  %38 = call i32 @param32_rec(i32 %4, i32 %8, i32 %9, i32 %10, i32 %11, i32 %12, i32 %13, i32 %14, i32 %15, i32 %16, i32 %17, i32 %18, i32 %19, i32 %20, i32 %21, i32 %22, i32 %23, i32 %24, i32 %25, i32 %26, i32 %27, i32 %28, i32 %29, i32 %30, i32 %31, i32 %32, i32 %33, i32 %34, i32 %35, i32 %36, i32 %37, i32 0)
  ret i32 %38
if_n0:
  ret i32 0
}

define i32 @param32_arr(i32* %arg0, i32* %arg1, i32* %arg2, i32* %arg3, i32* %arg4, i32* %arg5, i32* %arg6, i32* %arg7, i32* %arg8, i32* %arg9, i32* %arg10, i32* %arg11, i32* %arg12, i32* %arg13, i32* %arg14, i32* %arg15, i32* %arg16, i32* %arg17, i32* %arg18, i32* %arg19, i32* %arg20, i32* %arg21, i32* %arg22, i32* %arg23, i32* %arg24, i32* %arg25, i32* %arg26, i32* %arg27, i32* %arg28, i32* %arg29, i32* %arg30, i32* %arg31) {
entry:
  %a1_37 = alloca i32*, align 4
  store i32* %arg0, i32** %a1_37, align 4
  %a2_38 = alloca i32*, align 4
  store i32* %arg1, i32** %a2_38, align 4
  %a3_39 = alloca i32*, align 4
  store i32* %arg2, i32** %a3_39, align 4
  %a4_40 = alloca i32*, align 4
  store i32* %arg3, i32** %a4_40, align 4
  %a5_41 = alloca i32*, align 4
  store i32* %arg4, i32** %a5_41, align 4
  %a6_42 = alloca i32*, align 4
  store i32* %arg5, i32** %a6_42, align 4
  %a7_43 = alloca i32*, align 4
  store i32* %arg6, i32** %a7_43, align 4
  %a8_44 = alloca i32*, align 4
  store i32* %arg7, i32** %a8_44, align 4
  %a9_45 = alloca i32*, align 4
  store i32* %arg8, i32** %a9_45, align 4
  %a10_46 = alloca i32*, align 4
  store i32* %arg9, i32** %a10_46, align 4
  %a11_47 = alloca i32*, align 4
  store i32* %arg10, i32** %a11_47, align 4
  %a12_48 = alloca i32*, align 4
  store i32* %arg11, i32** %a12_48, align 4
  %a13_49 = alloca i32*, align 4
  store i32* %arg12, i32** %a13_49, align 4
  %a14_50 = alloca i32*, align 4
  store i32* %arg13, i32** %a14_50, align 4
  %a15_51 = alloca i32*, align 4
  store i32* %arg14, i32** %a15_51, align 4
  %a16_52 = alloca i32*, align 4
  store i32* %arg15, i32** %a16_52, align 4
  %a17_53 = alloca i32*, align 4
  store i32* %arg16, i32** %a17_53, align 4
  %a18_54 = alloca i32*, align 4
  store i32* %arg17, i32** %a18_54, align 4
  %a19_55 = alloca i32*, align 4
  store i32* %arg18, i32** %a19_55, align 4
  %a20_56 = alloca i32*, align 4
  store i32* %arg19, i32** %a20_56, align 4
  %a21_57 = alloca i32*, align 4
  store i32* %arg20, i32** %a21_57, align 4
  %a22_58 = alloca i32*, align 4
  store i32* %arg21, i32** %a22_58, align 4
  %a23_59 = alloca i32*, align 4
  store i32* %arg22, i32** %a23_59, align 4
  %a24_60 = alloca i32*, align 4
  store i32* %arg23, i32** %a24_60, align 4
  %a25_61 = alloca i32*, align 4
  store i32* %arg24, i32** %a25_61, align 4
  %a26_62 = alloca i32*, align 4
  store i32* %arg25, i32** %a26_62, align 4
  %a27_63 = alloca i32*, align 4
  store i32* %arg26, i32** %a27_63, align 4
  %a28_64 = alloca i32*, align 4
  store i32* %arg27, i32** %a28_64, align 4
  %a29_65 = alloca i32*, align 4
  store i32* %arg28, i32** %a29_65, align 4
  %a30_66 = alloca i32*, align 4
  store i32* %arg29, i32** %a30_66, align 4
  %a31_67 = alloca i32*, align 4
  store i32* %arg30, i32** %a31_67, align 4
  %a32_68 = alloca i32*, align 4
  store i32* %arg31, i32** %a32_68, align 4
  %sum_69 = alloca i32, align 4
  %0 = load i32*, i32** %a1_37, align 4
  %1 = getelementptr i32, i32* %0, i32 0
  %2 = load i32, i32* %1, align 4
  %3 = load i32*, i32** %a1_37, align 4
  %4 = getelementptr i32, i32* %3, i32 1
  %5 = load i32, i32* %4, align 4
  %6 = add i32 %2, %5
  store i32 %6, i32* %sum_69, align 4
  %7 = load i32, i32* %sum_69, align 4
  %8 = load i32*, i32** %a2_38, align 4
  %9 = getelementptr i32, i32* %8, i32 0
  %10 = load i32, i32* %9, align 4
  %11 = add i32 %7, %10
  %12 = load i32*, i32** %a2_38, align 4
  %13 = getelementptr i32, i32* %12, i32 1
  %14 = load i32, i32* %13, align 4
  %15 = add i32 %11, %14
  store i32 %15, i32* %sum_69, align 4
  %16 = load i32, i32* %sum_69, align 4
  %17 = load i32*, i32** %a3_39, align 4
  %18 = getelementptr i32, i32* %17, i32 0
  %19 = load i32, i32* %18, align 4
  %20 = add i32 %16, %19
  %21 = load i32*, i32** %a3_39, align 4
  %22 = getelementptr i32, i32* %21, i32 1
  %23 = load i32, i32* %22, align 4
  %24 = add i32 %20, %23
  store i32 %24, i32* %sum_69, align 4
  %25 = load i32, i32* %sum_69, align 4
  %26 = load i32*, i32** %a4_40, align 4
  %27 = getelementptr i32, i32* %26, i32 0
  %28 = load i32, i32* %27, align 4
  %29 = add i32 %25, %28
  %30 = load i32*, i32** %a4_40, align 4
  %31 = getelementptr i32, i32* %30, i32 1
  %32 = load i32, i32* %31, align 4
  %33 = add i32 %29, %32
  store i32 %33, i32* %sum_69, align 4
  %34 = load i32, i32* %sum_69, align 4
  %35 = load i32*, i32** %a5_41, align 4
  %36 = getelementptr i32, i32* %35, i32 0
  %37 = load i32, i32* %36, align 4
  %38 = add i32 %34, %37
  %39 = load i32*, i32** %a5_41, align 4
  %40 = getelementptr i32, i32* %39, i32 1
  %41 = load i32, i32* %40, align 4
  %42 = add i32 %38, %41
  store i32 %42, i32* %sum_69, align 4
  %43 = load i32, i32* %sum_69, align 4
  %44 = load i32*, i32** %a6_42, align 4
  %45 = getelementptr i32, i32* %44, i32 0
  %46 = load i32, i32* %45, align 4
  %47 = add i32 %43, %46
  %48 = load i32*, i32** %a6_42, align 4
  %49 = getelementptr i32, i32* %48, i32 1
  %50 = load i32, i32* %49, align 4
  %51 = add i32 %47, %50
  store i32 %51, i32* %sum_69, align 4
  %52 = load i32, i32* %sum_69, align 4
  %53 = load i32*, i32** %a7_43, align 4
  %54 = getelementptr i32, i32* %53, i32 0
  %55 = load i32, i32* %54, align 4
  %56 = add i32 %52, %55
  %57 = load i32*, i32** %a7_43, align 4
  %58 = getelementptr i32, i32* %57, i32 1
  %59 = load i32, i32* %58, align 4
  %60 = add i32 %56, %59
  store i32 %60, i32* %sum_69, align 4
  %61 = load i32, i32* %sum_69, align 4
  %62 = load i32*, i32** %a8_44, align 4
  %63 = getelementptr i32, i32* %62, i32 0
  %64 = load i32, i32* %63, align 4
  %65 = add i32 %61, %64
  %66 = load i32*, i32** %a8_44, align 4
  %67 = getelementptr i32, i32* %66, i32 1
  %68 = load i32, i32* %67, align 4
  %69 = add i32 %65, %68
  store i32 %69, i32* %sum_69, align 4
  %70 = load i32, i32* %sum_69, align 4
  %71 = load i32*, i32** %a9_45, align 4
  %72 = getelementptr i32, i32* %71, i32 0
  %73 = load i32, i32* %72, align 4
  %74 = add i32 %70, %73
  %75 = load i32*, i32** %a9_45, align 4
  %76 = getelementptr i32, i32* %75, i32 1
  %77 = load i32, i32* %76, align 4
  %78 = add i32 %74, %77
  store i32 %78, i32* %sum_69, align 4
  %79 = load i32, i32* %sum_69, align 4
  %80 = load i32*, i32** %a10_46, align 4
  %81 = getelementptr i32, i32* %80, i32 0
  %82 = load i32, i32* %81, align 4
  %83 = add i32 %79, %82
  %84 = load i32*, i32** %a10_46, align 4
  %85 = getelementptr i32, i32* %84, i32 1
  %86 = load i32, i32* %85, align 4
  %87 = add i32 %83, %86
  store i32 %87, i32* %sum_69, align 4
  %88 = load i32, i32* %sum_69, align 4
  %89 = load i32*, i32** %a11_47, align 4
  %90 = getelementptr i32, i32* %89, i32 0
  %91 = load i32, i32* %90, align 4
  %92 = add i32 %88, %91
  %93 = load i32*, i32** %a11_47, align 4
  %94 = getelementptr i32, i32* %93, i32 1
  %95 = load i32, i32* %94, align 4
  %96 = add i32 %92, %95
  store i32 %96, i32* %sum_69, align 4
  %97 = load i32, i32* %sum_69, align 4
  %98 = load i32*, i32** %a12_48, align 4
  %99 = getelementptr i32, i32* %98, i32 0
  %100 = load i32, i32* %99, align 4
  %101 = add i32 %97, %100
  %102 = load i32*, i32** %a12_48, align 4
  %103 = getelementptr i32, i32* %102, i32 1
  %104 = load i32, i32* %103, align 4
  %105 = add i32 %101, %104
  store i32 %105, i32* %sum_69, align 4
  %106 = load i32, i32* %sum_69, align 4
  %107 = load i32*, i32** %a13_49, align 4
  %108 = getelementptr i32, i32* %107, i32 0
  %109 = load i32, i32* %108, align 4
  %110 = add i32 %106, %109
  %111 = load i32*, i32** %a13_49, align 4
  %112 = getelementptr i32, i32* %111, i32 1
  %113 = load i32, i32* %112, align 4
  %114 = add i32 %110, %113
  store i32 %114, i32* %sum_69, align 4
  %115 = load i32, i32* %sum_69, align 4
  %116 = load i32*, i32** %a14_50, align 4
  %117 = getelementptr i32, i32* %116, i32 0
  %118 = load i32, i32* %117, align 4
  %119 = add i32 %115, %118
  %120 = load i32*, i32** %a14_50, align 4
  %121 = getelementptr i32, i32* %120, i32 1
  %122 = load i32, i32* %121, align 4
  %123 = add i32 %119, %122
  store i32 %123, i32* %sum_69, align 4
  %124 = load i32, i32* %sum_69, align 4
  %125 = load i32*, i32** %a15_51, align 4
  %126 = getelementptr i32, i32* %125, i32 0
  %127 = load i32, i32* %126, align 4
  %128 = add i32 %124, %127
  %129 = load i32*, i32** %a15_51, align 4
  %130 = getelementptr i32, i32* %129, i32 1
  %131 = load i32, i32* %130, align 4
  %132 = add i32 %128, %131
  store i32 %132, i32* %sum_69, align 4
  %133 = load i32, i32* %sum_69, align 4
  %134 = load i32*, i32** %a16_52, align 4
  %135 = getelementptr i32, i32* %134, i32 0
  %136 = load i32, i32* %135, align 4
  %137 = add i32 %133, %136
  %138 = load i32*, i32** %a16_52, align 4
  %139 = getelementptr i32, i32* %138, i32 1
  %140 = load i32, i32* %139, align 4
  %141 = add i32 %137, %140
  store i32 %141, i32* %sum_69, align 4
  %142 = load i32, i32* %sum_69, align 4
  %143 = load i32*, i32** %a17_53, align 4
  %144 = getelementptr i32, i32* %143, i32 0
  %145 = load i32, i32* %144, align 4
  %146 = add i32 %142, %145
  %147 = load i32*, i32** %a17_53, align 4
  %148 = getelementptr i32, i32* %147, i32 1
  %149 = load i32, i32* %148, align 4
  %150 = add i32 %146, %149
  store i32 %150, i32* %sum_69, align 4
  %151 = load i32, i32* %sum_69, align 4
  %152 = load i32*, i32** %a18_54, align 4
  %153 = getelementptr i32, i32* %152, i32 0
  %154 = load i32, i32* %153, align 4
  %155 = add i32 %151, %154
  %156 = load i32*, i32** %a18_54, align 4
  %157 = getelementptr i32, i32* %156, i32 1
  %158 = load i32, i32* %157, align 4
  %159 = add i32 %155, %158
  store i32 %159, i32* %sum_69, align 4
  %160 = load i32, i32* %sum_69, align 4
  %161 = load i32*, i32** %a19_55, align 4
  %162 = getelementptr i32, i32* %161, i32 0
  %163 = load i32, i32* %162, align 4
  %164 = add i32 %160, %163
  %165 = load i32*, i32** %a19_55, align 4
  %166 = getelementptr i32, i32* %165, i32 1
  %167 = load i32, i32* %166, align 4
  %168 = add i32 %164, %167
  store i32 %168, i32* %sum_69, align 4
  %169 = load i32, i32* %sum_69, align 4
  %170 = load i32*, i32** %a20_56, align 4
  %171 = getelementptr i32, i32* %170, i32 0
  %172 = load i32, i32* %171, align 4
  %173 = add i32 %169, %172
  %174 = load i32*, i32** %a20_56, align 4
  %175 = getelementptr i32, i32* %174, i32 1
  %176 = load i32, i32* %175, align 4
  %177 = add i32 %173, %176
  store i32 %177, i32* %sum_69, align 4
  %178 = load i32, i32* %sum_69, align 4
  %179 = load i32*, i32** %a21_57, align 4
  %180 = getelementptr i32, i32* %179, i32 0
  %181 = load i32, i32* %180, align 4
  %182 = add i32 %178, %181
  %183 = load i32*, i32** %a21_57, align 4
  %184 = getelementptr i32, i32* %183, i32 1
  %185 = load i32, i32* %184, align 4
  %186 = add i32 %182, %185
  store i32 %186, i32* %sum_69, align 4
  %187 = load i32, i32* %sum_69, align 4
  %188 = load i32*, i32** %a22_58, align 4
  %189 = getelementptr i32, i32* %188, i32 0
  %190 = load i32, i32* %189, align 4
  %191 = add i32 %187, %190
  %192 = load i32*, i32** %a22_58, align 4
  %193 = getelementptr i32, i32* %192, i32 1
  %194 = load i32, i32* %193, align 4
  %195 = add i32 %191, %194
  store i32 %195, i32* %sum_69, align 4
  %196 = load i32, i32* %sum_69, align 4
  %197 = load i32*, i32** %a23_59, align 4
  %198 = getelementptr i32, i32* %197, i32 0
  %199 = load i32, i32* %198, align 4
  %200 = add i32 %196, %199
  %201 = load i32*, i32** %a23_59, align 4
  %202 = getelementptr i32, i32* %201, i32 1
  %203 = load i32, i32* %202, align 4
  %204 = add i32 %200, %203
  store i32 %204, i32* %sum_69, align 4
  %205 = load i32, i32* %sum_69, align 4
  %206 = load i32*, i32** %a24_60, align 4
  %207 = getelementptr i32, i32* %206, i32 0
  %208 = load i32, i32* %207, align 4
  %209 = add i32 %205, %208
  %210 = load i32*, i32** %a24_60, align 4
  %211 = getelementptr i32, i32* %210, i32 1
  %212 = load i32, i32* %211, align 4
  %213 = add i32 %209, %212
  store i32 %213, i32* %sum_69, align 4
  %214 = load i32, i32* %sum_69, align 4
  %215 = load i32*, i32** %a25_61, align 4
  %216 = getelementptr i32, i32* %215, i32 0
  %217 = load i32, i32* %216, align 4
  %218 = add i32 %214, %217
  %219 = load i32*, i32** %a25_61, align 4
  %220 = getelementptr i32, i32* %219, i32 1
  %221 = load i32, i32* %220, align 4
  %222 = add i32 %218, %221
  store i32 %222, i32* %sum_69, align 4
  %223 = load i32, i32* %sum_69, align 4
  %224 = load i32*, i32** %a26_62, align 4
  %225 = getelementptr i32, i32* %224, i32 0
  %226 = load i32, i32* %225, align 4
  %227 = add i32 %223, %226
  %228 = load i32*, i32** %a26_62, align 4
  %229 = getelementptr i32, i32* %228, i32 1
  %230 = load i32, i32* %229, align 4
  %231 = add i32 %227, %230
  store i32 %231, i32* %sum_69, align 4
  %232 = load i32, i32* %sum_69, align 4
  %233 = load i32*, i32** %a27_63, align 4
  %234 = getelementptr i32, i32* %233, i32 0
  %235 = load i32, i32* %234, align 4
  %236 = add i32 %232, %235
  %237 = load i32*, i32** %a27_63, align 4
  %238 = getelementptr i32, i32* %237, i32 1
  %239 = load i32, i32* %238, align 4
  %240 = add i32 %236, %239
  store i32 %240, i32* %sum_69, align 4
  %241 = load i32, i32* %sum_69, align 4
  %242 = load i32*, i32** %a28_64, align 4
  %243 = getelementptr i32, i32* %242, i32 0
  %244 = load i32, i32* %243, align 4
  %245 = add i32 %241, %244
  %246 = load i32*, i32** %a28_64, align 4
  %247 = getelementptr i32, i32* %246, i32 1
  %248 = load i32, i32* %247, align 4
  %249 = add i32 %245, %248
  store i32 %249, i32* %sum_69, align 4
  %250 = load i32, i32* %sum_69, align 4
  %251 = load i32*, i32** %a29_65, align 4
  %252 = getelementptr i32, i32* %251, i32 0
  %253 = load i32, i32* %252, align 4
  %254 = add i32 %250, %253
  %255 = load i32*, i32** %a29_65, align 4
  %256 = getelementptr i32, i32* %255, i32 1
  %257 = load i32, i32* %256, align 4
  %258 = add i32 %254, %257
  store i32 %258, i32* %sum_69, align 4
  %259 = load i32, i32* %sum_69, align 4
  %260 = load i32*, i32** %a30_66, align 4
  %261 = getelementptr i32, i32* %260, i32 0
  %262 = load i32, i32* %261, align 4
  %263 = add i32 %259, %262
  %264 = load i32*, i32** %a30_66, align 4
  %265 = getelementptr i32, i32* %264, i32 1
  %266 = load i32, i32* %265, align 4
  %267 = add i32 %263, %266
  store i32 %267, i32* %sum_69, align 4
  %268 = load i32, i32* %sum_69, align 4
  %269 = load i32*, i32** %a31_67, align 4
  %270 = getelementptr i32, i32* %269, i32 0
  %271 = load i32, i32* %270, align 4
  %272 = add i32 %268, %271
  %273 = load i32*, i32** %a31_67, align 4
  %274 = getelementptr i32, i32* %273, i32 1
  %275 = load i32, i32* %274, align 4
  %276 = add i32 %272, %275
  store i32 %276, i32* %sum_69, align 4
  %277 = load i32, i32* %sum_69, align 4
  %278 = load i32*, i32** %a32_68, align 4
  %279 = getelementptr i32, i32* %278, i32 0
  %280 = load i32, i32* %279, align 4
  %281 = add i32 %277, %280
  %282 = load i32*, i32** %a32_68, align 4
  %283 = getelementptr i32, i32* %282, i32 1
  %284 = load i32, i32* %283, align 4
  %285 = add i32 %281, %284
  store i32 %285, i32* %sum_69, align 4
  %286 = load i32, i32* %sum_69, align 4
  ret i32 %286
}

define i32 @param16(i32 %arg0, i32 %arg1, i32 %arg2, i32 %arg3, i32 %arg4, i32 %arg5, i32 %arg6, i32 %arg7, i32 %arg8, i32 %arg9, i32 %arg10, i32 %arg11, i32 %arg12, i32 %arg13, i32 %arg14, i32 %arg15) {
entry:
  %a1_70 = alloca i32, align 4
  store i32 %arg0, i32* %a1_70, align 4
  %a2_71 = alloca i32, align 4
  store i32 %arg1, i32* %a2_71, align 4
  %a3_72 = alloca i32, align 4
  store i32 %arg2, i32* %a3_72, align 4
  %a4_73 = alloca i32, align 4
  store i32 %arg3, i32* %a4_73, align 4
  %a5_74 = alloca i32, align 4
  store i32 %arg4, i32* %a5_74, align 4
  %a6_75 = alloca i32, align 4
  store i32 %arg5, i32* %a6_75, align 4
  %a7_76 = alloca i32, align 4
  store i32 %arg6, i32* %a7_76, align 4
  %a8_77 = alloca i32, align 4
  store i32 %arg7, i32* %a8_77, align 4
  %a9_78 = alloca i32, align 4
  store i32 %arg8, i32* %a9_78, align 4
  %a10_79 = alloca i32, align 4
  store i32 %arg9, i32* %a10_79, align 4
  %a11_80 = alloca i32, align 4
  store i32 %arg10, i32* %a11_80, align 4
  %a12_81 = alloca i32, align 4
  store i32 %arg11, i32* %a12_81, align 4
  %a13_82 = alloca i32, align 4
  store i32 %arg12, i32* %a13_82, align 4
  %a14_83 = alloca i32, align 4
  store i32 %arg13, i32* %a14_83, align 4
  %a15_84 = alloca i32, align 4
  store i32 %arg14, i32* %a15_84, align 4
  %a16_85 = alloca i32, align 4
  store i32 %arg15, i32* %a16_85, align 4
  %arr_86 = alloca [16 x i32], align 4
  %0 = load i32, i32* %a1_70, align 4
  %1 = load i32, i32* %a2_71, align 4
  %2 = load i32, i32* %a3_72, align 4
  %3 = load i32, i32* %a4_73, align 4
  %4 = load i32, i32* %a5_74, align 4
  %5 = load i32, i32* %a6_75, align 4
  %6 = load i32, i32* %a7_76, align 4
  %7 = load i32, i32* %a8_77, align 4
  %8 = load i32, i32* %a9_78, align 4
  %9 = load i32, i32* %a10_79, align 4
  %10 = load i32, i32* %a11_80, align 4
  %11 = load i32, i32* %a12_81, align 4
  %12 = load i32, i32* %a13_82, align 4
  %13 = load i32, i32* %a14_83, align 4
  %14 = load i32, i32* %a15_84, align 4
  %15 = load i32, i32* %a16_85, align 4
  %16 = getelementptr [16 x i32], [16 x i32]* %arr_86, i32 0, i32 0
  store i32 %0, i32* %16, align 4
  %17 = getelementptr [16 x i32], [16 x i32]* %arr_86, i32 0, i32 1
  store i32 %1, i32* %17, align 4
  %18 = getelementptr [16 x i32], [16 x i32]* %arr_86, i32 0, i32 2
  store i32 %2, i32* %18, align 4
  %19 = getelementptr [16 x i32], [16 x i32]* %arr_86, i32 0, i32 3
  store i32 %3, i32* %19, align 4
  %20 = getelementptr [16 x i32], [16 x i32]* %arr_86, i32 0, i32 4
  store i32 %4, i32* %20, align 4
  %21 = getelementptr [16 x i32], [16 x i32]* %arr_86, i32 0, i32 5
  store i32 %5, i32* %21, align 4
  %22 = getelementptr [16 x i32], [16 x i32]* %arr_86, i32 0, i32 6
  store i32 %6, i32* %22, align 4
  %23 = getelementptr [16 x i32], [16 x i32]* %arr_86, i32 0, i32 7
  store i32 %7, i32* %23, align 4
  %24 = getelementptr [16 x i32], [16 x i32]* %arr_86, i32 0, i32 8
  store i32 %8, i32* %24, align 4
  %25 = getelementptr [16 x i32], [16 x i32]* %arr_86, i32 0, i32 9
  store i32 %9, i32* %25, align 4
  %26 = getelementptr [16 x i32], [16 x i32]* %arr_86, i32 0, i32 10
  store i32 %10, i32* %26, align 4
  %27 = getelementptr [16 x i32], [16 x i32]* %arr_86, i32 0, i32 11
  store i32 %11, i32* %27, align 4
  %28 = getelementptr [16 x i32], [16 x i32]* %arr_86, i32 0, i32 12
  store i32 %12, i32* %28, align 4
  %29 = getelementptr [16 x i32], [16 x i32]* %arr_86, i32 0, i32 13
  store i32 %13, i32* %29, align 4
  %30 = getelementptr [16 x i32], [16 x i32]* %arr_86, i32 0, i32 14
  store i32 %14, i32* %30, align 4
  %31 = getelementptr [16 x i32], [16 x i32]* %arr_86, i32 0, i32 15
  store i32 %15, i32* %31, align 4
  %32 = getelementptr [16 x i32], [16 x i32]* %arr_86, i32 0, i32 0
  call void @sort(i32* %32, i32 16)
  %33 = getelementptr [16 x i32], [16 x i32]* %arr_86, i32 0, i32 0
  %34 = load i32, i32* %33, align 4
  %35 = getelementptr [16 x i32], [16 x i32]* %arr_86, i32 0, i32 1
  %36 = load i32, i32* %35, align 4
  %37 = getelementptr [16 x i32], [16 x i32]* %arr_86, i32 0, i32 2
  %38 = load i32, i32* %37, align 4
  %39 = getelementptr [16 x i32], [16 x i32]* %arr_86, i32 0, i32 3
  %40 = load i32, i32* %39, align 4
  %41 = getelementptr [16 x i32], [16 x i32]* %arr_86, i32 0, i32 4
  %42 = load i32, i32* %41, align 4
  %43 = getelementptr [16 x i32], [16 x i32]* %arr_86, i32 0, i32 5
  %44 = load i32, i32* %43, align 4
  %45 = getelementptr [16 x i32], [16 x i32]* %arr_86, i32 0, i32 6
  %46 = load i32, i32* %45, align 4
  %47 = getelementptr [16 x i32], [16 x i32]* %arr_86, i32 0, i32 7
  %48 = load i32, i32* %47, align 4
  %49 = getelementptr [16 x i32], [16 x i32]* %arr_86, i32 0, i32 8
  %50 = load i32, i32* %49, align 4
  %51 = getelementptr [16 x i32], [16 x i32]* %arr_86, i32 0, i32 9
  %52 = load i32, i32* %51, align 4
  %53 = getelementptr [16 x i32], [16 x i32]* %arr_86, i32 0, i32 10
  %54 = load i32, i32* %53, align 4
  %55 = getelementptr [16 x i32], [16 x i32]* %arr_86, i32 0, i32 11
  %56 = load i32, i32* %55, align 4
  %57 = getelementptr [16 x i32], [16 x i32]* %arr_86, i32 0, i32 12
  %58 = load i32, i32* %57, align 4
  %59 = getelementptr [16 x i32], [16 x i32]* %arr_86, i32 0, i32 13
  %60 = load i32, i32* %59, align 4
  %61 = getelementptr [16 x i32], [16 x i32]* %arr_86, i32 0, i32 14
  %62 = load i32, i32* %61, align 4
  %63 = getelementptr [16 x i32], [16 x i32]* %arr_86, i32 0, i32 15
  %64 = load i32, i32* %63, align 4
  %65 = load i32, i32* %a1_70, align 4
  %66 = load i32, i32* %a2_71, align 4
  %67 = load i32, i32* %a3_72, align 4
  %68 = load i32, i32* %a4_73, align 4
  %69 = load i32, i32* %a5_74, align 4
  %70 = load i32, i32* %a6_75, align 4
  %71 = load i32, i32* %a7_76, align 4
  %72 = load i32, i32* %a8_77, align 4
  %73 = load i32, i32* %a9_78, align 4
  %74 = load i32, i32* %a10_79, align 4
  %75 = load i32, i32* %a11_80, align 4
  %76 = load i32, i32* %a12_81, align 4
  %77 = load i32, i32* %a13_82, align 4
  %78 = load i32, i32* %a14_83, align 4
  %79 = load i32, i32* %a15_84, align 4
  %80 = load i32, i32* %a16_85, align 4
  %81 = call i32 @param32_rec(i32 %34, i32 %36, i32 %38, i32 %40, i32 %42, i32 %44, i32 %46, i32 %48, i32 %50, i32 %52, i32 %54, i32 %56, i32 %58, i32 %60, i32 %62, i32 %64, i32 %65, i32 %66, i32 %67, i32 %68, i32 %69, i32 %70, i32 %71, i32 %72, i32 %73, i32 %74, i32 %75, i32 %76, i32 %77, i32 %78, i32 %79, i32 %80)
  ret i32 %81
}

define i32 @main() {
entry:
  %arr_87 = alloca [32 x [2 x i32]], align 4
  %0 = call i32 @getint()
  %1 = call i32 @getint()
  %2 = call i32 @getint()
  %3 = call i32 @getint()
  %4 = call i32 @getint()
  %5 = call i32 @getint()
  %6 = call i32 @getint()
  %7 = call i32 @getint()
  %8 = call i32 @getint()
  %9 = call i32 @getint()
  %10 = call i32 @getint()
  %11 = call i32 @getint()
  %12 = call i32 @getint()
  %13 = call i32 @getint()
  %14 = call i32 @getint()
  %15 = call i32 @getint()
  %16 = call i32 @param16(i32 %0, i32 %1, i32 %2, i32 %3, i32 %4, i32 %5, i32 %6, i32 %7, i32 %8, i32 %9, i32 %10, i32 %11, i32 %12, i32 %13, i32 %14, i32 %15)
  %17 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 0, i32 0
  store i32 %16, i32* %17, align 4
  %18 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 0, i32 1
  store i32 8848, i32* %18, align 4
  %19 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 1, i32 0
  store i32 0, i32* %19, align 4
  %20 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 1, i32 1
  store i32 0, i32* %20, align 4
  %21 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 2, i32 0
  store i32 0, i32* %21, align 4
  %22 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 2, i32 1
  store i32 0, i32* %22, align 4
  %23 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 3, i32 0
  store i32 0, i32* %23, align 4
  %24 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 3, i32 1
  store i32 0, i32* %24, align 4
  %25 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 4, i32 0
  store i32 0, i32* %25, align 4
  %26 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 4, i32 1
  store i32 0, i32* %26, align 4
  %27 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 5, i32 0
  store i32 0, i32* %27, align 4
  %28 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 5, i32 1
  store i32 0, i32* %28, align 4
  %29 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 6, i32 0
  store i32 0, i32* %29, align 4
  %30 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 6, i32 1
  store i32 0, i32* %30, align 4
  %31 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 7, i32 0
  store i32 0, i32* %31, align 4
  %32 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 7, i32 1
  store i32 0, i32* %32, align 4
  %33 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 8, i32 0
  store i32 0, i32* %33, align 4
  %34 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 8, i32 1
  store i32 0, i32* %34, align 4
  %35 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 9, i32 0
  store i32 0, i32* %35, align 4
  %36 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 9, i32 1
  store i32 0, i32* %36, align 4
  %37 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 10, i32 0
  store i32 0, i32* %37, align 4
  %38 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 10, i32 1
  store i32 0, i32* %38, align 4
  %39 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 11, i32 0
  store i32 0, i32* %39, align 4
  %40 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 11, i32 1
  store i32 0, i32* %40, align 4
  %41 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 12, i32 0
  store i32 0, i32* %41, align 4
  %42 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 12, i32 1
  store i32 0, i32* %42, align 4
  %43 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 13, i32 0
  store i32 0, i32* %43, align 4
  %44 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 13, i32 1
  store i32 0, i32* %44, align 4
  %45 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 14, i32 0
  store i32 0, i32* %45, align 4
  %46 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 14, i32 1
  store i32 0, i32* %46, align 4
  %47 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 15, i32 0
  store i32 0, i32* %47, align 4
  %48 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 15, i32 1
  store i32 0, i32* %48, align 4
  %49 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 16, i32 0
  store i32 0, i32* %49, align 4
  %50 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 16, i32 1
  store i32 0, i32* %50, align 4
  %51 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 17, i32 0
  store i32 0, i32* %51, align 4
  %52 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 17, i32 1
  store i32 0, i32* %52, align 4
  %53 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 18, i32 0
  store i32 0, i32* %53, align 4
  %54 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 18, i32 1
  store i32 0, i32* %54, align 4
  %55 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 19, i32 0
  store i32 0, i32* %55, align 4
  %56 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 19, i32 1
  store i32 0, i32* %56, align 4
  %57 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 20, i32 0
  store i32 0, i32* %57, align 4
  %58 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 20, i32 1
  store i32 0, i32* %58, align 4
  %59 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 21, i32 0
  store i32 0, i32* %59, align 4
  %60 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 21, i32 1
  store i32 0, i32* %60, align 4
  %61 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 22, i32 0
  store i32 0, i32* %61, align 4
  %62 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 22, i32 1
  store i32 0, i32* %62, align 4
  %63 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 23, i32 0
  store i32 0, i32* %63, align 4
  %64 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 23, i32 1
  store i32 0, i32* %64, align 4
  %65 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 24, i32 0
  store i32 0, i32* %65, align 4
  %66 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 24, i32 1
  store i32 0, i32* %66, align 4
  %67 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 25, i32 0
  store i32 0, i32* %67, align 4
  %68 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 25, i32 1
  store i32 0, i32* %68, align 4
  %69 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 26, i32 0
  store i32 0, i32* %69, align 4
  %70 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 26, i32 1
  store i32 0, i32* %70, align 4
  %71 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 27, i32 0
  store i32 0, i32* %71, align 4
  %72 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 27, i32 1
  store i32 0, i32* %72, align 4
  %73 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 28, i32 0
  store i32 0, i32* %73, align 4
  %74 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 28, i32 1
  store i32 0, i32* %74, align 4
  %75 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 29, i32 0
  store i32 0, i32* %75, align 4
  %76 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 29, i32 1
  store i32 0, i32* %76, align 4
  %77 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 30, i32 0
  store i32 0, i32* %77, align 4
  %78 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 30, i32 1
  store i32 0, i32* %78, align 4
  %79 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 31, i32 0
  store i32 0, i32* %79, align 4
  %80 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 31, i32 1
  store i32 0, i32* %80, align 4
  %i_88 = alloca i32, align 4
  store i32 1, i32* %i_88, align 4
  br label %w_c0
w_c0:
  %81 = load i32, i32* %i_88, align 4
  %82 = icmp slt i32 %81, 32
  br i1 %82, label %w_b0, label %w_n0
w_b0:
  %83 = load i32, i32* %i_88, align 4
  %84 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 %83, i32 0
  %85 = load i32, i32* %i_88, align 4
  %86 = sub i32 %85, 1
  %87 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 %86, i32 1
  %88 = load i32, i32* %87, align 4
  %89 = sub i32 %88, 1
  store i32 %89, i32* %84, align 4
  %90 = load i32, i32* %i_88, align 4
  %91 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 %90, i32 1
  %92 = load i32, i32* %i_88, align 4
  %93 = sub i32 %92, 1
  %94 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 %93, i32 0
  %95 = load i32, i32* %94, align 4
  %96 = sub i32 %95, 2
  store i32 %96, i32* %91, align 4
  %97 = load i32, i32* %i_88, align 4
  %98 = add i32 %97, 1
  store i32 %98, i32* %i_88, align 4
  br label %w_c0
w_n0:
  %99 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 0
  %100 = getelementptr [2 x i32], [2 x i32]* %99, i32 0, i32 0
  %101 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 1
  %102 = getelementptr [2 x i32], [2 x i32]* %101, i32 0, i32 0
  %103 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 2
  %104 = getelementptr [2 x i32], [2 x i32]* %103, i32 0, i32 0
  %105 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 3
  %106 = getelementptr [2 x i32], [2 x i32]* %105, i32 0, i32 0
  %107 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 4
  %108 = getelementptr [2 x i32], [2 x i32]* %107, i32 0, i32 0
  %109 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 5
  %110 = getelementptr [2 x i32], [2 x i32]* %109, i32 0, i32 0
  %111 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 6
  %112 = getelementptr [2 x i32], [2 x i32]* %111, i32 0, i32 0
  %113 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 7
  %114 = getelementptr [2 x i32], [2 x i32]* %113, i32 0, i32 0
  %115 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 8
  %116 = getelementptr [2 x i32], [2 x i32]* %115, i32 0, i32 0
  %117 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 9
  %118 = getelementptr [2 x i32], [2 x i32]* %117, i32 0, i32 0
  %119 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 10
  %120 = getelementptr [2 x i32], [2 x i32]* %119, i32 0, i32 0
  %121 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 11
  %122 = getelementptr [2 x i32], [2 x i32]* %121, i32 0, i32 0
  %123 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 12
  %124 = getelementptr [2 x i32], [2 x i32]* %123, i32 0, i32 0
  %125 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 13
  %126 = getelementptr [2 x i32], [2 x i32]* %125, i32 0, i32 0
  %127 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 14
  %128 = getelementptr [2 x i32], [2 x i32]* %127, i32 0, i32 0
  %129 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 15
  %130 = getelementptr [2 x i32], [2 x i32]* %129, i32 0, i32 0
  %131 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 16
  %132 = getelementptr [2 x i32], [2 x i32]* %131, i32 0, i32 0
  %133 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 17
  %134 = getelementptr [2 x i32], [2 x i32]* %133, i32 0, i32 0
  %135 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 18
  %136 = getelementptr [2 x i32], [2 x i32]* %135, i32 0, i32 0
  %137 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 19
  %138 = getelementptr [2 x i32], [2 x i32]* %137, i32 0, i32 0
  %139 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 20
  %140 = getelementptr [2 x i32], [2 x i32]* %139, i32 0, i32 0
  %141 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 21
  %142 = getelementptr [2 x i32], [2 x i32]* %141, i32 0, i32 0
  %143 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 22
  %144 = getelementptr [2 x i32], [2 x i32]* %143, i32 0, i32 0
  %145 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 23
  %146 = getelementptr [2 x i32], [2 x i32]* %145, i32 0, i32 0
  %147 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 24
  %148 = getelementptr [2 x i32], [2 x i32]* %147, i32 0, i32 0
  %149 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 25
  %150 = getelementptr [2 x i32], [2 x i32]* %149, i32 0, i32 0
  %151 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 26
  %152 = getelementptr [2 x i32], [2 x i32]* %151, i32 0, i32 0
  %153 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 27
  %154 = getelementptr [2 x i32], [2 x i32]* %153, i32 0, i32 0
  %155 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 28
  %156 = getelementptr [2 x i32], [2 x i32]* %155, i32 0, i32 0
  %157 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 29
  %158 = getelementptr [2 x i32], [2 x i32]* %157, i32 0, i32 0
  %159 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 30
  %160 = getelementptr [2 x i32], [2 x i32]* %159, i32 0, i32 0
  %161 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr_87, i32 0, i32 31
  %162 = getelementptr [2 x i32], [2 x i32]* %161, i32 0, i32 0
  %163 = call i32 @param32_arr(i32* %100, i32* %102, i32* %104, i32* %106, i32* %108, i32* %110, i32* %112, i32* %114, i32* %116, i32* %118, i32* %120, i32* %122, i32* %124, i32* %126, i32* %128, i32* %130, i32* %132, i32* %134, i32* %136, i32* %138, i32* %140, i32* %142, i32* %144, i32* %146, i32* %148, i32* %150, i32* %152, i32* %154, i32* %156, i32* %158, i32* %160, i32* %162)
  call void @putint(i32 %163)
  call void @putch(i32 10)
  ret i32 0
}

declare i32 @getint()

declare void @putint(i32)

declare void @putch(i32)

