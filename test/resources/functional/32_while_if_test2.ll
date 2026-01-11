; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @ifWhile() {
entry:
  %a_0 = alloca i32, align 4
  store i32 0, i32* %a_0, align 4
  %b_1 = alloca i32, align 4
  store i32 3, i32* %b_1, align 4
  %0 = load i32, i32* %a_0, align 4
  %1 = icmp eq i32 %0, 5
  br i1 %1, label %if_t0, label %if_f0
if_t0:
  br label %w_c1
w_c1:
  %2 = load i32, i32* %b_1, align 4
  %3 = icmp eq i32 %2, 2
  br i1 %3, label %w_b1, label %w_n1
w_b1:
  %4 = load i32, i32* %b_1, align 4
  %5 = add i32 %4, 2
  store i32 %5, i32* %b_1, align 4
  br label %w_c1
w_n1:
  %6 = load i32, i32* %b_1, align 4
  %7 = add i32 %6, 25
  store i32 %7, i32* %b_1, align 4
  br label %if_n0
if_f0:
  br label %w_c2
w_c2:
  %8 = load i32, i32* %a_0, align 4
  %9 = icmp slt i32 %8, 5
  br i1 %9, label %w_b2, label %w_n2
w_b2:
  %10 = load i32, i32* %b_1, align 4
  %11 = mul i32 %10, 2
  store i32 %11, i32* %b_1, align 4
  %12 = load i32, i32* %a_0, align 4
  %13 = add i32 %12, 1
  store i32 %13, i32* %a_0, align 4
  br label %w_c2
w_n2:
  br label %if_n0
if_n0:
  %14 = load i32, i32* %b_1, align 4
  ret i32 %14
}

define i32 @main() {
entry:
  %0 = call i32 @ifWhile()
  ret i32 %0
}

