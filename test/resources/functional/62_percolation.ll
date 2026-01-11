; ModuleID = 'moudle'
source_filename = "moudle"

@array = global [110 x i32] zeroinitializer, align 4
@n = global i32 zeroinitializer, align 4

define void @init(i32 %arg0) {
entry:
  %n_0 = alloca i32, align 4
  store i32 %arg0, i32* %n_0, align 4
  %i_1 = alloca i32, align 4
  store i32 1, i32* %i_1, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %i_1, align 4
  %1 = load i32, i32* %n_0, align 4
  %2 = load i32, i32* %n_0, align 4
  %3 = mul i32 %1, %2
  %4 = add i32 %3, 1
  %5 = icmp sle i32 %0, %4
  br i1 %5, label %w_b0, label %w_n0
w_b0:
  %6 = load i32, i32* %i_1, align 4
  %7 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %6
  %8 = sub i32 0, 1
  store i32 %8, i32* %7, align 4
  %9 = load i32, i32* %i_1, align 4
  %10 = add i32 %9, 1
  store i32 %10, i32* %i_1, align 4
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
  %8 = load i32, i32* %a_2, align 4
  %9 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %8
  %10 = load i32, i32* %9, align 4
  %11 = call i32 @findfa(i32 %10)
  store i32 %11, i32* %7, align 4
  %12 = load i32, i32* %a_2, align 4
  %13 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %12
  %14 = load i32, i32* %13, align 4
  ret i32 %14
if_n0:
  ret i32 0
}

define void @mmerge(i32 %arg0, i32 %arg1) {
entry:
  %a_3 = alloca i32, align 4
  store i32 %arg0, i32* %a_3, align 4
  %b_4 = alloca i32, align 4
  store i32 %arg1, i32* %b_4, align 4
  %m_5 = alloca i32, align 4
  %0 = load i32, i32* %a_3, align 4
  %1 = call i32 @findfa(i32 %0)
  store i32 %1, i32* %m_5, align 4
  %n_6 = alloca i32, align 4
  %2 = load i32, i32* %b_4, align 4
  %3 = call i32 @findfa(i32 %2)
  store i32 %3, i32* %n_6, align 4
  %4 = load i32, i32* %m_5, align 4
  %5 = load i32, i32* %n_6, align 4
  %6 = icmp ne i32 %4, %5
  br i1 %6, label %if_t0, label %if_n0
if_t0:
  %7 = load i32, i32* %m_5, align 4
  %8 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %7
  %9 = load i32, i32* %n_6, align 4
  store i32 %9, i32* %8, align 4
  br label %if_n0
if_n0:
  ret void
}

define i32 @main() {
entry:
  %t_7 = alloca i32, align 4
  %m_8 = alloca i32, align 4
  %a_9 = alloca i32, align 4
  %b_10 = alloca i32, align 4
  store i32 1, i32* %t_7, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %t_7, align 4
  %1 = icmp ne i32 %0, 0
  br i1 %1, label %w_b0, label %w_n0
w_b0:
  %2 = load i32, i32* %t_7, align 4
  %3 = sub i32 %2, 1
  store i32 %3, i32* %t_7, align 4
  store i32 4, i32* @n, align 4
  store i32 10, i32* %m_8, align 4
  %i_11 = alloca i32, align 4
  store i32 0, i32* %i_11, align 4
  %flag_12 = alloca i32, align 4
  store i32 0, i32* %flag_12, align 4
  %4 = load i32, i32* @n, align 4
  call void @init(i32 %4)
  %k_13 = alloca i32, align 4
  %5 = load i32, i32* @n, align 4
  %6 = load i32, i32* @n, align 4
  %7 = mul i32 %5, %6
  %8 = add i32 %7, 1
  store i32 %8, i32* %k_13, align 4
  br label %w_c1
w_c1:
  %9 = load i32, i32* %i_11, align 4
  %10 = load i32, i32* %m_8, align 4
  %11 = icmp slt i32 %9, %10
  br i1 %11, label %w_b1, label %w_n1
w_b1:
  %12 = call i32 @getint()
  store i32 %12, i32* %a_9, align 4
  %13 = call i32 @getint()
  store i32 %13, i32* %b_10, align 4
  %14 = load i32, i32* %flag_12, align 4
  %15 = icmp eq i32 %14, 0
  %16 = zext i1 %15 to i32
  %17 = icmp ne i32 %16, 0
  br i1 %17, label %if_t2, label %if_n2
if_t2:
  %loc_14 = alloca i32, align 4
  %18 = load i32, i32* @n, align 4
  %19 = load i32, i32* %a_9, align 4
  %20 = sub i32 %19, 1
  %21 = mul i32 %18, %20
  %22 = load i32, i32* %b_10, align 4
  %23 = add i32 %21, %22
  store i32 %23, i32* %loc_14, align 4
  %24 = load i32, i32* %loc_14, align 4
  %25 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %24
  %26 = load i32, i32* %loc_14, align 4
  store i32 %26, i32* %25, align 4
  %27 = load i32, i32* %a_9, align 4
  %28 = icmp eq i32 %27, 1
  br i1 %28, label %if_t3, label %if_n3
if_t3:
  %29 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 0
  store i32 0, i32* %29, align 4
  %30 = load i32, i32* %loc_14, align 4
  call void @mmerge(i32 %30, i32 0)
  br label %if_n3
if_n3:
  %31 = load i32, i32* %a_9, align 4
  %32 = load i32, i32* @n, align 4
  %33 = icmp eq i32 %31, %32
  br i1 %33, label %if_t4, label %if_n4
if_t4:
  %34 = load i32, i32* %k_13, align 4
  %35 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %34
  %36 = load i32, i32* %k_13, align 4
  store i32 %36, i32* %35, align 4
  %37 = load i32, i32* %loc_14, align 4
  %38 = load i32, i32* %k_13, align 4
  call void @mmerge(i32 %37, i32 %38)
  br label %if_n4
if_n4:
  %39 = load i32, i32* %b_10, align 4
  %40 = load i32, i32* @n, align 4
  %41 = icmp slt i32 %39, %40
  br i1 %41, label %and_next_6, label %if_n5
and_next_6:
  %42 = load i32, i32* %loc_14, align 4
  %43 = add i32 %42, 1
  %44 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %43
  %45 = load i32, i32* %44, align 4
  %46 = sub i32 0, 1
  %47 = icmp ne i32 %45, %46
  br i1 %47, label %if_t5, label %if_n5
if_t5:
  %48 = load i32, i32* %loc_14, align 4
  %49 = load i32, i32* %loc_14, align 4
  %50 = add i32 %49, 1
  call void @mmerge(i32 %48, i32 %50)
  br label %if_n5
if_n5:
  %51 = load i32, i32* %b_10, align 4
  %52 = icmp sgt i32 %51, 1
  br i1 %52, label %and_next_8, label %if_n7
and_next_8:
  %53 = load i32, i32* %loc_14, align 4
  %54 = sub i32 %53, 1
  %55 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %54
  %56 = load i32, i32* %55, align 4
  %57 = sub i32 0, 1
  %58 = icmp ne i32 %56, %57
  br i1 %58, label %if_t7, label %if_n7
if_t7:
  %59 = load i32, i32* %loc_14, align 4
  %60 = load i32, i32* %loc_14, align 4
  %61 = sub i32 %60, 1
  call void @mmerge(i32 %59, i32 %61)
  br label %if_n7
if_n7:
  %62 = load i32, i32* %a_9, align 4
  %63 = load i32, i32* @n, align 4
  %64 = icmp slt i32 %62, %63
  br i1 %64, label %and_next_10, label %if_n9
and_next_10:
  %65 = load i32, i32* %loc_14, align 4
  %66 = load i32, i32* @n, align 4
  %67 = add i32 %65, %66
  %68 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %67
  %69 = load i32, i32* %68, align 4
  %70 = sub i32 0, 1
  %71 = icmp ne i32 %69, %70
  br i1 %71, label %if_t9, label %if_n9
if_t9:
  %72 = load i32, i32* %loc_14, align 4
  %73 = load i32, i32* %loc_14, align 4
  %74 = load i32, i32* @n, align 4
  %75 = add i32 %73, %74
  call void @mmerge(i32 %72, i32 %75)
  br label %if_n9
if_n9:
  %76 = load i32, i32* %a_9, align 4
  %77 = icmp sgt i32 %76, 1
  br i1 %77, label %and_next_12, label %if_n11
and_next_12:
  %78 = load i32, i32* %loc_14, align 4
  %79 = load i32, i32* @n, align 4
  %80 = sub i32 %78, %79
  %81 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %80
  %82 = load i32, i32* %81, align 4
  %83 = sub i32 0, 1
  %84 = icmp ne i32 %82, %83
  br i1 %84, label %if_t11, label %if_n11
if_t11:
  %85 = load i32, i32* %loc_14, align 4
  %86 = load i32, i32* %loc_14, align 4
  %87 = load i32, i32* @n, align 4
  %88 = sub i32 %86, %87
  call void @mmerge(i32 %85, i32 %88)
  br label %if_n11
if_n11:
  %89 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 0
  %90 = load i32, i32* %89, align 4
  %91 = sub i32 0, 1
  %92 = icmp ne i32 %90, %91
  br i1 %92, label %and_next_15, label %if_n13
and_next_15:
  %93 = load i32, i32* %k_13, align 4
  %94 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %93
  %95 = load i32, i32* %94, align 4
  %96 = sub i32 0, 1
  %97 = icmp ne i32 %95, %96
  br i1 %97, label %and_next_14, label %if_n13
and_next_14:
  %98 = call i32 @findfa(i32 0)
  %99 = load i32, i32* %k_13, align 4
  %100 = call i32 @findfa(i32 %99)
  %101 = icmp eq i32 %98, %100
  br i1 %101, label %if_t13, label %if_n13
if_t13:
  store i32 1, i32* %flag_12, align 4
  %tmp_15 = alloca i32, align 4
  %102 = load i32, i32* %i_11, align 4
  %103 = add i32 %102, 1
  store i32 %103, i32* %tmp_15, align 4
  %104 = load i32, i32* %tmp_15, align 4
  call void @putint(i32 %104)
  call void @putch(i32 10)
  br label %if_n13
if_n13:
  br label %if_n2
if_n2:
  %105 = load i32, i32* %i_11, align 4
  %106 = add i32 %105, 1
  store i32 %106, i32* %i_11, align 4
  br label %w_c1
w_n1:
  %107 = load i32, i32* %flag_12, align 4
  %108 = icmp eq i32 %107, 0
  %109 = zext i1 %108 to i32
  %110 = icmp ne i32 %109, 0
  br i1 %110, label %if_t16, label %if_n16
if_t16:
  %111 = sub i32 0, 1
  call void @putint(i32 %111)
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

