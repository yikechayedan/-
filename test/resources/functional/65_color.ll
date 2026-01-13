; ModuleID = 'module'
source_filename = "module"

@maxn = global i32 18, align 4
@mod = global i32 1000000007, align 4
@dp = global [18 x [18 x [18 x [18 x [18 x [7 x i32]]]]]] zeroinitializer, align 4
@list = global [200 x i32] zeroinitializer, align 4
@cns = global [20 x i32] zeroinitializer, align 4

define i32 @equal(i32 %arg0, i32 %arg1) {
entry:
  %a_0 = alloca i32, align 4
  store i32 %arg0, i32* %a_0, align 4
  %b_1 = alloca i32, align 4
  store i32 %arg1, i32* %b_1, align 4
  %0 = load i32, i32* %a_0, align 4
  %1 = load i32, i32* %b_1, align 4
  %2 = icmp eq i32 %0, %1
  br i1 %2, label %if_t0, label %if_n0
if_t0:
  ret i32 1
if_n0:
  ret i32 0
}

define i32 @dfs(i32 %arg0, i32 %arg1, i32 %arg2, i32 %arg3, i32 %arg4, i32 %arg5) {
entry:
  %a_2 = alloca i32, align 4
  store i32 %arg0, i32* %a_2, align 4
  %b_3 = alloca i32, align 4
  store i32 %arg1, i32* %b_3, align 4
  %c_4 = alloca i32, align 4
  store i32 %arg2, i32* %c_4, align 4
  %d_5 = alloca i32, align 4
  store i32 %arg3, i32* %d_5, align 4
  %e_6 = alloca i32, align 4
  store i32 %arg4, i32* %e_6, align 4
  %last_7 = alloca i32, align 4
  store i32 %arg5, i32* %last_7, align 4
  %0 = load i32, i32* %a_2, align 4
  %1 = load i32, i32* %b_3, align 4
  %2 = load i32, i32* %c_4, align 4
  %3 = load i32, i32* %d_5, align 4
  %4 = load i32, i32* %e_6, align 4
  %5 = load i32, i32* %last_7, align 4
  %6 = getelementptr [18 x [18 x [18 x [18 x [18 x [7 x i32]]]]]], [18 x [18 x [18 x [18 x [18 x [7 x i32]]]]]]* @dp, i32 0, i32 %0, i32 %1, i32 %2, i32 %3, i32 %4, i32 %5
  %7 = load i32, i32* %6, align 4
  %8 = sub i32 0, 1
  %9 = icmp ne i32 %7, %8
  br i1 %9, label %if_t0, label %if_n0
if_t0:
  %10 = load i32, i32* %a_2, align 4
  %11 = load i32, i32* %b_3, align 4
  %12 = load i32, i32* %c_4, align 4
  %13 = load i32, i32* %d_5, align 4
  %14 = load i32, i32* %e_6, align 4
  %15 = load i32, i32* %last_7, align 4
  %16 = getelementptr [18 x [18 x [18 x [18 x [18 x [7 x i32]]]]]], [18 x [18 x [18 x [18 x [18 x [7 x i32]]]]]]* @dp, i32 0, i32 %10, i32 %11, i32 %12, i32 %13, i32 %14, i32 %15
  %17 = load i32, i32* %16, align 4
  ret i32 %17
if_n0:
  %18 = load i32, i32* %a_2, align 4
  %19 = load i32, i32* %b_3, align 4
  %20 = add i32 %18, %19
  %21 = load i32, i32* %c_4, align 4
  %22 = add i32 %20, %21
  %23 = load i32, i32* %d_5, align 4
  %24 = add i32 %22, %23
  %25 = load i32, i32* %e_6, align 4
  %26 = add i32 %24, %25
  %27 = icmp eq i32 %26, 0
  br i1 %27, label %if_t1, label %if_n1
if_t1:
  ret i32 1
if_n1:
  %var_8 = alloca i32, align 4
  store i32 0, i32* %var_8, align 4
  %28 = load i32, i32* %a_2, align 4
  %29 = icmp ne i32 %28, 0
  br i1 %29, label %if_t2, label %if_n2
if_t2:
  %30 = load i32, i32* %var_8, align 4
  %31 = load i32, i32* %var_8, align 4
  %32 = load i32, i32* %a_2, align 4
  %33 = load i32, i32* %last_7, align 4
  %34 = call i32 @equal(i32 %33, i32 2)
  %35 = sub i32 %32, %34
  %36 = load i32, i32* %a_2, align 4
  %37 = sub i32 %36, 1
  %38 = load i32, i32* %b_3, align 4
  %39 = load i32, i32* %c_4, align 4
  %40 = load i32, i32* %d_5, align 4
  %41 = load i32, i32* %e_6, align 4
  %42 = call i32 @dfs(i32 %37, i32 %38, i32 %39, i32 %40, i32 %41, i32 1)
  %43 = mul i32 %35, %42
  %44 = add i32 %31, %43
  %45 = load i32, i32* @mod, align 4
  %46 = srem i32 %44, %45
  store i32 %46, i32* %var_8, align 4
  br label %if_n2
if_n2:
  %47 = load i32, i32* %b_3, align 4
  %48 = icmp ne i32 %47, 0
  br i1 %48, label %if_t3, label %if_n3
if_t3:
  %49 = load i32, i32* %var_8, align 4
  %50 = load i32, i32* %var_8, align 4
  %51 = load i32, i32* %b_3, align 4
  %52 = load i32, i32* %last_7, align 4
  %53 = call i32 @equal(i32 %52, i32 3)
  %54 = sub i32 %51, %53
  %55 = load i32, i32* %a_2, align 4
  %56 = add i32 %55, 1
  %57 = load i32, i32* %b_3, align 4
  %58 = sub i32 %57, 1
  %59 = load i32, i32* %c_4, align 4
  %60 = load i32, i32* %d_5, align 4
  %61 = load i32, i32* %e_6, align 4
  %62 = call i32 @dfs(i32 %56, i32 %58, i32 %59, i32 %60, i32 %61, i32 2)
  %63 = mul i32 %54, %62
  %64 = add i32 %50, %63
  %65 = load i32, i32* @mod, align 4
  %66 = srem i32 %64, %65
  store i32 %66, i32* %var_8, align 4
  br label %if_n3
if_n3:
  %67 = load i32, i32* %c_4, align 4
  %68 = icmp ne i32 %67, 0
  br i1 %68, label %if_t4, label %if_n4
if_t4:
  %69 = load i32, i32* %var_8, align 4
  %70 = load i32, i32* %var_8, align 4
  %71 = load i32, i32* %c_4, align 4
  %72 = load i32, i32* %last_7, align 4
  %73 = call i32 @equal(i32 %72, i32 4)
  %74 = sub i32 %71, %73
  %75 = load i32, i32* %a_2, align 4
  %76 = load i32, i32* %b_3, align 4
  %77 = add i32 %76, 1
  %78 = load i32, i32* %c_4, align 4
  %79 = sub i32 %78, 1
  %80 = load i32, i32* %d_5, align 4
  %81 = load i32, i32* %e_6, align 4
  %82 = call i32 @dfs(i32 %75, i32 %77, i32 %79, i32 %80, i32 %81, i32 3)
  %83 = mul i32 %74, %82
  %84 = add i32 %70, %83
  %85 = load i32, i32* @mod, align 4
  %86 = srem i32 %84, %85
  store i32 %86, i32* %var_8, align 4
  br label %if_n4
if_n4:
  %87 = load i32, i32* %d_5, align 4
  %88 = icmp ne i32 %87, 0
  br i1 %88, label %if_t5, label %if_n5
if_t5:
  %89 = load i32, i32* %var_8, align 4
  %90 = load i32, i32* %var_8, align 4
  %91 = load i32, i32* %d_5, align 4
  %92 = load i32, i32* %last_7, align 4
  %93 = call i32 @equal(i32 %92, i32 5)
  %94 = sub i32 %91, %93
  %95 = load i32, i32* %a_2, align 4
  %96 = load i32, i32* %b_3, align 4
  %97 = load i32, i32* %c_4, align 4
  %98 = add i32 %97, 1
  %99 = load i32, i32* %d_5, align 4
  %100 = sub i32 %99, 1
  %101 = load i32, i32* %e_6, align 4
  %102 = call i32 @dfs(i32 %95, i32 %96, i32 %98, i32 %100, i32 %101, i32 4)
  %103 = mul i32 %94, %102
  %104 = add i32 %90, %103
  %105 = load i32, i32* @mod, align 4
  %106 = srem i32 %104, %105
  store i32 %106, i32* %var_8, align 4
  br label %if_n5
if_n5:
  %107 = load i32, i32* %e_6, align 4
  %108 = icmp ne i32 %107, 0
  br i1 %108, label %if_t6, label %if_n6
if_t6:
  %109 = load i32, i32* %var_8, align 4
  %110 = load i32, i32* %var_8, align 4
  %111 = load i32, i32* %e_6, align 4
  %112 = load i32, i32* %a_2, align 4
  %113 = load i32, i32* %b_3, align 4
  %114 = load i32, i32* %c_4, align 4
  %115 = load i32, i32* %d_5, align 4
  %116 = add i32 %115, 1
  %117 = load i32, i32* %e_6, align 4
  %118 = sub i32 %117, 1
  %119 = call i32 @dfs(i32 %112, i32 %113, i32 %114, i32 %116, i32 %118, i32 5)
  %120 = mul i32 %111, %119
  %121 = add i32 %110, %120
  %122 = load i32, i32* @mod, align 4
  %123 = srem i32 %121, %122
  store i32 %123, i32* %var_8, align 4
  br label %if_n6
if_n6:
  %124 = load i32, i32* %a_2, align 4
  %125 = load i32, i32* %b_3, align 4
  %126 = load i32, i32* %c_4, align 4
  %127 = load i32, i32* %d_5, align 4
  %128 = load i32, i32* %e_6, align 4
  %129 = load i32, i32* %last_7, align 4
  %130 = getelementptr [18 x [18 x [18 x [18 x [18 x [7 x i32]]]]]], [18 x [18 x [18 x [18 x [18 x [7 x i32]]]]]]* @dp, i32 0, i32 %124, i32 %125, i32 %126, i32 %127, i32 %128, i32 %129
  %131 = load i32, i32* %130, align 4
  %132 = load i32, i32* %var_8, align 4
  %133 = load i32, i32* @mod, align 4
  %134 = srem i32 %132, %133
  store i32 %134, i32* %130, align 4
  %135 = load i32, i32* %a_2, align 4
  %136 = load i32, i32* %b_3, align 4
  %137 = load i32, i32* %c_4, align 4
  %138 = load i32, i32* %d_5, align 4
  %139 = load i32, i32* %e_6, align 4
  %140 = load i32, i32* %last_7, align 4
  %141 = getelementptr [18 x [18 x [18 x [18 x [18 x [7 x i32]]]]]], [18 x [18 x [18 x [18 x [18 x [7 x i32]]]]]]* @dp, i32 0, i32 %135, i32 %136, i32 %137, i32 %138, i32 %139, i32 %140
  %142 = load i32, i32* %141, align 4
  ret i32 %142
}

define i32 @main() {
entry:
  %var_9 = alloca i32, align 4
  %0 = call i32 @getint()
  store i32 %0, i32* %var_9, align 4
  %var_10 = alloca i32, align 4
  store i32 0, i32* %var_10, align 4
  br label %w_c0
w_c0:
  %1 = load i32, i32* %var_10, align 4
  %2 = load i32, i32* @maxn, align 4
  %3 = icmp slt i32 %1, %2
  br i1 %3, label %w_b0, label %w_n0
w_b0:
  %var_11 = alloca i32, align 4
  store i32 0, i32* %var_11, align 4
  br label %w_c1
w_c1:
  %4 = load i32, i32* %var_11, align 4
  %5 = load i32, i32* @maxn, align 4
  %6 = icmp slt i32 %4, %5
  br i1 %6, label %w_b1, label %w_n1
w_b1:
  %var_12 = alloca i32, align 4
  store i32 0, i32* %var_12, align 4
  br label %w_c2
w_c2:
  %7 = load i32, i32* %var_12, align 4
  %8 = load i32, i32* @maxn, align 4
  %9 = icmp slt i32 %7, %8
  br i1 %9, label %w_b2, label %w_n2
w_b2:
  %var_13 = alloca i32, align 4
  store i32 0, i32* %var_13, align 4
  br label %w_c3
w_c3:
  %10 = load i32, i32* %var_13, align 4
  %11 = load i32, i32* @maxn, align 4
  %12 = icmp slt i32 %10, %11
  br i1 %12, label %w_b3, label %w_n3
w_b3:
  %var_14 = alloca i32, align 4
  store i32 0, i32* %var_14, align 4
  br label %w_c4
w_c4:
  %13 = load i32, i32* %var_14, align 4
  %14 = load i32, i32* @maxn, align 4
  %15 = icmp slt i32 %13, %14
  br i1 %15, label %w_b4, label %w_n4
w_b4:
  %var_15 = alloca i32, align 4
  store i32 0, i32* %var_15, align 4
  br label %w_c5
w_c5:
  %16 = load i32, i32* %var_15, align 4
  %17 = icmp slt i32 %16, 7
  br i1 %17, label %w_b5, label %w_n5
w_b5:
  %18 = load i32, i32* %var_10, align 4
  %19 = load i32, i32* %var_11, align 4
  %20 = load i32, i32* %var_12, align 4
  %21 = load i32, i32* %var_13, align 4
  %22 = load i32, i32* %var_14, align 4
  %23 = load i32, i32* %var_15, align 4
  %24 = getelementptr [18 x [18 x [18 x [18 x [18 x [7 x i32]]]]]], [18 x [18 x [18 x [18 x [18 x [7 x i32]]]]]]* @dp, i32 0, i32 %18, i32 %19, i32 %20, i32 %21, i32 %22, i32 %23
  %25 = load i32, i32* %24, align 4
  %26 = sub i32 0, 1
  store i32 %26, i32* %24, align 4
  %27 = load i32, i32* %var_15, align 4
  %28 = load i32, i32* %var_15, align 4
  %29 = add i32 %28, 1
  store i32 %29, i32* %var_15, align 4
  br label %w_c5
w_n5:
  %30 = load i32, i32* %var_14, align 4
  %31 = load i32, i32* %var_14, align 4
  %32 = add i32 %31, 1
  store i32 %32, i32* %var_14, align 4
  br label %w_c4
w_n4:
  %33 = load i32, i32* %var_13, align 4
  %34 = load i32, i32* %var_13, align 4
  %35 = add i32 %34, 1
  store i32 %35, i32* %var_13, align 4
  br label %w_c3
w_n3:
  %36 = load i32, i32* %var_12, align 4
  %37 = load i32, i32* %var_12, align 4
  %38 = add i32 %37, 1
  store i32 %38, i32* %var_12, align 4
  br label %w_c2
w_n2:
  %39 = load i32, i32* %var_11, align 4
  %40 = load i32, i32* %var_11, align 4
  %41 = add i32 %40, 1
  store i32 %41, i32* %var_11, align 4
  br label %w_c1
w_n1:
  %42 = load i32, i32* %var_10, align 4
  %43 = load i32, i32* %var_10, align 4
  %44 = add i32 %43, 1
  store i32 %44, i32* %var_10, align 4
  br label %w_c0
w_n0:
  %45 = load i32, i32* %var_10, align 4
  store i32 0, i32* %var_10, align 4
  br label %w_c6
w_c6:
  %46 = load i32, i32* %var_10, align 4
  %47 = load i32, i32* %var_9, align 4
  %48 = icmp slt i32 %46, %47
  br i1 %48, label %w_b6, label %w_n6
w_b6:
  %49 = load i32, i32* %var_10, align 4
  %50 = getelementptr [200 x i32], [200 x i32]* @list, i32 0, i32 %49
  %51 = load i32, i32* %50, align 4
  %52 = call i32 @getint()
  store i32 %52, i32* %50, align 4
  %53 = load i32, i32* %var_10, align 4
  %54 = getelementptr [200 x i32], [200 x i32]* @list, i32 0, i32 %53
  %55 = load i32, i32* %54, align 4
  %56 = getelementptr [20 x i32], [20 x i32]* @cns, i32 0, i32 %55
  %57 = load i32, i32* %56, align 4
  %58 = load i32, i32* %var_10, align 4
  %59 = getelementptr [200 x i32], [200 x i32]* @list, i32 0, i32 %58
  %60 = load i32, i32* %59, align 4
  %61 = getelementptr [20 x i32], [20 x i32]* @cns, i32 0, i32 %60
  %62 = load i32, i32* %61, align 4
  %63 = add i32 %62, 1
  store i32 %63, i32* %56, align 4
  %64 = load i32, i32* %var_10, align 4
  %65 = load i32, i32* %var_10, align 4
  %66 = add i32 %65, 1
  store i32 %66, i32* %var_10, align 4
  br label %w_c6
w_n6:
  %var_16 = alloca i32, align 4
  %67 = getelementptr [20 x i32], [20 x i32]* @cns, i32 0, i32 1
  %68 = load i32, i32* %67, align 4
  %69 = getelementptr [20 x i32], [20 x i32]* @cns, i32 0, i32 2
  %70 = load i32, i32* %69, align 4
  %71 = getelementptr [20 x i32], [20 x i32]* @cns, i32 0, i32 3
  %72 = load i32, i32* %71, align 4
  %73 = getelementptr [20 x i32], [20 x i32]* @cns, i32 0, i32 4
  %74 = load i32, i32* %73, align 4
  %75 = getelementptr [20 x i32], [20 x i32]* @cns, i32 0, i32 5
  %76 = load i32, i32* %75, align 4
  %77 = call i32 @dfs(i32 %68, i32 %70, i32 %72, i32 %74, i32 %76, i32 0)
  store i32 %77, i32* %var_16, align 4
  %78 = load i32, i32* %var_16, align 4
  call void @putint(i32 %78)
  %79 = load i32, i32* %var_16, align 4
  ret i32 %79
}

declare i32 @getint()

declare void @putint(i32)

