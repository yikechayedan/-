; ModuleID = 'module'
source_filename = "module"

@array = global [110 x i32] zeroinitializer, align 4
@n = global i32 zeroinitializer, align 4

define void @init(i32 %arg0) {
entry:
  %n_0 = alloca i32, align 4
  store i32 %arg0, i32* %n_0, align 4
  %var_1 = alloca i32, align 4
  store i32 1, i32* %var_1, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %var_1, align 4
  %1 = load i32, i32* %n_0, align 4
  %2 = load i32, i32* %n_0, align 4
  %3 = mul i32 %1, %2
  %4 = add i32 %3, 1
  %5 = icmp sle i32 %0, %4
  br i1 %5, label %w_b0, label %w_n0
w_b0:
  %6 = load i32, i32* %var_1, align 4
  %7 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %6
  %8 = load i32, i32* %7, align 4
  %9 = sub i32 0, 1
  store i32 %9, i32* %7, align 4
  %10 = load i32, i32* %var_1, align 4
  %11 = load i32, i32* %var_1, align 4
  %12 = add i32 %11, 1
  store i32 %12, i32* %var_1, align 4
  br label %w_c0
w_n0:
  ret void
}

define i32 @findfa(i32 %arg0) {
entry:
  %a_2 = alloca i32, align 4
  store i32 %arg0, i32* %a_2, align 4
  %0 = load i32, i32* %a_2, align 4
  %1 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %0
  %2 = load i32, i32* %1, align 4
  %3 = load i32, i32* %a_2, align 4
  %4 = icmp eq i32 %2, %3
  br i1 %4, label %if_t0, label %if_f0
if_t0:
  %5 = load i32, i32* %a_2, align 4
  ret i32 %5
if_f0:
  %6 = load i32, i32* %a_2, align 4
  %7 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %6
  %8 = load i32, i32* %7, align 4
  %9 = load i32, i32* %a_2, align 4
  %10 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %9
  %11 = load i32, i32* %10, align 4
  %12 = call i32 @findfa(i32 %11)
  store i32 %12, i32* %7, align 4
  %13 = load i32, i32* %a_2, align 4
  %14 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %13
  %15 = load i32, i32* %14, align 4
  ret i32 %15
if_n0:
  ret i32 0
}

define void @mmerge(i32 %arg0, i32 %arg1) {
entry:
  %a_3 = alloca i32, align 4
  store i32 %arg0, i32* %a_3, align 4
  %b_4 = alloca i32, align 4
  store i32 %arg1, i32* %b_4, align 4
  %var_5 = alloca i32, align 4
  %0 = load i32, i32* %a_3, align 4
  %1 = call i32 @findfa(i32 %0)
  store i32 %1, i32* %var_5, align 4
  %var_6 = alloca i32, align 4
  %2 = load i32, i32* %b_4, align 4
  %3 = call i32 @findfa(i32 %2)
  store i32 %3, i32* %var_6, align 4
  %4 = load i32, i32* %var_5, align 4
  %5 = load i32, i32* %var_6, align 4
  %6 = icmp ne i32 %4, %5
  br i1 %6, label %if_t0, label %if_n0
if_t0:
  %7 = load i32, i32* %var_5, align 4
  %8 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %7
  %9 = load i32, i32* %8, align 4
  %10 = load i32, i32* %var_6, align 4
  store i32 %10, i32* %8, align 4
  br label %if_n0
if_n0:
  ret void
}

define i32 @main() {
entry:
  %var_7 = alloca i32, align 4
  %var_8 = alloca i32, align 4
  %var_9 = alloca i32, align 4
  %var_10 = alloca i32, align 4
  %0 = load i32, i32* %var_7, align 4
  store i32 1, i32* %var_7, align 4
  br label %w_c0
w_c0:
  %1 = load i32, i32* %var_7, align 4
  %2 = icmp ne i32 %1, 0
  br i1 %2, label %w_b0, label %w_n0
w_b0:
  %3 = load i32, i32* %var_7, align 4
  %4 = load i32, i32* %var_7, align 4
  %5 = sub i32 %4, 1
  store i32 %5, i32* %var_7, align 4
  %6 = load i32, i32* @n, align 4
  store i32 4, i32* @n, align 4
  %7 = load i32, i32* %var_8, align 4
  store i32 10, i32* %var_8, align 4
  %var_11 = alloca i32, align 4
  store i32 0, i32* %var_11, align 4
  %var_12 = alloca i32, align 4
  store i32 0, i32* %var_12, align 4
  %8 = load i32, i32* @n, align 4
  call void @init(i32 %8)
  %var_13 = alloca i32, align 4
  %9 = load i32, i32* @n, align 4
  %10 = load i32, i32* @n, align 4
  %11 = mul i32 %9, %10
  %12 = add i32 %11, 1
  store i32 %12, i32* %var_13, align 4
  br label %w_c1
w_c1:
  %13 = load i32, i32* %var_11, align 4
  %14 = load i32, i32* %var_8, align 4
  %15 = icmp slt i32 %13, %14
  br i1 %15, label %w_b1, label %w_n1
w_b1:
  %16 = load i32, i32* %var_9, align 4
  %17 = call i32 @getint()
  store i32 %17, i32* %var_9, align 4
  %18 = load i32, i32* %var_10, align 4
  %19 = call i32 @getint()
  store i32 %19, i32* %var_10, align 4
  %20 = load i32, i32* %var_12, align 4
  %21 = icmp eq i32 %20, 0
  %22 = zext i1 %21 to i32
  %23 = icmp ne i32 %22, 0
  br i1 %23, label %if_t2, label %if_n2
if_t2:
  %var_14 = alloca i32, align 4
  %24 = load i32, i32* @n, align 4
  %25 = load i32, i32* %var_9, align 4
  %26 = sub i32 %25, 1
  %27 = mul i32 %24, %26
  %28 = load i32, i32* %var_10, align 4
  %29 = add i32 %27, %28
  store i32 %29, i32* %var_14, align 4
  %30 = load i32, i32* %var_14, align 4
  %31 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %30
  %32 = load i32, i32* %31, align 4
  %33 = load i32, i32* %var_14, align 4
  store i32 %33, i32* %31, align 4
  %34 = load i32, i32* %var_9, align 4
  %35 = icmp eq i32 %34, 1
  br i1 %35, label %if_t3, label %if_n3
if_t3:
  %36 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 0
  %37 = load i32, i32* %36, align 4
  store i32 0, i32* %36, align 4
  %38 = load i32, i32* %var_14, align 4
  call void @mmerge(i32 %38, i32 0)
  br label %if_n3
if_n3:
  %39 = load i32, i32* %var_9, align 4
  %40 = load i32, i32* @n, align 4
  %41 = icmp eq i32 %39, %40
  br i1 %41, label %if_t4, label %if_n4
if_t4:
  %42 = load i32, i32* %var_13, align 4
  %43 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %42
  %44 = load i32, i32* %43, align 4
  %45 = load i32, i32* %var_13, align 4
  store i32 %45, i32* %43, align 4
  %46 = load i32, i32* %var_14, align 4
  %47 = load i32, i32* %var_13, align 4
  call void @mmerge(i32 %46, i32 %47)
  br label %if_n4
if_n4:
  %48 = load i32, i32* %var_10, align 4
  %49 = load i32, i32* @n, align 4
  %50 = icmp slt i32 %48, %49
  br i1 %50, label %and_next_6, label %if_n5
and_next_6:
  %51 = load i32, i32* %var_14, align 4
  %52 = add i32 %51, 1
  %53 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %52
  %54 = load i32, i32* %53, align 4
  %55 = sub i32 0, 1
  %56 = icmp ne i32 %54, %55
  br i1 %56, label %if_t5, label %if_n5
if_t5:
  %57 = load i32, i32* %var_14, align 4
  %58 = load i32, i32* %var_14, align 4
  %59 = add i32 %58, 1
  call void @mmerge(i32 %57, i32 %59)
  br label %if_n5
if_n5:
  %60 = load i32, i32* %var_10, align 4
  %61 = icmp sgt i32 %60, 1
  br i1 %61, label %and_next_8, label %if_n7
and_next_8:
  %62 = load i32, i32* %var_14, align 4
  %63 = sub i32 %62, 1
  %64 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %63
  %65 = load i32, i32* %64, align 4
  %66 = sub i32 0, 1
  %67 = icmp ne i32 %65, %66
  br i1 %67, label %if_t7, label %if_n7
if_t7:
  %68 = load i32, i32* %var_14, align 4
  %69 = load i32, i32* %var_14, align 4
  %70 = sub i32 %69, 1
  call void @mmerge(i32 %68, i32 %70)
  br label %if_n7
if_n7:
  %71 = load i32, i32* %var_9, align 4
  %72 = load i32, i32* @n, align 4
  %73 = icmp slt i32 %71, %72
  br i1 %73, label %and_next_10, label %if_n9
and_next_10:
  %74 = load i32, i32* %var_14, align 4
  %75 = load i32, i32* @n, align 4
  %76 = add i32 %74, %75
  %77 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %76
  %78 = load i32, i32* %77, align 4
  %79 = sub i32 0, 1
  %80 = icmp ne i32 %78, %79
  br i1 %80, label %if_t9, label %if_n9
if_t9:
  %81 = load i32, i32* %var_14, align 4
  %82 = load i32, i32* %var_14, align 4
  %83 = load i32, i32* @n, align 4
  %84 = add i32 %82, %83
  call void @mmerge(i32 %81, i32 %84)
  br label %if_n9
if_n9:
  %85 = load i32, i32* %var_9, align 4
  %86 = icmp sgt i32 %85, 1
  br i1 %86, label %and_next_12, label %if_n11
and_next_12:
  %87 = load i32, i32* %var_14, align 4
  %88 = load i32, i32* @n, align 4
  %89 = sub i32 %87, %88
  %90 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %89
  %91 = load i32, i32* %90, align 4
  %92 = sub i32 0, 1
  %93 = icmp ne i32 %91, %92
  br i1 %93, label %if_t11, label %if_n11
if_t11:
  %94 = load i32, i32* %var_14, align 4
  %95 = load i32, i32* %var_14, align 4
  %96 = load i32, i32* @n, align 4
  %97 = sub i32 %95, %96
  call void @mmerge(i32 %94, i32 %97)
  br label %if_n11
if_n11:
  %98 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 0
  %99 = load i32, i32* %98, align 4
  %100 = sub i32 0, 1
  %101 = icmp ne i32 %99, %100
  br i1 %101, label %and_next_15, label %if_n13
and_next_15:
  %102 = load i32, i32* %var_13, align 4
  %103 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %102
  %104 = load i32, i32* %103, align 4
  %105 = sub i32 0, 1
  %106 = icmp ne i32 %104, %105
  br i1 %106, label %and_next_14, label %if_n13
and_next_14:
  %107 = call i32 @findfa(i32 0)
  %108 = load i32, i32* %var_13, align 4
  %109 = call i32 @findfa(i32 %108)
  %110 = icmp eq i32 %107, %109
  br i1 %110, label %if_t13, label %if_n13
if_t13:
  %111 = load i32, i32* %var_12, align 4
  store i32 1, i32* %var_12, align 4
  %var_15 = alloca i32, align 4
  %112 = load i32, i32* %var_11, align 4
  %113 = add i32 %112, 1
  store i32 %113, i32* %var_15, align 4
  %114 = load i32, i32* %var_15, align 4
  call void @putint(i32 %114)
  call void @putch(i32 10)
  br label %if_n13
if_n13:
  br label %if_n2
if_n2:
  %115 = load i32, i32* %var_11, align 4
  %116 = load i32, i32* %var_11, align 4
  %117 = add i32 %116, 1
  store i32 %117, i32* %var_11, align 4
  br label %w_c1
w_n1:
  %118 = load i32, i32* %var_12, align 4
  %119 = icmp eq i32 %118, 0
  %120 = zext i1 %119 to i32
  %121 = icmp ne i32 %120, 0
  br i1 %121, label %if_t16, label %if_n16
if_t16:
  %122 = sub i32 0, 1
  call void @putint(i32 %122)
  call void @putch(i32 10)
  br label %if_n16
if_n16:
  br label %w_c0
w_n0:
  ret i32 0
}

declare i32 @getint()

declare void @putint(i32)

declare void @putch(i32)

