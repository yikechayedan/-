; ModuleID = 'moudle'
source_filename = "moudle"

define void @sort(i32* %arg0, i32 %arg1) {
entry:
  %arr = alloca i32*, align 4
  store i32* %arg0, i32** %arr, align 4
  %len = alloca i32, align 4
  store i32 %arg1, i32* %len, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %i, align 4
  %1 = load i32, i32* %len, align 4
  %2 = sub i32 %1, 1
  %3 = icmp slt i32 %0, %2
  br i1 %3, label %w_b0, label %w_n0
w_b0:
  %j = alloca i32, align 4
  %4 = load i32, i32* %i, align 4
  %5 = add i32 %4, 1
  store i32 %5, i32* %j, align 4
  br label %w_c1
w_c1:
  %6 = load i32, i32* %j, align 4
  %7 = load i32, i32* %len, align 4
  %8 = icmp slt i32 %6, %7
  br i1 %8, label %w_b1, label %w_n1
w_b1:
  %9 = load i32, i32* %i, align 4
  %10 = getelementptr i32*, i32** %arr, i32 %9
  %11 = load i32*, i32** %10, align 4
  %12 = load i32, i32* %j, align 4
  %13 = getelementptr i32*, i32** %arr, i32 %12
  %14 = load i32*, i32** %13, align 4
  %15 = icmp slt i32* %11, %14
  br i1 %15, label %if_t2, label %if_n2
if_t2:
  %temp = alloca i32, align 4
  %16 = load i32, i32* %i, align 4
  %17 = getelementptr i32*, i32** %arr, i32 %16
  %18 = load i32*, i32** %17, align 4
  store i32* %18, i32* %temp, align 4
  %19 = load i32, i32* %i, align 4
  %20 = getelementptr i32*, i32** %arr, i32 %19
  %21 = load i32, i32* %j, align 4
  %22 = getelementptr i32*, i32** %arr, i32 %21
  %23 = load i32*, i32** %22, align 4
  store i32* %23, i32** %20, align 4
  %24 = load i32, i32* %j, align 4
  %25 = getelementptr i32*, i32** %arr, i32 %24
  %26 = load i32, i32* %temp, align 4
  store i32 %26, i32** %25, align 4
  br label %if_n2
if_n2:
  %27 = load i32, i32* %j, align 4
  %28 = add i32 %27, 1
  store i32 %28, i32* %j, align 4
  br label %w_c1
w_n1:
  %29 = load i32, i32* %i, align 4
  %30 = add i32 %29, 1
  store i32 %30, i32* %i, align 4
  br label %w_c0
w_n0:
  ret void
}

define i32 @param32_rec(i32 %arg0, i32 %arg1, i32 %arg2, i32 %arg3, i32 %arg4, i32 %arg5, i32 %arg6, i32 %arg7, i32 %arg8, i32 %arg9, i32 %arg10, i32 %arg11, i32 %arg12, i32 %arg13, i32 %arg14, i32 %arg15, i32 %arg16, i32 %arg17, i32 %arg18, i32 %arg19, i32 %arg20, i32 %arg21, i32 %arg22, i32 %arg23, i32 %arg24, i32 %arg25, i32 %arg26, i32 %arg27, i32 %arg28, i32 %arg29, i32 %arg30, i32 %arg31) {
entry:
  %a1 = alloca i32, align 4
  store i32 %arg0, i32* %a1, align 4
  %a2 = alloca i32, align 4
  store i32 %arg1, i32* %a2, align 4
  %a3 = alloca i32, align 4
  store i32 %arg2, i32* %a3, align 4
  %a4 = alloca i32, align 4
  store i32 %arg3, i32* %a4, align 4
  %a5 = alloca i32, align 4
  store i32 %arg4, i32* %a5, align 4
  %a6 = alloca i32, align 4
  store i32 %arg5, i32* %a6, align 4
  %a7 = alloca i32, align 4
  store i32 %arg6, i32* %a7, align 4
  %a8 = alloca i32, align 4
  store i32 %arg7, i32* %a8, align 4
  %a9 = alloca i32, align 4
  store i32 %arg8, i32* %a9, align 4
  %a10 = alloca i32, align 4
  store i32 %arg9, i32* %a10, align 4
  %a11 = alloca i32, align 4
  store i32 %arg10, i32* %a11, align 4
  %a12 = alloca i32, align 4
  store i32 %arg11, i32* %a12, align 4
  %a13 = alloca i32, align 4
  store i32 %arg12, i32* %a13, align 4
  %a14 = alloca i32, align 4
  store i32 %arg13, i32* %a14, align 4
  %a15 = alloca i32, align 4
  store i32 %arg14, i32* %a15, align 4
  %a16 = alloca i32, align 4
  store i32 %arg15, i32* %a16, align 4
  %a17 = alloca i32, align 4
  store i32 %arg16, i32* %a17, align 4
  %a18 = alloca i32, align 4
  store i32 %arg17, i32* %a18, align 4
  %a19 = alloca i32, align 4
  store i32 %arg18, i32* %a19, align 4
  %a20 = alloca i32, align 4
  store i32 %arg19, i32* %a20, align 4
  %a21 = alloca i32, align 4
  store i32 %arg20, i32* %a21, align 4
  %a22 = alloca i32, align 4
  store i32 %arg21, i32* %a22, align 4
  %a23 = alloca i32, align 4
  store i32 %arg22, i32* %a23, align 4
  %a24 = alloca i32, align 4
  store i32 %arg23, i32* %a24, align 4
  %a25 = alloca i32, align 4
  store i32 %arg24, i32* %a25, align 4
  %a26 = alloca i32, align 4
  store i32 %arg25, i32* %a26, align 4
  %a27 = alloca i32, align 4
  store i32 %arg26, i32* %a27, align 4
  %a28 = alloca i32, align 4
  store i32 %arg27, i32* %a28, align 4
  %a29 = alloca i32, align 4
  store i32 %arg28, i32* %a29, align 4
  %a30 = alloca i32, align 4
  store i32 %arg29, i32* %a30, align 4
  %a31 = alloca i32, align 4
  store i32 %arg30, i32* %a31, align 4
  %a32 = alloca i32, align 4
  store i32 %arg31, i32* %a32, align 4
  %0 = load i32, i32* %a1, align 4
  %1 = icmp eq i32 %0, 0
  br i1 %1, label %if_t0, label %if_f0
if_t0:
  %2 = load i32, i32* %a2, align 4
  ret i32 %2
if_f0:
  %3 = load i32, i32* %a1, align 4
  %4 = sub i32 %3, 1
  %5 = load i32, i32* %a2, align 4
  %6 = load i32, i32* %a3, align 4
  %7 = add i32 %5, %6
  %8 = srem i32 %7, 998244353
  %9 = load i32, i32* %a4, align 4
  %10 = load i32, i32* %a5, align 4
  %11 = load i32, i32* %a6, align 4
  %12 = load i32, i32* %a7, align 4
  %13 = load i32, i32* %a8, align 4
  %14 = load i32, i32* %a9, align 4
  %15 = load i32, i32* %a10, align 4
  %16 = load i32, i32* %a11, align 4
  %17 = load i32, i32* %a12, align 4
  %18 = load i32, i32* %a13, align 4
  %19 = load i32, i32* %a14, align 4
  %20 = load i32, i32* %a15, align 4
  %21 = load i32, i32* %a16, align 4
  %22 = load i32, i32* %a17, align 4
  %23 = load i32, i32* %a18, align 4
  %24 = load i32, i32* %a19, align 4
  %25 = load i32, i32* %a20, align 4
  %26 = load i32, i32* %a21, align 4
  %27 = load i32, i32* %a22, align 4
  %28 = load i32, i32* %a23, align 4
  %29 = load i32, i32* %a24, align 4
  %30 = load i32, i32* %a25, align 4
  %31 = load i32, i32* %a26, align 4
  %32 = load i32, i32* %a27, align 4
  %33 = load i32, i32* %a28, align 4
  %34 = load i32, i32* %a29, align 4
  %35 = load i32, i32* %a30, align 4
  %36 = load i32, i32* %a31, align 4
  %37 = load i32, i32* %a32, align 4
  %38 = call i32 @param32_rec(i32 %4, i32 %8, i32 %9, i32 %10, i32 %11, i32 %12, i32 %13, i32 %14, i32 %15, i32 %16, i32 %17, i32 %18, i32 %19, i32 %20, i32 %21, i32 %22, i32 %23, i32 %24, i32 %25, i32 %26, i32 %27, i32 %28, i32 %29, i32 %30, i32 %31, i32 %32, i32 %33, i32 %34, i32 %35, i32 %36, i32 %37, i32 0)
  ret i32 %38
if_n0:
  ret i32 0
}

define i32 @param32_arr(i32* %arg0, i32* %arg1, i32* %arg2, i32* %arg3, i32* %arg4, i32* %arg5, i32* %arg6, i32* %arg7, i32* %arg8, i32* %arg9, i32* %arg10, i32* %arg11, i32* %arg12, i32* %arg13, i32* %arg14, i32* %arg15, i32* %arg16, i32* %arg17, i32* %arg18, i32* %arg19, i32* %arg20, i32* %arg21, i32* %arg22, i32* %arg23, i32* %arg24, i32* %arg25, i32* %arg26, i32* %arg27, i32* %arg28, i32* %arg29, i32* %arg30, i32* %arg31) {
entry:
  %a1 = alloca i32*, align 4
  store i32* %arg0, i32** %a1, align 4
  %a2 = alloca i32*, align 4
  store i32* %arg1, i32** %a2, align 4
  %a3 = alloca i32*, align 4
  store i32* %arg2, i32** %a3, align 4
  %a4 = alloca i32*, align 4
  store i32* %arg3, i32** %a4, align 4
  %a5 = alloca i32*, align 4
  store i32* %arg4, i32** %a5, align 4
  %a6 = alloca i32*, align 4
  store i32* %arg5, i32** %a6, align 4
  %a7 = alloca i32*, align 4
  store i32* %arg6, i32** %a7, align 4
  %a8 = alloca i32*, align 4
  store i32* %arg7, i32** %a8, align 4
  %a9 = alloca i32*, align 4
  store i32* %arg8, i32** %a9, align 4
  %a10 = alloca i32*, align 4
  store i32* %arg9, i32** %a10, align 4
  %a11 = alloca i32*, align 4
  store i32* %arg10, i32** %a11, align 4
  %a12 = alloca i32*, align 4
  store i32* %arg11, i32** %a12, align 4
  %a13 = alloca i32*, align 4
  store i32* %arg12, i32** %a13, align 4
  %a14 = alloca i32*, align 4
  store i32* %arg13, i32** %a14, align 4
  %a15 = alloca i32*, align 4
  store i32* %arg14, i32** %a15, align 4
  %a16 = alloca i32*, align 4
  store i32* %arg15, i32** %a16, align 4
  %a17 = alloca i32*, align 4
  store i32* %arg16, i32** %a17, align 4
  %a18 = alloca i32*, align 4
  store i32* %arg17, i32** %a18, align 4
  %a19 = alloca i32*, align 4
  store i32* %arg18, i32** %a19, align 4
  %a20 = alloca i32*, align 4
  store i32* %arg19, i32** %a20, align 4
  %a21 = alloca i32*, align 4
  store i32* %arg20, i32** %a21, align 4
  %a22 = alloca i32*, align 4
  store i32* %arg21, i32** %a22, align 4
  %a23 = alloca i32*, align 4
  store i32* %arg22, i32** %a23, align 4
  %a24 = alloca i32*, align 4
  store i32* %arg23, i32** %a24, align 4
  %a25 = alloca i32*, align 4
  store i32* %arg24, i32** %a25, align 4
  %a26 = alloca i32*, align 4
  store i32* %arg25, i32** %a26, align 4
  %a27 = alloca i32*, align 4
  store i32* %arg26, i32** %a27, align 4
  %a28 = alloca i32*, align 4
  store i32* %arg27, i32** %a28, align 4
  %a29 = alloca i32*, align 4
  store i32* %arg28, i32** %a29, align 4
  %a30 = alloca i32*, align 4
  store i32* %arg29, i32** %a30, align 4
  %a31 = alloca i32*, align 4
  store i32* %arg30, i32** %a31, align 4
  %a32 = alloca i32*, align 4
  store i32* %arg31, i32** %a32, align 4
  %sum = alloca i32, align 4
  %0 = getelementptr i32*, i32** %a1, i32 0
  %1 = load i32*, i32** %0, align 4
  %2 = getelementptr i32*, i32** %a1, i32 1
  %3 = load i32*, i32** %2, align 4
  %4 = add i32* %1, %3
  store i32* %4, i32* %sum, align 4
  %5 = load i32, i32* %sum, align 4
  %6 = getelementptr i32*, i32** %a2, i32 0
  %7 = load i32*, i32** %6, align 4
  %8 = add i32 %5, %7
  %9 = getelementptr i32*, i32** %a2, i32 1
  %10 = load i32*, i32** %9, align 4
  %11 = add i32 %8, %10
  store i32 %11, i32* %sum, align 4
  %12 = load i32, i32* %sum, align 4
  %13 = getelementptr i32*, i32** %a3, i32 0
  %14 = load i32*, i32** %13, align 4
  %15 = add i32 %12, %14
  %16 = getelementptr i32*, i32** %a3, i32 1
  %17 = load i32*, i32** %16, align 4
  %18 = add i32 %15, %17
  store i32 %18, i32* %sum, align 4
  %19 = load i32, i32* %sum, align 4
  %20 = getelementptr i32*, i32** %a4, i32 0
  %21 = load i32*, i32** %20, align 4
  %22 = add i32 %19, %21
  %23 = getelementptr i32*, i32** %a4, i32 1
  %24 = load i32*, i32** %23, align 4
  %25 = add i32 %22, %24
  store i32 %25, i32* %sum, align 4
  %26 = load i32, i32* %sum, align 4
  %27 = getelementptr i32*, i32** %a5, i32 0
  %28 = load i32*, i32** %27, align 4
  %29 = add i32 %26, %28
  %30 = getelementptr i32*, i32** %a5, i32 1
  %31 = load i32*, i32** %30, align 4
  %32 = add i32 %29, %31
  store i32 %32, i32* %sum, align 4
  %33 = load i32, i32* %sum, align 4
  %34 = getelementptr i32*, i32** %a6, i32 0
  %35 = load i32*, i32** %34, align 4
  %36 = add i32 %33, %35
  %37 = getelementptr i32*, i32** %a6, i32 1
  %38 = load i32*, i32** %37, align 4
  %39 = add i32 %36, %38
  store i32 %39, i32* %sum, align 4
  %40 = load i32, i32* %sum, align 4
  %41 = getelementptr i32*, i32** %a7, i32 0
  %42 = load i32*, i32** %41, align 4
  %43 = add i32 %40, %42
  %44 = getelementptr i32*, i32** %a7, i32 1
  %45 = load i32*, i32** %44, align 4
  %46 = add i32 %43, %45
  store i32 %46, i32* %sum, align 4
  %47 = load i32, i32* %sum, align 4
  %48 = getelementptr i32*, i32** %a8, i32 0
  %49 = load i32*, i32** %48, align 4
  %50 = add i32 %47, %49
  %51 = getelementptr i32*, i32** %a8, i32 1
  %52 = load i32*, i32** %51, align 4
  %53 = add i32 %50, %52
  store i32 %53, i32* %sum, align 4
  %54 = load i32, i32* %sum, align 4
  %55 = getelementptr i32*, i32** %a9, i32 0
  %56 = load i32*, i32** %55, align 4
  %57 = add i32 %54, %56
  %58 = getelementptr i32*, i32** %a9, i32 1
  %59 = load i32*, i32** %58, align 4
  %60 = add i32 %57, %59
  store i32 %60, i32* %sum, align 4
  %61 = load i32, i32* %sum, align 4
  %62 = getelementptr i32*, i32** %a10, i32 0
  %63 = load i32*, i32** %62, align 4
  %64 = add i32 %61, %63
  %65 = getelementptr i32*, i32** %a10, i32 1
  %66 = load i32*, i32** %65, align 4
  %67 = add i32 %64, %66
  store i32 %67, i32* %sum, align 4
  %68 = load i32, i32* %sum, align 4
  %69 = getelementptr i32*, i32** %a11, i32 0
  %70 = load i32*, i32** %69, align 4
  %71 = add i32 %68, %70
  %72 = getelementptr i32*, i32** %a11, i32 1
  %73 = load i32*, i32** %72, align 4
  %74 = add i32 %71, %73
  store i32 %74, i32* %sum, align 4
  %75 = load i32, i32* %sum, align 4
  %76 = getelementptr i32*, i32** %a12, i32 0
  %77 = load i32*, i32** %76, align 4
  %78 = add i32 %75, %77
  %79 = getelementptr i32*, i32** %a12, i32 1
  %80 = load i32*, i32** %79, align 4
  %81 = add i32 %78, %80
  store i32 %81, i32* %sum, align 4
  %82 = load i32, i32* %sum, align 4
  %83 = getelementptr i32*, i32** %a13, i32 0
  %84 = load i32*, i32** %83, align 4
  %85 = add i32 %82, %84
  %86 = getelementptr i32*, i32** %a13, i32 1
  %87 = load i32*, i32** %86, align 4
  %88 = add i32 %85, %87
  store i32 %88, i32* %sum, align 4
  %89 = load i32, i32* %sum, align 4
  %90 = getelementptr i32*, i32** %a14, i32 0
  %91 = load i32*, i32** %90, align 4
  %92 = add i32 %89, %91
  %93 = getelementptr i32*, i32** %a14, i32 1
  %94 = load i32*, i32** %93, align 4
  %95 = add i32 %92, %94
  store i32 %95, i32* %sum, align 4
  %96 = load i32, i32* %sum, align 4
  %97 = getelementptr i32*, i32** %a15, i32 0
  %98 = load i32*, i32** %97, align 4
  %99 = add i32 %96, %98
  %100 = getelementptr i32*, i32** %a15, i32 1
  %101 = load i32*, i32** %100, align 4
  %102 = add i32 %99, %101
  store i32 %102, i32* %sum, align 4
  %103 = load i32, i32* %sum, align 4
  %104 = getelementptr i32*, i32** %a16, i32 0
  %105 = load i32*, i32** %104, align 4
  %106 = add i32 %103, %105
  %107 = getelementptr i32*, i32** %a16, i32 1
  %108 = load i32*, i32** %107, align 4
  %109 = add i32 %106, %108
  store i32 %109, i32* %sum, align 4
  %110 = load i32, i32* %sum, align 4
  %111 = getelementptr i32*, i32** %a17, i32 0
  %112 = load i32*, i32** %111, align 4
  %113 = add i32 %110, %112
  %114 = getelementptr i32*, i32** %a17, i32 1
  %115 = load i32*, i32** %114, align 4
  %116 = add i32 %113, %115
  store i32 %116, i32* %sum, align 4
  %117 = load i32, i32* %sum, align 4
  %118 = getelementptr i32*, i32** %a18, i32 0
  %119 = load i32*, i32** %118, align 4
  %120 = add i32 %117, %119
  %121 = getelementptr i32*, i32** %a18, i32 1
  %122 = load i32*, i32** %121, align 4
  %123 = add i32 %120, %122
  store i32 %123, i32* %sum, align 4
  %124 = load i32, i32* %sum, align 4
  %125 = getelementptr i32*, i32** %a19, i32 0
  %126 = load i32*, i32** %125, align 4
  %127 = add i32 %124, %126
  %128 = getelementptr i32*, i32** %a19, i32 1
  %129 = load i32*, i32** %128, align 4
  %130 = add i32 %127, %129
  store i32 %130, i32* %sum, align 4
  %131 = load i32, i32* %sum, align 4
  %132 = getelementptr i32*, i32** %a20, i32 0
  %133 = load i32*, i32** %132, align 4
  %134 = add i32 %131, %133
  %135 = getelementptr i32*, i32** %a20, i32 1
  %136 = load i32*, i32** %135, align 4
  %137 = add i32 %134, %136
  store i32 %137, i32* %sum, align 4
  %138 = load i32, i32* %sum, align 4
  %139 = getelementptr i32*, i32** %a21, i32 0
  %140 = load i32*, i32** %139, align 4
  %141 = add i32 %138, %140
  %142 = getelementptr i32*, i32** %a21, i32 1
  %143 = load i32*, i32** %142, align 4
  %144 = add i32 %141, %143
  store i32 %144, i32* %sum, align 4
  %145 = load i32, i32* %sum, align 4
  %146 = getelementptr i32*, i32** %a22, i32 0
  %147 = load i32*, i32** %146, align 4
  %148 = add i32 %145, %147
  %149 = getelementptr i32*, i32** %a22, i32 1
  %150 = load i32*, i32** %149, align 4
  %151 = add i32 %148, %150
  store i32 %151, i32* %sum, align 4
  %152 = load i32, i32* %sum, align 4
  %153 = getelementptr i32*, i32** %a23, i32 0
  %154 = load i32*, i32** %153, align 4
  %155 = add i32 %152, %154
  %156 = getelementptr i32*, i32** %a23, i32 1
  %157 = load i32*, i32** %156, align 4
  %158 = add i32 %155, %157
  store i32 %158, i32* %sum, align 4
  %159 = load i32, i32* %sum, align 4
  %160 = getelementptr i32*, i32** %a24, i32 0
  %161 = load i32*, i32** %160, align 4
  %162 = add i32 %159, %161
  %163 = getelementptr i32*, i32** %a24, i32 1
  %164 = load i32*, i32** %163, align 4
  %165 = add i32 %162, %164
  store i32 %165, i32* %sum, align 4
  %166 = load i32, i32* %sum, align 4
  %167 = getelementptr i32*, i32** %a25, i32 0
  %168 = load i32*, i32** %167, align 4
  %169 = add i32 %166, %168
  %170 = getelementptr i32*, i32** %a25, i32 1
  %171 = load i32*, i32** %170, align 4
  %172 = add i32 %169, %171
  store i32 %172, i32* %sum, align 4
  %173 = load i32, i32* %sum, align 4
  %174 = getelementptr i32*, i32** %a26, i32 0
  %175 = load i32*, i32** %174, align 4
  %176 = add i32 %173, %175
  %177 = getelementptr i32*, i32** %a26, i32 1
  %178 = load i32*, i32** %177, align 4
  %179 = add i32 %176, %178
  store i32 %179, i32* %sum, align 4
  %180 = load i32, i32* %sum, align 4
  %181 = getelementptr i32*, i32** %a27, i32 0
  %182 = load i32*, i32** %181, align 4
  %183 = add i32 %180, %182
  %184 = getelementptr i32*, i32** %a27, i32 1
  %185 = load i32*, i32** %184, align 4
  %186 = add i32 %183, %185
  store i32 %186, i32* %sum, align 4
  %187 = load i32, i32* %sum, align 4
  %188 = getelementptr i32*, i32** %a28, i32 0
  %189 = load i32*, i32** %188, align 4
  %190 = add i32 %187, %189
  %191 = getelementptr i32*, i32** %a28, i32 1
  %192 = load i32*, i32** %191, align 4
  %193 = add i32 %190, %192
  store i32 %193, i32* %sum, align 4
  %194 = load i32, i32* %sum, align 4
  %195 = getelementptr i32*, i32** %a29, i32 0
  %196 = load i32*, i32** %195, align 4
  %197 = add i32 %194, %196
  %198 = getelementptr i32*, i32** %a29, i32 1
  %199 = load i32*, i32** %198, align 4
  %200 = add i32 %197, %199
  store i32 %200, i32* %sum, align 4
  %201 = load i32, i32* %sum, align 4
  %202 = getelementptr i32*, i32** %a30, i32 0
  %203 = load i32*, i32** %202, align 4
  %204 = add i32 %201, %203
  %205 = getelementptr i32*, i32** %a30, i32 1
  %206 = load i32*, i32** %205, align 4
  %207 = add i32 %204, %206
  store i32 %207, i32* %sum, align 4
  %208 = load i32, i32* %sum, align 4
  %209 = getelementptr i32*, i32** %a31, i32 0
  %210 = load i32*, i32** %209, align 4
  %211 = add i32 %208, %210
  %212 = getelementptr i32*, i32** %a31, i32 1
  %213 = load i32*, i32** %212, align 4
  %214 = add i32 %211, %213
  store i32 %214, i32* %sum, align 4
  %215 = load i32, i32* %sum, align 4
  %216 = getelementptr i32*, i32** %a32, i32 0
  %217 = load i32*, i32** %216, align 4
  %218 = add i32 %215, %217
  %219 = getelementptr i32*, i32** %a32, i32 1
  %220 = load i32*, i32** %219, align 4
  %221 = add i32 %218, %220
  store i32 %221, i32* %sum, align 4
  %222 = load i32, i32* %sum, align 4
  ret i32 %222
}

define i32 @param16(i32 %arg0, i32 %arg1, i32 %arg2, i32 %arg3, i32 %arg4, i32 %arg5, i32 %arg6, i32 %arg7, i32 %arg8, i32 %arg9, i32 %arg10, i32 %arg11, i32 %arg12, i32 %arg13, i32 %arg14, i32 %arg15) {
entry:
  %a1 = alloca i32, align 4
  store i32 %arg0, i32* %a1, align 4
  %a2 = alloca i32, align 4
  store i32 %arg1, i32* %a2, align 4
  %a3 = alloca i32, align 4
  store i32 %arg2, i32* %a3, align 4
  %a4 = alloca i32, align 4
  store i32 %arg3, i32* %a4, align 4
  %a5 = alloca i32, align 4
  store i32 %arg4, i32* %a5, align 4
  %a6 = alloca i32, align 4
  store i32 %arg5, i32* %a6, align 4
  %a7 = alloca i32, align 4
  store i32 %arg6, i32* %a7, align 4
  %a8 = alloca i32, align 4
  store i32 %arg7, i32* %a8, align 4
  %a9 = alloca i32, align 4
  store i32 %arg8, i32* %a9, align 4
  %a10 = alloca i32, align 4
  store i32 %arg9, i32* %a10, align 4
  %a11 = alloca i32, align 4
  store i32 %arg10, i32* %a11, align 4
  %a12 = alloca i32, align 4
  store i32 %arg11, i32* %a12, align 4
  %a13 = alloca i32, align 4
  store i32 %arg12, i32* %a13, align 4
  %a14 = alloca i32, align 4
  store i32 %arg13, i32* %a14, align 4
  %a15 = alloca i32, align 4
  store i32 %arg14, i32* %a15, align 4
  %a16 = alloca i32, align 4
  store i32 %arg15, i32* %a16, align 4
  %arr = alloca [16 x i32], align 4
  %0 = load i32, i32* %a1, align 4
  %1 = load i32, i32* %a2, align 4
  %2 = load i32, i32* %a3, align 4
  %3 = load i32, i32* %a4, align 4
  %4 = load i32, i32* %a5, align 4
  %5 = load i32, i32* %a6, align 4
  %6 = load i32, i32* %a7, align 4
  %7 = load i32, i32* %a8, align 4
  %8 = load i32, i32* %a9, align 4
  %9 = load i32, i32* %a10, align 4
  %10 = load i32, i32* %a11, align 4
  %11 = load i32, i32* %a12, align 4
  %12 = load i32, i32* %a13, align 4
  %13 = load i32, i32* %a14, align 4
  %14 = load i32, i32* %a15, align 4
  %15 = load i32, i32* %a16, align 4
  %16 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 0
  store i32 %0, i32* %16, align 4
  %17 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 1
  store i32 %1, i32* %17, align 4
  %18 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 2
  store i32 %2, i32* %18, align 4
  %19 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 3
  store i32 %3, i32* %19, align 4
  %20 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 4
  store i32 %4, i32* %20, align 4
  %21 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 5
  store i32 %5, i32* %21, align 4
  %22 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 6
  store i32 %6, i32* %22, align 4
  %23 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 7
  store i32 %7, i32* %23, align 4
  %24 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 8
  store i32 %8, i32* %24, align 4
  %25 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 9
  store i32 %9, i32* %25, align 4
  %26 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 10
  store i32 %10, i32* %26, align 4
  %27 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 11
  store i32 %11, i32* %27, align 4
  %28 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 12
  store i32 %12, i32* %28, align 4
  %29 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 13
  store i32 %13, i32* %29, align 4
  %30 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 14
  store i32 %14, i32* %30, align 4
  %31 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 15
  store i32 %15, i32* %31, align 4
  %32 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 0
  call void @sort(i32* %32, i32 16)
  %34 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 0
  %35 = load i32, i32* %34, align 4
  %36 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 1
  %37 = load i32, i32* %36, align 4
  %38 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 2
  %39 = load i32, i32* %38, align 4
  %40 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 3
  %41 = load i32, i32* %40, align 4
  %42 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 4
  %43 = load i32, i32* %42, align 4
  %44 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 5
  %45 = load i32, i32* %44, align 4
  %46 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 6
  %47 = load i32, i32* %46, align 4
  %48 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 7
  %49 = load i32, i32* %48, align 4
  %50 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 8
  %51 = load i32, i32* %50, align 4
  %52 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 9
  %53 = load i32, i32* %52, align 4
  %54 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 10
  %55 = load i32, i32* %54, align 4
  %56 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 11
  %57 = load i32, i32* %56, align 4
  %58 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 12
  %59 = load i32, i32* %58, align 4
  %60 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 13
  %61 = load i32, i32* %60, align 4
  %62 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 14
  %63 = load i32, i32* %62, align 4
  %64 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 15
  %65 = load i32, i32* %64, align 4
  %66 = load i32, i32* %a1, align 4
  %67 = load i32, i32* %a2, align 4
  %68 = load i32, i32* %a3, align 4
  %69 = load i32, i32* %a4, align 4
  %70 = load i32, i32* %a5, align 4
  %71 = load i32, i32* %a6, align 4
  %72 = load i32, i32* %a7, align 4
  %73 = load i32, i32* %a8, align 4
  %74 = load i32, i32* %a9, align 4
  %75 = load i32, i32* %a10, align 4
  %76 = load i32, i32* %a11, align 4
  %77 = load i32, i32* %a12, align 4
  %78 = load i32, i32* %a13, align 4
  %79 = load i32, i32* %a14, align 4
  %80 = load i32, i32* %a15, align 4
  %81 = load i32, i32* %a16, align 4
  %82 = call i32 @param32_rec(i32 %35, i32 %37, i32 %39, i32 %41, i32 %43, i32 %45, i32 %47, i32 %49, i32 %51, i32 %53, i32 %55, i32 %57, i32 %59, i32 %61, i32 %63, i32 %65, i32 %66, i32 %67, i32 %68, i32 %69, i32 %70, i32 %71, i32 %72, i32 %73, i32 %74, i32 %75, i32 %76, i32 %77, i32 %78, i32 %79, i32 %80, i32 %81)
  ret i32 %82
}

define i32 @main() {
entry:
  %arr = alloca [32 x [2 x i32]], align 4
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
  %17 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 0, i32 0
  store i32 %16, i32* %17, align 4
  %18 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 0, i32 1
  store i32 8848, i32* %18, align 4
  %19 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 1, i32 0
  store i32 0, i32* %19, align 4
  %20 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 1, i32 1
  store i32 0, i32* %20, align 4
  %21 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 2, i32 0
  store i32 0, i32* %21, align 4
  %22 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 2, i32 1
  store i32 0, i32* %22, align 4
  %23 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 3, i32 0
  store i32 0, i32* %23, align 4
  %24 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 3, i32 1
  store i32 0, i32* %24, align 4
  %25 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 4, i32 0
  store i32 0, i32* %25, align 4
  %26 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 4, i32 1
  store i32 0, i32* %26, align 4
  %27 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 5, i32 0
  store i32 0, i32* %27, align 4
  %28 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 5, i32 1
  store i32 0, i32* %28, align 4
  %29 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 6, i32 0
  store i32 0, i32* %29, align 4
  %30 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 6, i32 1
  store i32 0, i32* %30, align 4
  %31 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 7, i32 0
  store i32 0, i32* %31, align 4
  %32 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 7, i32 1
  store i32 0, i32* %32, align 4
  %33 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 8, i32 0
  store i32 0, i32* %33, align 4
  %34 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 8, i32 1
  store i32 0, i32* %34, align 4
  %35 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 9, i32 0
  store i32 0, i32* %35, align 4
  %36 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 9, i32 1
  store i32 0, i32* %36, align 4
  %37 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 10, i32 0
  store i32 0, i32* %37, align 4
  %38 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 10, i32 1
  store i32 0, i32* %38, align 4
  %39 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 11, i32 0
  store i32 0, i32* %39, align 4
  %40 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 11, i32 1
  store i32 0, i32* %40, align 4
  %41 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 12, i32 0
  store i32 0, i32* %41, align 4
  %42 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 12, i32 1
  store i32 0, i32* %42, align 4
  %43 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 13, i32 0
  store i32 0, i32* %43, align 4
  %44 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 13, i32 1
  store i32 0, i32* %44, align 4
  %45 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 14, i32 0
  store i32 0, i32* %45, align 4
  %46 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 14, i32 1
  store i32 0, i32* %46, align 4
  %47 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 15, i32 0
  store i32 0, i32* %47, align 4
  %48 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 15, i32 1
  store i32 0, i32* %48, align 4
  %49 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 16, i32 0
  store i32 0, i32* %49, align 4
  %50 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 16, i32 1
  store i32 0, i32* %50, align 4
  %51 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 17, i32 0
  store i32 0, i32* %51, align 4
  %52 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 17, i32 1
  store i32 0, i32* %52, align 4
  %53 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 18, i32 0
  store i32 0, i32* %53, align 4
  %54 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 18, i32 1
  store i32 0, i32* %54, align 4
  %55 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 19, i32 0
  store i32 0, i32* %55, align 4
  %56 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 19, i32 1
  store i32 0, i32* %56, align 4
  %57 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 20, i32 0
  store i32 0, i32* %57, align 4
  %58 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 20, i32 1
  store i32 0, i32* %58, align 4
  %59 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 21, i32 0
  store i32 0, i32* %59, align 4
  %60 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 21, i32 1
  store i32 0, i32* %60, align 4
  %61 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 22, i32 0
  store i32 0, i32* %61, align 4
  %62 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 22, i32 1
  store i32 0, i32* %62, align 4
  %63 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 23, i32 0
  store i32 0, i32* %63, align 4
  %64 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 23, i32 1
  store i32 0, i32* %64, align 4
  %65 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 24, i32 0
  store i32 0, i32* %65, align 4
  %66 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 24, i32 1
  store i32 0, i32* %66, align 4
  %67 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 25, i32 0
  store i32 0, i32* %67, align 4
  %68 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 25, i32 1
  store i32 0, i32* %68, align 4
  %69 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 26, i32 0
  store i32 0, i32* %69, align 4
  %70 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 26, i32 1
  store i32 0, i32* %70, align 4
  %71 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 27, i32 0
  store i32 0, i32* %71, align 4
  %72 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 27, i32 1
  store i32 0, i32* %72, align 4
  %73 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 28, i32 0
  store i32 0, i32* %73, align 4
  %74 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 28, i32 1
  store i32 0, i32* %74, align 4
  %75 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 29, i32 0
  store i32 0, i32* %75, align 4
  %76 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 29, i32 1
  store i32 0, i32* %76, align 4
  %77 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 30, i32 0
  store i32 0, i32* %77, align 4
  %78 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 30, i32 1
  store i32 0, i32* %78, align 4
  %79 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 31, i32 0
  store i32 0, i32* %79, align 4
  %80 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 31, i32 1
  store i32 0, i32* %80, align 4
  %i = alloca i32, align 4
  store i32 1, i32* %i, align 4
  br label %w_c0
w_c0:
  %81 = load i32, i32* %i, align 4
  %82 = icmp slt i32 %81, 32
  br i1 %82, label %w_b0, label %w_n0
w_b0:
  %83 = load i32, i32* %i, align 4
  %84 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 %83, i32 0
  %85 = load i32, i32* %i, align 4
  %86 = sub i32 %85, 1
  %87 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 %86, i32 1
  %88 = load i32, i32* %87, align 4
  %89 = sub i32 %88, 1
  store i32 %89, i32* %84, align 4
  %90 = load i32, i32* %i, align 4
  %91 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 %90, i32 1
  %92 = load i32, i32* %i, align 4
  %93 = sub i32 %92, 1
  %94 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 %93, i32 0
  %95 = load i32, i32* %94, align 4
  %96 = sub i32 %95, 2
  store i32 %96, i32* %91, align 4
  %97 = load i32, i32* %i, align 4
  %98 = add i32 %97, 1
  store i32 %98, i32* %i, align 4
  br label %w_c0
w_n0:
  %99 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 0
  %100 = getelementptr [2 x i32], [2 x i32]* %99, i32 0, i32 0
  %101 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 1
  %102 = getelementptr [2 x i32], [2 x i32]* %101, i32 0, i32 0
  %103 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 2
  %104 = getelementptr [2 x i32], [2 x i32]* %103, i32 0, i32 0
  %105 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 3
  %106 = getelementptr [2 x i32], [2 x i32]* %105, i32 0, i32 0
  %107 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 4
  %108 = getelementptr [2 x i32], [2 x i32]* %107, i32 0, i32 0
  %109 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 5
  %110 = getelementptr [2 x i32], [2 x i32]* %109, i32 0, i32 0
  %111 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 6
  %112 = getelementptr [2 x i32], [2 x i32]* %111, i32 0, i32 0
  %113 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 7
  %114 = getelementptr [2 x i32], [2 x i32]* %113, i32 0, i32 0
  %115 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 8
  %116 = getelementptr [2 x i32], [2 x i32]* %115, i32 0, i32 0
  %117 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 9
  %118 = getelementptr [2 x i32], [2 x i32]* %117, i32 0, i32 0
  %119 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 10
  %120 = getelementptr [2 x i32], [2 x i32]* %119, i32 0, i32 0
  %121 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 11
  %122 = getelementptr [2 x i32], [2 x i32]* %121, i32 0, i32 0
  %123 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 12
  %124 = getelementptr [2 x i32], [2 x i32]* %123, i32 0, i32 0
  %125 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 13
  %126 = getelementptr [2 x i32], [2 x i32]* %125, i32 0, i32 0
  %127 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 14
  %128 = getelementptr [2 x i32], [2 x i32]* %127, i32 0, i32 0
  %129 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 15
  %130 = getelementptr [2 x i32], [2 x i32]* %129, i32 0, i32 0
  %131 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 16
  %132 = getelementptr [2 x i32], [2 x i32]* %131, i32 0, i32 0
  %133 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 17
  %134 = getelementptr [2 x i32], [2 x i32]* %133, i32 0, i32 0
  %135 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 18
  %136 = getelementptr [2 x i32], [2 x i32]* %135, i32 0, i32 0
  %137 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 19
  %138 = getelementptr [2 x i32], [2 x i32]* %137, i32 0, i32 0
  %139 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 20
  %140 = getelementptr [2 x i32], [2 x i32]* %139, i32 0, i32 0
  %141 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 21
  %142 = getelementptr [2 x i32], [2 x i32]* %141, i32 0, i32 0
  %143 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 22
  %144 = getelementptr [2 x i32], [2 x i32]* %143, i32 0, i32 0
  %145 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 23
  %146 = getelementptr [2 x i32], [2 x i32]* %145, i32 0, i32 0
  %147 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 24
  %148 = getelementptr [2 x i32], [2 x i32]* %147, i32 0, i32 0
  %149 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 25
  %150 = getelementptr [2 x i32], [2 x i32]* %149, i32 0, i32 0
  %151 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 26
  %152 = getelementptr [2 x i32], [2 x i32]* %151, i32 0, i32 0
  %153 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 27
  %154 = getelementptr [2 x i32], [2 x i32]* %153, i32 0, i32 0
  %155 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 28
  %156 = getelementptr [2 x i32], [2 x i32]* %155, i32 0, i32 0
  %157 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 29
  %158 = getelementptr [2 x i32], [2 x i32]* %157, i32 0, i32 0
  %159 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 30
  %160 = getelementptr [2 x i32], [2 x i32]* %159, i32 0, i32 0
  %161 = getelementptr [32 x [2 x i32]], [32 x [2 x i32]]* %arr, i32 0, i32 31
  %162 = getelementptr [2 x i32], [2 x i32]* %161, i32 0, i32 0
  %163 = call i32 @param32_arr(i32* %100, i32* %102, i32* %104, i32* %106, i32* %108, i32* %110, i32* %112, i32* %114, i32* %116, i32* %118, i32* %120, i32* %122, i32* %124, i32* %126, i32* %128, i32* %130, i32* %132, i32* %134, i32* %136, i32* %138, i32* %140, i32* %142, i32* %144, i32* %146, i32* %148, i32* %150, i32* %152, i32* %154, i32* %156, i32* %158, i32* %160, i32* %162)
  call void @putint(i32 %163)
  call void @putch(i32 10)
  ret i32 0
}

declare i32 @getint()

declare void @putint(i32)

declare void @putch(i32)

