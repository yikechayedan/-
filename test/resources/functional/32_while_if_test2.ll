; ModuleID = 'module'
source_filename = "module"

define i32 @ifWhile() {
entry:
  %var_0 = alloca i32, align 4
  %0 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %var_1 = alloca i32, align 4
  %1 = load i32, i32* %var_1, align 4
  store i32 3, i32* %var_1, align 4
  %2 = load i32, i32* %var_0, align 4
  %3 = icmp eq i32 %2, 5
  br i1 %3, label %if_t0, label %if_f0
if_t0:
  br label %w_c1
w_c1:
  %4 = load i32, i32* %var_1, align 4
  %5 = icmp eq i32 %4, 2
  br i1 %5, label %w_b1, label %w_n1
w_b1:
  %6 = load i32, i32* %var_1, align 4
  %7 = load i32, i32* %var_1, align 4
  %8 = add i32 %7, 2
  store i32 %8, i32* %var_1, align 4
  br label %w_c1
w_n1:
  %9 = load i32, i32* %var_1, align 4
  %10 = load i32, i32* %var_1, align 4
  %11 = add i32 %10, 25
  store i32 %11, i32* %var_1, align 4
  br label %if_n0
if_f0:
  br label %w_c2
w_c2:
  %12 = load i32, i32* %var_0, align 4
  %13 = icmp slt i32 %12, 5
  br i1 %13, label %w_b2, label %w_n2
w_b2:
  %14 = load i32, i32* %var_1, align 4
  %15 = load i32, i32* %var_1, align 4
  %16 = mul i32 %15, 2
  store i32 %16, i32* %var_1, align 4
  %17 = load i32, i32* %var_0, align 4
  %18 = load i32, i32* %var_0, align 4
  %19 = add i32 %18, 1
  store i32 %19, i32* %var_0, align 4
  br label %w_c2
w_n2:
  br label %if_n0
if_n0:
  %20 = load i32, i32* %var_1, align 4
  ret i32 %20
}

define i32 @main() {
entry:
  %0 = call i32 @ifWhile()
  ret i32 %0
}

