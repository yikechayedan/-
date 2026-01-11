; ModuleID = 'moudle'
source_filename = "moudle"

@maxn = global i32 18, align 4
@mod = global i32 1000000007, align 4
@dp = global [0 x [0 x [0 x [0 x [0 x [7 x i32]]]]]] zeroinitializer, align 4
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
  %6 = getelementptr [0 x [0 x [0 x [0 x [0 x [7 x i32]]]]]], [0 x [0 x [0 x [0 x [0 x [7 x i32]]]]]]* @dp, i32 0, i32 %0, i32 %1, i32 %2, i32 %3, i32 %4, i32 %5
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
  %16 = getelementptr [0 x [0 x [0 x [0 x [0 x [7 x i32]]]]]], [0 x [0 x [0 x [0 x [0 x [7 x i32]]]]]]* @dp, i32 0, i32 %10, i32 %11, i32 %12, i32 %13, i32 %14, i32 %15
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
  %ans_8 = alloca i32, align 4
  store i32 0, i32* %ans_8, align 4
  %28 = load i32, i32* %a_2, align 4
  %29 = icmp ne i32 %28, 0
  br i1 %29, label %if_t2, label %if_n2
if_t2:
  %30 = load i32, i32* %ans_8, align 4
  %31 = load i32, i32* %a_2, align 4
  %32 = load i32, i32* %last_7, align 4
  %33 = call i32 @equal(i32 %32, i32 2)
  %34 = sub i32 %31, %33
  %35 = load i32, i32* %a_2, align 4
  %36 = sub i32 %35, 1
  %37 = load i32, i32* %b_3, align 4
  %38 = load i32, i32* %c_4, align 4
  %39 = load i32, i32* %d_5, align 4
  %40 = load i32, i32* %e_6, align 4
  %41 = call i32 @dfs(i32 %36, i32 %37, i32 %38, i32 %39, i32 %40, i32 1)
  %42 = mul i32 %34, %41
  %43 = add i32 %30, %42
  %44 = load i32, i32* @mod, align 4
  %45 = srem i32 %43, %44
  store i32 %45, i32* %ans_8, align 4
  br label %if_n2
if_n2:
  %46 = load i32, i32* %b_3, align 4
  %47 = icmp ne i32 %46, 0
  br i1 %47, label %if_t3, label %if_n3
if_t3:
  %48 = load i32, i32* %ans_8, align 4
  %49 = load i32, i32* %b_3, align 4
  %50 = load i32, i32* %last_7, align 4
  %51 = call i32 @equal(i32 %50, i32 3)
  %52 = sub i32 %49, %51
  %53 = load i32, i32* %a_2, align 4
  %54 = add i32 %53, 1
  %55 = load i32, i32* %b_3, align 4
  %56 = sub i32 %55, 1
  %57 = load i32, i32* %c_4, align 4
  %58 = load i32, i32* %d_5, align 4
  %59 = load i32, i32* %e_6, align 4
  %60 = call i32 @dfs(i32 %54, i32 %56, i32 %57, i32 %58, i32 %59, i32 2)
  %61 = mul i32 %52, %60
  %62 = add i32 %48, %61
  %63 = load i32, i32* @mod, align 4
  %64 = srem i32 %62, %63
  store i32 %64, i32* %ans_8, align 4
  br label %if_n3
if_n3:
  %65 = load i32, i32* %c_4, align 4
  %66 = icmp ne i32 %65, 0
  br i1 %66, label %if_t4, label %if_n4
if_t4:
  %67 = load i32, i32* %ans_8, align 4
  %68 = load i32, i32* %c_4, align 4
  %69 = load i32, i32* %last_7, align 4
  %70 = call i32 @equal(i32 %69, i32 4)
  %71 = sub i32 %68, %70
  %72 = load i32, i32* %a_2, align 4
  %73 = load i32, i32* %b_3, align 4
  %74 = add i32 %73, 1
  %75 = load i32, i32* %c_4, align 4
  %76 = sub i32 %75, 1
  %77 = load i32, i32* %d_5, align 4
  %78 = load i32, i32* %e_6, align 4
  %79 = call i32 @dfs(i32 %72, i32 %74, i32 %76, i32 %77, i32 %78, i32 3)
  %80 = mul i32 %71, %79
  %81 = add i32 %67, %80
  %82 = load i32, i32* @mod, align 4
  %83 = srem i32 %81, %82
  store i32 %83, i32* %ans_8, align 4
  br label %if_n4
if_n4:
  %84 = load i32, i32* %d_5, align 4
  %85 = icmp ne i32 %84, 0
  br i1 %85, label %if_t5, label %if_n5
if_t5:
  %86 = load i32, i32* %ans_8, align 4
  %87 = load i32, i32* %d_5, align 4
  %88 = load i32, i32* %last_7, align 4
  %89 = call i32 @equal(i32 %88, i32 5)
  %90 = sub i32 %87, %89
  %91 = load i32, i32* %a_2, align 4
  %92 = load i32, i32* %b_3, align 4
  %93 = load i32, i32* %c_4, align 4
  %94 = add i32 %93, 1
  %95 = load i32, i32* %d_5, align 4
  %96 = sub i32 %95, 1
  %97 = load i32, i32* %e_6, align 4
  %98 = call i32 @dfs(i32 %91, i32 %92, i32 %94, i32 %96, i32 %97, i32 4)
  %99 = mul i32 %90, %98
  %100 = add i32 %86, %99
  %101 = load i32, i32* @mod, align 4
  %102 = srem i32 %100, %101
  store i32 %102, i32* %ans_8, align 4
  br label %if_n5
if_n5:
  %103 = load i32, i32* %e_6, align 4
  %104 = icmp ne i32 %103, 0
  br i1 %104, label %if_t6, label %if_n6
if_t6:
  %105 = load i32, i32* %ans_8, align 4
  %106 = load i32, i32* %e_6, align 4
  %107 = load i32, i32* %a_2, align 4
  %108 = load i32, i32* %b_3, align 4
  %109 = load i32, i32* %c_4, align 4
  %110 = load i32, i32* %d_5, align 4
  %111 = add i32 %110, 1
  %112 = load i32, i32* %e_6, align 4
  %113 = sub i32 %112, 1
  %114 = call i32 @dfs(i32 %107, i32 %108, i32 %109, i32 %111, i32 %113, i32 5)
  %115 = mul i32 %106, %114
  %116 = add i32 %105, %115
  %117 = load i32, i32* @mod, align 4
  %118 = srem i32 %116, %117
  store i32 %118, i32* %ans_8, align 4
  br label %if_n6
if_n6:
  %119 = load i32, i32* %a_2, align 4
  %120 = load i32, i32* %b_3, align 4
  %121 = load i32, i32* %c_4, align 4
  %122 = load i32, i32* %d_5, align 4
  %123 = load i32, i32* %e_6, align 4
  %124 = load i32, i32* %last_7, align 4
  %125 = getelementptr [0 x [0 x [0 x [0 x [0 x [7 x i32]]]]]], [0 x [0 x [0 x [0 x [0 x [7 x i32]]]]]]* @dp, i32 0, i32 %119, i32 %120, i32 %121, i32 %122, i32 %123, i32 %124
  %126 = load i32, i32* %ans_8, align 4
  %127 = load i32, i32* @mod, align 4
  %128 = srem i32 %126, %127
  store i32 %128, i32* %125, align 4
  %129 = load i32, i32* %a_2, align 4
  %130 = load i32, i32* %b_3, align 4
  %131 = load i32, i32* %c_4, align 4
  %132 = load i32, i32* %d_5, align 4
  %133 = load i32, i32* %e_6, align 4
  %134 = load i32, i32* %last_7, align 4
  %135 = getelementptr [0 x [0 x [0 x [0 x [0 x [7 x i32]]]]]], [0 x [0 x [0 x [0 x [0 x [7 x i32]]]]]]* @dp, i32 0, i32 %129, i32 %130, i32 %131, i32 %132, i32 %133, i32 %134
  %136 = load i32, i32* %135, align 4
  ret i32 %136
}

define i32 @main() {
entry:
  %n_9 = alloca i32, align 4
  %0 = call i32 @getint()
  store i32 %0, i32* %n_9, align 4
  %i_10 = alloca i32, align 4
  store i32 0, i32* %i_10, align 4
  br label %w_c0
w_c0:
  %1 = load i32, i32* %i_10, align 4
  %2 = load i32, i32* @maxn, align 4
  %3 = icmp slt i32 %1, %2
  br i1 %3, label %w_b0, label %w_n0
w_b0:
  %j_11 = alloca i32, align 4
  store i32 0, i32* %j_11, align 4
  br label %w_c1
w_c1:
  %4 = load i32, i32* %j_11, align 4
  %5 = load i32, i32* @maxn, align 4
  %6 = icmp slt i32 %4, %5
  br i1 %6, label %w_b1, label %w_n1
w_b1:
  %k_12 = alloca i32, align 4
  store i32 0, i32* %k_12, align 4
  br label %w_c2
w_c2:
  %7 = load i32, i32* %k_12, align 4
  %8 = load i32, i32* @maxn, align 4
  %9 = icmp slt i32 %7, %8
  br i1 %9, label %w_b2, label %w_n2
w_b2:
  %l_13 = alloca i32, align 4
  store i32 0, i32* %l_13, align 4
  br label %w_c3
w_c3:
  %10 = load i32, i32* %l_13, align 4
  %11 = load i32, i32* @maxn, align 4
  %12 = icmp slt i32 %10, %11
  br i1 %12, label %w_b3, label %w_n3
w_b3:
  %m_14 = alloca i32, align 4
  store i32 0, i32* %m_14, align 4
  br label %w_c4
w_c4:
  %13 = load i32, i32* %m_14, align 4
  %14 = load i32, i32* @maxn, align 4
  %15 = icmp slt i32 %13, %14
  br i1 %15, label %w_b4, label %w_n4
w_b4:
  %h_15 = alloca i32, align 4
  store i32 0, i32* %h_15, align 4
  br label %w_c5
w_c5:
  %16 = load i32, i32* %h_15, align 4
  %17 = icmp slt i32 %16, 7
  br i1 %17, label %w_b5, label %w_n5
w_b5:
  %18 = load i32, i32* %i_10, align 4
  %19 = load i32, i32* %j_11, align 4
  %20 = load i32, i32* %k_12, align 4
  %21 = load i32, i32* %l_13, align 4
  %22 = load i32, i32* %m_14, align 4
  %23 = load i32, i32* %h_15, align 4
  %24 = getelementptr [0 x [0 x [0 x [0 x [0 x [7 x i32]]]]]], [0 x [0 x [0 x [0 x [0 x [7 x i32]]]]]]* @dp, i32 0, i32 %18, i32 %19, i32 %20, i32 %21, i32 %22, i32 %23
  %25 = sub i32 0, 1
  store i32 %25, i32* %24, align 4
  %26 = load i32, i32* %h_15, align 4
  %27 = add i32 %26, 1
  store i32 %27, i32* %h_15, align 4
  br label %w_c5
w_n5:
  %28 = load i32, i32* %m_14, align 4
  %29 = add i32 %28, 1
  store i32 %29, i32* %m_14, align 4
  br label %w_c4
w_n4:
  %30 = load i32, i32* %l_13, align 4
  %31 = add i32 %30, 1
  store i32 %31, i32* %l_13, align 4
  br label %w_c3
w_n3:
  %32 = load i32, i32* %k_12, align 4
  %33 = add i32 %32, 1
  store i32 %33, i32* %k_12, align 4
  br label %w_c2
w_n2:
  %34 = load i32, i32* %j_11, align 4
  %35 = add i32 %34, 1
  store i32 %35, i32* %j_11, align 4
  br label %w_c1
w_n1:
  %36 = load i32, i32* %i_10, align 4
  %37 = add i32 %36, 1
  store i32 %37, i32* %i_10, align 4
  br label %w_c0
w_n0:
  store i32 0, i32* %i_10, align 4
  br label %w_c6
w_c6:
  %38 = load i32, i32* %i_10, align 4
  %39 = load i32, i32* %n_9, align 4
  %40 = icmp slt i32 %38, %39
  br i1 %40, label %w_b6, label %w_n6
w_b6:
  %41 = load i32, i32* %i_10, align 4
  %42 = getelementptr [200 x i32], [200 x i32]* @list, i32 0, i32 %41
  %43 = call i32 @getint()
  store i32 %43, i32* %42, align 4
  %44 = load i32, i32* %i_10, align 4
  %45 = getelementptr [200 x i32], [200 x i32]* @list, i32 0, i32 %44
  %46 = load i32, i32* %45, align 4
  %47 = getelementptr [20 x i32], [20 x i32]* @cns, i32 0, i32 %46
  %48 = load i32, i32* %i_10, align 4
  %49 = getelementptr [200 x i32], [200 x i32]* @list, i32 0, i32 %48
  %50 = load i32, i32* %49, align 4
  %51 = getelementptr [20 x i32], [20 x i32]* @cns, i32 0, i32 %50
  %52 = load i32, i32* %51, align 4
  %53 = add i32 %52, 1
  store i32 %53, i32* %47, align 4
  %54 = load i32, i32* %i_10, align 4
  %55 = add i32 %54, 1
  store i32 %55, i32* %i_10, align 4
  br label %w_c6
w_n6:
  %ans_16 = alloca i32, align 4
  %56 = getelementptr [20 x i32], [20 x i32]* @cns, i32 0, i32 1
  %57 = load i32, i32* %56, align 4
  %58 = getelementptr [20 x i32], [20 x i32]* @cns, i32 0, i32 2
  %59 = load i32, i32* %58, align 4
  %60 = getelementptr [20 x i32], [20 x i32]* @cns, i32 0, i32 3
  %61 = load i32, i32* %60, align 4
  %62 = getelementptr [20 x i32], [20 x i32]* @cns, i32 0, i32 4
  %63 = load i32, i32* %62, align 4
  %64 = getelementptr [20 x i32], [20 x i32]* @cns, i32 0, i32 5
  %65 = load i32, i32* %64, align 4
  %66 = call i32 @dfs(i32 %57, i32 %59, i32 %61, i32 %63, i32 %65, i32 0)
  store i32 %66, i32* %ans_16, align 4
  %67 = load i32, i32* %ans_16, align 4
  call void @putint(i32 %67)
  %68 = load i32, i32* %ans_16, align 4
  ret i32 %68
}

declare i32 @getint()

declare void @putint(i32)

