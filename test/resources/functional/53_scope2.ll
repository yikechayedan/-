; ModuleID = 'moudle'
source_filename = "moudle"

@k = global i32 zeroinitializer, align 4

define i32 @main() {
entry:
  store i32 3389, i32* @k, align 4
  %0 = load i32, i32* @k, align 4
  %1 = icmp slt i32 %0, 10000
  br i1 %1, label %if_t0, label %if_n0
if_t0:
  %2 = load i32, i32* @k, align 4
  %3 = add i32 %2, 1
  store i32 %3, i32* @k, align 4
  %k_0 = alloca i32, align 4
  store i32 112, i32* %k_0, align 4
  br label %w_c1
w_c1:
  %4 = load i32, i32* %k_0, align 4
  %5 = icmp sgt i32 %4, 10
  br i1 %5, label %w_b1, label %w_n1
w_b1:
  %6 = load i32, i32* %k_0, align 4
  %7 = sub i32 %6, 88
  store i32 %7, i32* %k_0, align 4
  %8 = load i32, i32* %k_0, align 4
  %9 = icmp slt i32 %8, 1000
  br i1 %9, label %if_t2, label %if_n2
if_t2:
  %g_1 = alloca i32, align 4
  store i32 9, i32* %g_1, align 4
  %l_2 = alloca i32, align 4
  store i32 11, i32* %l_2, align 4
  store i32 10, i32* %g_1, align 4
  %10 = load i32, i32* %k_0, align 4
  %11 = load i32, i32* %g_1, align 4
  %12 = sub i32 %10, %11
  store i32 %12, i32* %k_0, align 4
  %g_3 = alloca i32, align 4
  store i32 11, i32* %g_3, align 4
  %13 = load i32, i32* %k_0, align 4
  %14 = load i32, i32* %g_3, align 4
  %15 = add i32 %13, %14
  %16 = load i32, i32* %l_2, align 4
  %17 = add i32 %15, %16
  store i32 %17, i32* %k_0, align 4
  br label %if_n2
if_n2:
  br label %w_c1
w_n1:
  %18 = load i32, i32* %k_0, align 4
  call void @putint(i32 %18)
  br label %if_n0
if_n0:
  %19 = load i32, i32* @k, align 4
  ret i32 %19
}

declare void @putint(i32)

