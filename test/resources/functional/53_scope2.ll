; ModuleID = 'module'
source_filename = "module"

@k = global i32 zeroinitializer, align 4

define i32 @main() {
entry:
  %0 = load i32, i32* @k, align 4
  store i32 3389, i32* @k, align 4
  %1 = load i32, i32* @k, align 4
  %2 = icmp slt i32 %1, 10000
  br i1 %2, label %if_t0, label %if_n0
if_t0:
  %3 = load i32, i32* @k, align 4
  %4 = load i32, i32* @k, align 4
  %5 = add i32 %4, 1
  store i32 %5, i32* @k, align 4
  %var_0 = alloca i32, align 4
  store i32 112, i32* %var_0, align 4
  br label %w_c1
w_c1:
  %6 = load i32, i32* %var_0, align 4
  %7 = icmp sgt i32 %6, 10
  br i1 %7, label %w_b1, label %w_n1
w_b1:
  %8 = load i32, i32* %var_0, align 4
  %9 = load i32, i32* %var_0, align 4
  %10 = sub i32 %9, 88
  store i32 %10, i32* %var_0, align 4
  %11 = load i32, i32* %var_0, align 4
  %12 = icmp slt i32 %11, 1000
  br i1 %12, label %if_t2, label %if_n2
if_t2:
  %var_1 = alloca i32, align 4
  store i32 9, i32* %var_1, align 4
  %var_2 = alloca i32, align 4
  store i32 11, i32* %var_2, align 4
  %13 = load i32, i32* %var_1, align 4
  store i32 10, i32* %var_1, align 4
  %14 = load i32, i32* %var_0, align 4
  %15 = load i32, i32* %var_0, align 4
  %16 = load i32, i32* %var_1, align 4
  %17 = sub i32 %15, %16
  store i32 %17, i32* %var_0, align 4
  %var_3 = alloca i32, align 4
  store i32 11, i32* %var_3, align 4
  %18 = load i32, i32* %var_0, align 4
  %19 = load i32, i32* %var_0, align 4
  %20 = load i32, i32* %var_3, align 4
  %21 = add i32 %19, %20
  %22 = load i32, i32* %var_2, align 4
  %23 = add i32 %21, %22
  store i32 %23, i32* %var_0, align 4
  br label %if_n2
if_n2:
  br label %w_c1
w_n1:
  %24 = load i32, i32* %var_0, align 4
  call void @putint(i32 %24)
  br label %if_n0
if_n0:
  %25 = load i32, i32* @k, align 4
  ret i32 %25
}

declare void @putint(i32)

