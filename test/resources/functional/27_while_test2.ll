; ModuleID = 'module'
source_filename = "module"

define i32 @FourWhile() {
entry:
  %var_0 = alloca i32, align 4
  %0 = load i32, i32* %var_0, align 4
  store i32 5, i32* %var_0, align 4
  %var_1 = alloca i32, align 4
  %var_2 = alloca i32, align 4
  %1 = load i32, i32* %var_1, align 4
  store i32 6, i32* %var_1, align 4
  %2 = load i32, i32* %var_2, align 4
  store i32 7, i32* %var_2, align 4
  %var_3 = alloca i32, align 4
  %3 = load i32, i32* %var_3, align 4
  store i32 10, i32* %var_3, align 4
  br label %w_c0
w_c0:
  %4 = load i32, i32* %var_0, align 4
  %5 = icmp slt i32 %4, 20
  br i1 %5, label %w_b0, label %w_n0
w_b0:
  %6 = load i32, i32* %var_0, align 4
  %7 = load i32, i32* %var_0, align 4
  %8 = add i32 %7, 3
  store i32 %8, i32* %var_0, align 4
  br label %w_c1
w_c1:
  %9 = load i32, i32* %var_1, align 4
  %10 = icmp slt i32 %9, 10
  br i1 %10, label %w_b1, label %w_n1
w_b1:
  %11 = load i32, i32* %var_1, align 4
  %12 = load i32, i32* %var_1, align 4
  %13 = add i32 %12, 1
  store i32 %13, i32* %var_1, align 4
  br label %w_c2
w_c2:
  %14 = load i32, i32* %var_2, align 4
  %15 = icmp eq i32 %14, 7
  br i1 %15, label %w_b2, label %w_n2
w_b2:
  %16 = load i32, i32* %var_2, align 4
  %17 = load i32, i32* %var_2, align 4
  %18 = sub i32 %17, 1
  store i32 %18, i32* %var_2, align 4
  br label %w_c3
w_c3:
  %19 = load i32, i32* %var_3, align 4
  %20 = icmp slt i32 %19, 20
  br i1 %20, label %w_b3, label %w_n3
w_b3:
  %21 = load i32, i32* %var_3, align 4
  %22 = load i32, i32* %var_3, align 4
  %23 = add i32 %22, 3
  store i32 %23, i32* %var_3, align 4
  br label %w_c3
w_n3:
  %24 = load i32, i32* %var_3, align 4
  %25 = load i32, i32* %var_3, align 4
  %26 = sub i32 %25, 1
  store i32 %26, i32* %var_3, align 4
  br label %w_c2
w_n2:
  %27 = load i32, i32* %var_2, align 4
  %28 = load i32, i32* %var_2, align 4
  %29 = add i32 %28, 1
  store i32 %29, i32* %var_2, align 4
  br label %w_c1
w_n1:
  %30 = load i32, i32* %var_1, align 4
  %31 = load i32, i32* %var_1, align 4
  %32 = sub i32 %31, 2
  store i32 %32, i32* %var_1, align 4
  br label %w_c0
w_n0:
  %33 = load i32, i32* %var_0, align 4
  %34 = load i32, i32* %var_1, align 4
  %35 = load i32, i32* %var_3, align 4
  %36 = add i32 %34, %35
  %37 = add i32 %33, %36
  %38 = load i32, i32* %var_2, align 4
  %39 = add i32 %37, %38
  ret i32 %39
}

define i32 @main() {
entry:
  %0 = call i32 @FourWhile()
  ret i32 %0
}

