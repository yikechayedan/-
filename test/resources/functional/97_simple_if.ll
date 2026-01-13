; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
entry:
  %var_0 = alloca i32, align 4
  store i32 2, i32* %var_0, align 4
  %var_1 = alloca i32, align 4
  store i32 10, i32* %var_1, align 4
  %var_2 = alloca i32, align 4
  %0 = load i32, i32* %var_0, align 4
  %1 = load i32, i32* %var_1, align 4
  %2 = icmp slt i32 %0, %1
  br i1 %2, label %if_t0, label %if_f0
if_t0:
  %3 = load i32, i32* %var_2, align 4
  store i32 30, i32* %var_2, align 4
  br label %if_n0
if_f0:
  %4 = load i32, i32* %var_2, align 4
  %5 = load i32, i32* %var_0, align 4
  %6 = load i32, i32* %var_1, align 4
  %7 = sub i32 %5, %6
  %8 = mul i32 %7, 10
  %9 = add i32 %8, 30
  store i32 %9, i32* %var_2, align 4
  br label %if_n0
if_n0:
  %10 = load i32, i32* %var_2, align 4
  %11 = icmp sgt i32 %10, 1000
  br i1 %11, label %if_t1, label %if_n1
if_t1:
  %12 = load i32, i32* %var_2, align 4
  store i32 1000, i32* %var_2, align 4
  br label %if_n1
if_n1:
  %13 = load i32, i32* %var_2, align 4
  ret i32 %13
}

