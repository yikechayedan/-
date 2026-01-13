; ModuleID = 'module'
source_filename = "module"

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
  %var_2 = alloca i32, align 4
  %4 = load i32, i32* %l_0, align 4
  %5 = load i32, i32* %r_1, align 4
  %6 = add i32 %4, %5
  %7 = sdiv i32 %6, 2
  store i32 %7, i32* %var_2, align 4
  %8 = load i32, i32* %l_0, align 4
  %9 = load i32, i32* %var_2, align 4
  call void @merge_sort(i32 %8, i32 %9)
  %10 = load i32, i32* %var_2, align 4
  %11 = load i32, i32* %r_1, align 4
  call void @merge_sort(i32 %10, i32 %11)
  %var_3 = alloca i32, align 4
  %12 = load i32, i32* %l_0, align 4
  store i32 %12, i32* %var_3, align 4
  %var_4 = alloca i32, align 4
  %13 = load i32, i32* %var_2, align 4
  store i32 %13, i32* %var_4, align 4
  %var_5 = alloca i32, align 4
  %14 = load i32, i32* %l_0, align 4
  store i32 %14, i32* %var_5, align 4
  br label %w_c1
w_c1:
  %15 = load i32, i32* %var_3, align 4
  %16 = load i32, i32* %var_2, align 4
  %17 = icmp slt i32 %15, %16
  br i1 %17, label %and_next_2, label %w_n1
and_next_2:
  %18 = load i32, i32* %var_4, align 4
  %19 = load i32, i32* %r_1, align 4
  %20 = icmp slt i32 %18, %19
  br i1 %20, label %w_b1, label %w_n1
w_b1:
  %21 = load i32, i32* %var_3, align 4
  %22 = getelementptr [2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 0, i32 %21
  %23 = load i32, i32* %22, align 4
  %24 = load i32, i32* %var_4, align 4
  %25 = getelementptr [2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 0, i32 %24
  %26 = load i32, i32* %25, align 4
  %27 = icmp slt i32 %23, %26
  br i1 %27, label %if_t3, label %if_f3
if_t3:
  %28 = load i32, i32* %var_5, align 4
  %29 = getelementptr [2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 1, i32 %28
  %30 = load i32, i32* %29, align 4
  %31 = load i32, i32* %var_3, align 4
  %32 = getelementptr [2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 0, i32 %31
  %33 = load i32, i32* %32, align 4
  store i32 %33, i32* %29, align 4
  %34 = load i32, i32* %var_3, align 4
  %35 = load i32, i32* %var_3, align 4
  %36 = add i32 %35, 1
  store i32 %36, i32* %var_3, align 4
  br label %if_n3
if_f3:
  %37 = load i32, i32* %var_5, align 4
  %38 = getelementptr [2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 1, i32 %37
  %39 = load i32, i32* %38, align 4
  %40 = load i32, i32* %var_4, align 4
  %41 = getelementptr [2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 0, i32 %40
  %42 = load i32, i32* %41, align 4
  store i32 %42, i32* %38, align 4
  %43 = load i32, i32* %var_4, align 4
  %44 = load i32, i32* %var_4, align 4
  %45 = add i32 %44, 1
  store i32 %45, i32* %var_4, align 4
  br label %if_n3
if_n3:
  %46 = load i32, i32* %var_5, align 4
  %47 = load i32, i32* %var_5, align 4
  %48 = add i32 %47, 1
  store i32 %48, i32* %var_5, align 4
  br label %w_c1
w_n1:
  br label %w_c4
w_c4:
  %49 = load i32, i32* %var_3, align 4
  %50 = load i32, i32* %var_2, align 4
  %51 = icmp slt i32 %49, %50
  br i1 %51, label %w_b4, label %w_n4
w_b4:
  %52 = load i32, i32* %var_5, align 4
  %53 = getelementptr [2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 1, i32 %52
  %54 = load i32, i32* %53, align 4
  %55 = load i32, i32* %var_3, align 4
  %56 = getelementptr [2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 0, i32 %55
  %57 = load i32, i32* %56, align 4
  store i32 %57, i32* %53, align 4
  %58 = load i32, i32* %var_3, align 4
  %59 = load i32, i32* %var_3, align 4
  %60 = add i32 %59, 1
  store i32 %60, i32* %var_3, align 4
  %61 = load i32, i32* %var_5, align 4
  %62 = load i32, i32* %var_5, align 4
  %63 = add i32 %62, 1
  store i32 %63, i32* %var_5, align 4
  br label %w_c4
w_n4:
  br label %w_c5
w_c5:
  %64 = load i32, i32* %var_4, align 4
  %65 = load i32, i32* %r_1, align 4
  %66 = icmp slt i32 %64, %65
  br i1 %66, label %w_b5, label %w_n5
w_b5:
  %67 = load i32, i32* %var_5, align 4
  %68 = getelementptr [2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 1, i32 %67
  %69 = load i32, i32* %68, align 4
  %70 = load i32, i32* %var_4, align 4
  %71 = getelementptr [2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 0, i32 %70
  %72 = load i32, i32* %71, align 4
  store i32 %72, i32* %68, align 4
  %73 = load i32, i32* %var_4, align 4
  %74 = load i32, i32* %var_4, align 4
  %75 = add i32 %74, 1
  store i32 %75, i32* %var_4, align 4
  %76 = load i32, i32* %var_5, align 4
  %77 = load i32, i32* %var_5, align 4
  %78 = add i32 %77, 1
  store i32 %78, i32* %var_5, align 4
  br label %w_c5
w_n5:
  br label %w_c6
w_c6:
  %79 = load i32, i32* %l_0, align 4
  %80 = load i32, i32* %r_1, align 4
  %81 = icmp slt i32 %79, %80
  br i1 %81, label %w_b6, label %w_n6
w_b6:
  %82 = load i32, i32* %l_0, align 4
  %83 = getelementptr [2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 0, i32 %82
  %84 = load i32, i32* %83, align 4
  %85 = load i32, i32* %l_0, align 4
  %86 = getelementptr [2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 1, i32 %85
  %87 = load i32, i32* %86, align 4
  store i32 %87, i32* %83, align 4
  %88 = load i32, i32* %l_0, align 4
  %89 = load i32, i32* %l_0, align 4
  %90 = add i32 %89, 1
  store i32 %90, i32* %l_0, align 4
  br label %w_c6
w_n6:
  ret void
}

define i32 @main() {
entry:
  %var_6 = alloca i32, align 4
  %0 = getelementptr [2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 0
  %1 = getelementptr [100 x i32], [100 x i32]* %0, i32 0, i32 0
  %2 = call i32 @getarray(i32* %1)
  store i32 %2, i32* %var_6, align 4
  %3 = load i32, i32* %var_6, align 4
  call void @merge_sort(i32 0, i32 %3)
  %4 = load i32, i32* %var_6, align 4
  %5 = getelementptr [2 x [100 x i32]], [2 x [100 x i32]]* @buf, i32 0, i32 0
  %6 = getelementptr [100 x i32], [100 x i32]* %5, i32 0, i32 0
  call void @putarray(i32 %4, i32* %6)
  ret i32 0
}

declare i32 @getarray(i32*)

declare void @putarray(i32, i32*)

