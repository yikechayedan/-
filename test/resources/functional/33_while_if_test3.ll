; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @deepWhileBr(i32 %arg0, i32 %arg1) {
entry:
  %a_0 = alloca i32, align 4
  store i32 %arg0, i32* %a_0, align 4
  %b_1 = alloca i32, align 4
  store i32 %arg1, i32* %b_1, align 4
  %c_2 = alloca i32, align 4
  %0 = load i32, i32* %a_0, align 4
  %1 = load i32, i32* %b_1, align 4
  %2 = add i32 %0, %1
  store i32 %2, i32* %c_2, align 4
  br label %w_c0
w_c0:
  %3 = load i32, i32* %c_2, align 4
  %4 = icmp slt i32 %3, 75
  br i1 %4, label %w_b0, label %w_n0
w_b0:
  %d_3 = alloca i32, align 4
  store i32 42, i32* %d_3, align 4
  %5 = load i32, i32* %c_2, align 4
  %6 = icmp slt i32 %5, 100
  br i1 %6, label %if_t1, label %if_n1
if_t1:
  %7 = load i32, i32* %c_2, align 4
  %8 = load i32, i32* %d_3, align 4
  %9 = add i32 %7, %8
  store i32 %9, i32* %c_2, align 4
  %10 = load i32, i32* %c_2, align 4
  %11 = icmp sgt i32 %10, 99
  br i1 %11, label %if_t2, label %if_n2
if_t2:
  %e_4 = alloca i32, align 4
  %12 = load i32, i32* %d_3, align 4
  %13 = mul i32 %12, 2
  store i32 %13, i32* %e_4, align 4
  %14 = icmp eq i32 1, 1
  br i1 %14, label %if_t3, label %if_n3
if_t3:
  %15 = load i32, i32* %e_4, align 4
  %16 = mul i32 %15, 2
  store i32 %16, i32* %c_2, align 4
  br label %if_n3
if_n3:
  br label %if_n2
if_n2:
  br label %if_n1
if_n1:
  br label %w_c0
w_n0:
  %17 = load i32, i32* %c_2, align 4
  ret i32 %17
}

define i32 @main() {
entry:
  %p_5 = alloca i32, align 4
  store i32 2, i32* %p_5, align 4
  %0 = load i32, i32* %p_5, align 4
  %1 = load i32, i32* %p_5, align 4
  %2 = call i32 @deepWhileBr(i32 %0, i32 %1)
  ret i32 %2
}

