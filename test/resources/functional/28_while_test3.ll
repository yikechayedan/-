; ModuleID = 'moudle'
source_filename = "moudle"

@g = global i32 zeroinitializer, align 4
@h = global i32 zeroinitializer, align 4
@f = global i32 zeroinitializer, align 4
@e = global i32 zeroinitializer, align 4

define i32 @EightWhile() {
entry:
  %a_0 = alloca i32, align 4
  store i32 5, i32* %a_0, align 4
  %b_1 = alloca i32, align 4
  %c_2 = alloca i32, align 4
  store i32 6, i32* %b_1, align 4
  store i32 7, i32* %c_2, align 4
  %d_3 = alloca i32, align 4
  store i32 10, i32* %d_3, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %a_0, align 4
  %1 = icmp slt i32 %0, 20
  br i1 %1, label %w_b0, label %w_n0
w_b0:
  %2 = load i32, i32* %a_0, align 4
  %3 = add i32 %2, 3
  store i32 %3, i32* %a_0, align 4
  br label %w_c1
w_c1:
  %4 = load i32, i32* %b_1, align 4
  %5 = icmp slt i32 %4, 10
  br i1 %5, label %w_b1, label %w_n1
w_b1:
  %6 = load i32, i32* %b_1, align 4
  %7 = add i32 %6, 1
  store i32 %7, i32* %b_1, align 4
  br label %w_c2
w_c2:
  %8 = load i32, i32* %c_2, align 4
  %9 = icmp eq i32 %8, 7
  br i1 %9, label %w_b2, label %w_n2
w_b2:
  %10 = load i32, i32* %c_2, align 4
  %11 = sub i32 %10, 1
  store i32 %11, i32* %c_2, align 4
  br label %w_c3
w_c3:
  %12 = load i32, i32* %d_3, align 4
  %13 = icmp slt i32 %12, 20
  br i1 %13, label %w_b3, label %w_n3
w_b3:
  %14 = load i32, i32* %d_3, align 4
  %15 = add i32 %14, 3
  store i32 %15, i32* %d_3, align 4
  br label %w_c4
w_c4:
  %16 = load i32, i32* @e, align 4
  %17 = icmp sgt i32 %16, 1
  br i1 %17, label %w_b4, label %w_n4
w_b4:
  %18 = load i32, i32* @e, align 4
  %19 = sub i32 %18, 1
  store i32 %19, i32* @e, align 4
  br label %w_c5
w_c5:
  %20 = load i32, i32* @f, align 4
  %21 = icmp sgt i32 %20, 2
  br i1 %21, label %w_b5, label %w_n5
w_b5:
  %22 = load i32, i32* @f, align 4
  %23 = sub i32 %22, 2
  store i32 %23, i32* @f, align 4
  br label %w_c6
w_c6:
  %24 = load i32, i32* @g, align 4
  %25 = icmp slt i32 %24, 3
  br i1 %25, label %w_b6, label %w_n6
w_b6:
  %26 = load i32, i32* @g, align 4
  %27 = add i32 %26, 10
  store i32 %27, i32* @g, align 4
  br label %w_c7
w_c7:
  %28 = load i32, i32* @h, align 4
  %29 = icmp slt i32 %28, 10
  br i1 %29, label %w_b7, label %w_n7
w_b7:
  %30 = load i32, i32* @h, align 4
  %31 = add i32 %30, 8
  store i32 %31, i32* @h, align 4
  br label %w_c7
w_n7:
  %32 = load i32, i32* @h, align 4
  %33 = sub i32 %32, 1
  store i32 %33, i32* @h, align 4
  br label %w_c6
w_n6:
  %34 = load i32, i32* @g, align 4
  %35 = sub i32 %34, 8
  store i32 %35, i32* @g, align 4
  br label %w_c5
w_n5:
  %36 = load i32, i32* @f, align 4
  %37 = add i32 %36, 1
  store i32 %37, i32* @f, align 4
  br label %w_c4
w_n4:
  %38 = load i32, i32* @e, align 4
  %39 = add i32 %38, 1
  store i32 %39, i32* @e, align 4
  br label %w_c3
w_n3:
  %40 = load i32, i32* %d_3, align 4
  %41 = sub i32 %40, 1
  store i32 %41, i32* %d_3, align 4
  br label %w_c2
w_n2:
  %42 = load i32, i32* %c_2, align 4
  %43 = add i32 %42, 1
  store i32 %43, i32* %c_2, align 4
  br label %w_c1
w_n1:
  %44 = load i32, i32* %b_1, align 4
  %45 = sub i32 %44, 2
  store i32 %45, i32* %b_1, align 4
  br label %w_c0
w_n0:
  %46 = load i32, i32* %a_0, align 4
  %47 = load i32, i32* %b_1, align 4
  %48 = load i32, i32* %d_3, align 4
  %49 = add i32 %47, %48
  %50 = add i32 %46, %49
  %51 = load i32, i32* %c_2, align 4
  %52 = add i32 %50, %51
  %53 = load i32, i32* @e, align 4
  %54 = load i32, i32* %d_3, align 4
  %55 = add i32 %53, %54
  %56 = load i32, i32* @g, align 4
  %57 = sub i32 %55, %56
  %58 = load i32, i32* @h, align 4
  %59 = add i32 %57, %58
  %60 = sub i32 %52, %59
  ret i32 %60
}

define i32 @main() {
entry:
  store i32 1, i32* @g, align 4
  store i32 2, i32* @h, align 4
  store i32 4, i32* @e, align 4
  store i32 6, i32* @f, align 4
  %0 = call i32 @EightWhile()
  ret i32 %0
}

