; ModuleID = 'module'
source_filename = "module"

@k = global i32 zeroinitializer, align 4
@n = global i32 10, align 4

define i32 @main() {
entry:
  %var_0 = alloca i32, align 4
  store i32 0, i32* %var_0, align 4
  %0 = load i32, i32* @k, align 4
  store i32 1, i32* @k, align 4
  br label %w_c0
w_c0:
  %1 = load i32, i32* %var_0, align 4
  %2 = load i32, i32* @n, align 4
  %3 = sub i32 %2, 1
  %4 = icmp sle i32 %1, %3
  br i1 %4, label %w_b0, label %w_n0
w_b0:
  %5 = load i32, i32* %var_0, align 4
  %6 = load i32, i32* %var_0, align 4
  %7 = add i32 %6, 1
  store i32 %7, i32* %var_0, align 4
  %8 = load i32, i32* @k, align 4
  %9 = add i32 %8, 1
  %10 = load i32, i32* @k, align 4
  %11 = load i32, i32* @k, align 4
  %12 = load i32, i32* @k, align 4
  %13 = add i32 %11, %12
  store i32 %13, i32* @k, align 4
  br label %w_c0
w_n0:
  %14 = load i32, i32* @k, align 4
  call void @putint(i32 %14)
  %15 = load i32, i32* @k, align 4
  ret i32 %15
}

declare void @putint(i32)

