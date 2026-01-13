; ModuleID = 'module'
source_filename = "module"

define i32 @doubleWhile() {
entry:
  %var_0 = alloca i32, align 4
  %0 = load i32, i32* %var_0, align 4
  store i32 5, i32* %var_0, align 4
  %var_1 = alloca i32, align 4
  %1 = load i32, i32* %var_1, align 4
  store i32 7, i32* %var_1, align 4
  br label %w_c0
w_c0:
  %2 = load i32, i32* %var_0, align 4
  %3 = icmp slt i32 %2, 100
  br i1 %3, label %w_b0, label %w_n0
w_b0:
  %4 = load i32, i32* %var_0, align 4
  %5 = load i32, i32* %var_0, align 4
  %6 = add i32 %5, 30
  store i32 %6, i32* %var_0, align 4
  br label %w_c1
w_c1:
  %7 = load i32, i32* %var_1, align 4
  %8 = icmp slt i32 %7, 100
  br i1 %8, label %w_b1, label %w_n1
w_b1:
  %9 = load i32, i32* %var_1, align 4
  %10 = load i32, i32* %var_1, align 4
  %11 = add i32 %10, 6
  store i32 %11, i32* %var_1, align 4
  br label %w_c1
w_n1:
  %12 = load i32, i32* %var_1, align 4
  %13 = load i32, i32* %var_1, align 4
  %14 = sub i32 %13, 100
  store i32 %14, i32* %var_1, align 4
  br label %w_c0
w_n0:
  %15 = load i32, i32* %var_1, align 4
  ret i32 %15
}

define i32 @main() {
entry:
  %0 = call i32 @doubleWhile()
  ret i32 %0
}

