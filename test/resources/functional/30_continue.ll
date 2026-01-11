; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @main() {
entry:
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  %sum = alloca i32, align 4
  store i32 0, i32* %sum, align 4
  br label %while_cond_0
while_cond_0:
  %0 = load i32, i32* %i, align 4
  %1 = icmp slt i32 %0, 100
  br i1 %1, label %while_body_1, label %while_next_2
while_body_1:
  %2 = load i32, i32* %i, align 4
  %3 = icmp eq i32 %2, 50
  br i1 %3, label %if_true_3, label %if_next_4
if_true_3:
  %4 = load i32, i32* %i, align 4
  %5 = add i32 %4, 1
  store i32 %5, i32* %i, align 4
  br label %while_cond_0
if_next_4:
  %6 = load i32, i32* %sum, align 4
  %7 = load i32, i32* %i, align 4
  %8 = add i32 %6, %7
  store i32 %8, i32* %sum, align 4
  %9 = load i32, i32* %i, align 4
  %10 = add i32 %9, 1
  store i32 %10, i32* %i, align 4
  br label %while_cond_0
while_next_2:
  %11 = load i32, i32* %sum, align 4
  ret i32 %11
}

