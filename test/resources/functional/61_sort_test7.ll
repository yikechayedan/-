; ModuleID = 'moudle'
source_filename = "moudle"

@buf = global [2 x [100 x i32]] zeroinitializer, align 4

define void @merge_sort(i32 %arg0, i32 %arg1) {
entry:
  %l_0 = alloca i32, align 4
  store i32 %arg0, i32* %l_0, align 4
  %r_1 = alloca i32, align 4
  store i32 %arg1, i32* %r_1, align 4
  %0 = load i32, i32* %l_0, align 4
  %1 = add i32 %0, 1
  %2 = load i32, i32* %r_1, align 4
  %3 = icmp sge i32 %1, %2
  br i1 %3, label %if_t0, label %if_n0
if_t0:
  ret void
if_n0:
  %mid_2 = alloca i32, align 4
  %4 = load i32, i32* %l_0, align 4
  %5 = load i32, i32* %r_1, align 4
  %6 = add i32 %4, %5
  %7 = sdiv i32 %6, 2
  store i32 %7, i32* %mid_2, align 4
  %8 = load i32, i32* %l_0, align 4
  %9 = load i32, i32* %mid_2, align 4
  call void @merge_sort(i32 %8, i32 %9)
  %10 = load i32, i32* %mid_2, align 4
  %11 = load i32, i32* %r_1, align 4
  call void @merge_sort(i32 %10, i32 %11)
  %i_3 = alloca i32, align 4
  %12 = load i32, i32* %l_0, align 4
  store i32 %12, i32* %i_3, align 4
  %j_4 = alloca i32, align 4
  %13 = load i32, i32* %mid_2, align 4
  store i32 %13, i32* %j_4, align 4
  %k_5 = alloca i32, align 4
  %14 = load i32, i32* %l_0, align 4
  store i32 %14, i32* %k_5, align 4
  br label %w_c1
w_c1:
  %15 = load i32, i32* %i_3, align 4
  %16 = load i32, i32* %mid_2, align 4
  %17 = icmp slt i32 %15, %16
  br i1 %17, label %and_next_2, label %w_n1
and_next_2:
  %18 = load i32, i32* %j_4, align 4
  %19 = load i32, i32* %r_1, align 4
  %20 = icmp slt i32 %18, %19
  br i1 %20, label %w_b1, label %w_n1
w_b1:
  %21 = load i32, i32* %i_3, align 4
  %22 = getelementptr [2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 0, i32 %21
  %23 = load i32, i32* %22, align 4
  %24 = load i32, i32* %j_4, align 4
  %25 = getelementptr [2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 0, i32 %24
  %26 = load i32, i32* %25, align 4
  %27 = icmp slt i32 %23, %26
  br i1 %27, label %if_t3, label %if_f3
if_t3:
  %28 = load i32, i32* %k_5, align 4
  %29 = getelementptr [2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 1, i32 %28
  %30 = load i32, i32* %i_3, align 4
  %31 = getelementptr [2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 0, i32 %30
  %32 = load i32, i32* %31, align 4
  store i32 %32, i32* %29, align 4
  %33 = load i32, i32* %i_3, align 4
  %34 = add i32 %33, 1
  store i32 %34, i32* %i_3, align 4
  br label %if_n3
if_f3:
  %35 = load i32, i32* %k_5, align 4
  %36 = getelementptr [2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 1, i32 %35
  %37 = load i32, i32* %j_4, align 4
  %38 = getelementptr [2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 0, i32 %37
  %39 = load i32, i32* %38, align 4
  store i32 %39, i32* %36, align 4
  %40 = load i32, i32* %j_4, align 4
  %41 = add i32 %40, 1
  store i32 %41, i32* %j_4, align 4
  br label %if_n3
if_n3:
  %42 = load i32, i32* %k_5, align 4
  %43 = add i32 %42, 1
  store i32 %43, i32* %k_5, align 4
  br label %w_c1
w_n1:
  br label %w_c4
w_c4:
  %44 = load i32, i32* %i_3, align 4
  %45 = load i32, i32* %mid_2, align 4
  %46 = icmp slt i32 %44, %45
  br i1 %46, label %w_b4, label %w_n4
w_b4:
  %47 = load i32, i32* %k_5, align 4
  %48 = getelementptr [2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 1, i32 %47
  %49 = load i32, i32* %i_3, align 4
  %50 = getelementptr [2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 0, i32 %49
  %51 = load i32, i32* %50, align 4
  store i32 %51, i32* %48, align 4
  %52 = load i32, i32* %i_3, align 4
  %53 = add i32 %52, 1
  store i32 %53, i32* %i_3, align 4
  %54 = load i32, i32* %k_5, align 4
  %55 = add i32 %54, 1
  store i32 %55, i32* %k_5, align 4
  br label %w_c4
w_n4:
  br label %w_c5
w_c5:
  %56 = load i32, i32* %j_4, align 4
  %57 = load i32, i32* %r_1, align 4
  %58 = icmp slt i32 %56, %57
  br i1 %58, label %w_b5, label %w_n5
w_b5:
  %59 = load i32, i32* %k_5, align 4
  %60 = getelementptr [2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 1, i32 %59
  %61 = load i32, i32* %j_4, align 4
  %62 = getelementptr [2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 0, i32 %61
  %63 = load i32, i32* %62, align 4
  store i32 %63, i32* %60, align 4
  %64 = load i32, i32* %j_4, align 4
  %65 = add i32 %64, 1
  store i32 %65, i32* %j_4, align 4
  %66 = load i32, i32* %k_5, align 4
  %67 = add i32 %66, 1
  store i32 %67, i32* %k_5, align 4
  br label %w_c5
w_n5:
  br label %w_c6
w_c6:
  %68 = load i32, i32* %l_0, align 4
  %69 = load i32, i32* %r_1, align 4
  %70 = icmp slt i32 %68, %69
  br i1 %70, label %w_b6, label %w_n6
w_b6:
  %71 = load i32, i32* %l_0, align 4
  %72 = getelementptr [2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 0, i32 %71
  %73 = load i32, i32* %l_0, align 4
  %74 = getelementptr [2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 1, i32 %73
  %75 = load i32, i32* %74, align 4
  store i32 %75, i32* %72, align 4
  %76 = load i32, i32* %l_0, align 4
  %77 = add i32 %76, 1
  store i32 %77, i32* %l_0, align 4
  br label %w_c6
w_n6:
  ret void
}

define i32 @main() {
entry:
  %n_6 = alloca i32, align 4
  %0 = getelementptr [2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 0
  %1 = getelementptr [100 x i32], [100 x i32]* %0, i32 0, i32 0
  %2 = call i32 @getarray(i32* %1)
  store i32 %2, i32* %n_6, align 4
  %3 = load i32, i32* %n_6, align 4
  call void @merge_sort(i32 0, i32 %3)
  %4 = load i32, i32* %n_6, align 4
  %5 = getelementptr [2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 0
  %6 = getelementptr [100 x i32], [100 x i32]* %5, i32 0, i32 0
  call void @putarray(i32 %4, i32* %6)
  ret i32 0
}

declare i32 @getarray(i32*)

declare void @putarray(i32, i32*)

