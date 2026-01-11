; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @main() {
entry:
  %i_0 = alloca i32, align 4
  store i32 0, i32* %i_0, align 4
  %sum_1 = alloca i32, align 4
  store i32 0, i32* %sum_1, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %i_0, align 4
  %1 = icmp slt i32 %0, 100
  br i1 %1, label %w_b0, label %w_n0
w_b0:
  %2 = load i32, i32* %i_0, align 4
  %3 = icmp eq i32 %2, 50
  br i1 %3, label %if_t1, label %if_n1
if_t1:
  %4 = load i32, i32* %i_0, align 4
  %5 = add i32 %4, 1
  store i32 %5, i32* %i_0, align 4
  br label %w_c0
if_n1:
  %6 = load i32, i32* %sum_1, align 4
  %7 = load i32, i32* %i_0, align 4
  %8 = add i32 %6, %7
  store i32 %8, i32* %sum_1, align 4
  %9 = load i32, i32* %i_0, align 4
  %10 = add i32 %9, 1
  store i32 %10, i32* %i_0, align 4
  br label %w_c0
w_n0:
  %11 = load i32, i32* %sum_1, align 4
  ret i32 %11
}

