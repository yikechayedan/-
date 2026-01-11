; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @FourWhile() {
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
  br label %w_c3
w_n3:
  %16 = load i32, i32* %d_3, align 4
  %17 = sub i32 %16, 1
  store i32 %17, i32* %d_3, align 4
  br label %w_c2
w_n2:
  %18 = load i32, i32* %c_2, align 4
  %19 = add i32 %18, 1
  store i32 %19, i32* %c_2, align 4
  br label %w_c1
w_n1:
  %20 = load i32, i32* %b_1, align 4
  %21 = sub i32 %20, 2
  store i32 %21, i32* %b_1, align 4
  br label %w_c0
w_n0:
  %22 = load i32, i32* %a_0, align 4
  %23 = load i32, i32* %b_1, align 4
  %24 = load i32, i32* %d_3, align 4
  %25 = add i32 %23, %24
  %26 = add i32 %22, %25
  %27 = load i32, i32* %c_2, align 4
  %28 = add i32 %26, %27
  ret i32 %28
}

define i32 @main() {
entry:
  %0 = call i32 @FourWhile()
  ret i32 %0
}

