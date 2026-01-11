; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @doubleWhile() {
entry:
  %i_0 = alloca i32, align 4
  store i32 5, i32* %i_0, align 4
  %j_1 = alloca i32, align 4
  store i32 7, i32* %j_1, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %i_0, align 4
  %1 = icmp slt i32 %0, 100
  br i1 %1, label %w_b0, label %w_n0
w_b0:
  %2 = load i32, i32* %i_0, align 4
  %3 = add i32 %2, 30
  store i32 %3, i32* %i_0, align 4
  br label %w_c1
w_c1:
  %4 = load i32, i32* %j_1, align 4
  %5 = icmp slt i32 %4, 100
  br i1 %5, label %w_b1, label %w_n1
w_b1:
  %6 = load i32, i32* %j_1, align 4
  %7 = add i32 %6, 6
  store i32 %7, i32* %j_1, align 4
  br label %w_c1
w_n1:
  %8 = load i32, i32* %j_1, align 4
  %9 = sub i32 %8, 100
  store i32 %9, i32* %j_1, align 4
  br label %w_c0
w_n0:
  %10 = load i32, i32* %j_1, align 4
  ret i32 %10
}

define i32 @main() {
entry:
  %0 = call i32 @doubleWhile()
  ret i32 %0
}

