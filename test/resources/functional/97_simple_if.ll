; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @main() {
entry:
  %a = alloca i32, align 4
  store i32 2, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 10, i32* %b, align 4
  %c = alloca i32, align 4
  %0 = load i32, i32* %a, align 4
  %1 = load i32, i32* %b, align 4
  %2 = icmp slt i32 %0, %1
  br i1 %2, label %if_true_0, label %if_false_1
if_true_0:
  store i32 30, i32* %c, align 4
  br label %if_next_2
if_false_1:
  %3 = load i32, i32* %a, align 4
  %4 = load i32, i32* %b, align 4
  %5 = sub i32 %3, %4
  %6 = mul i32 %5, 10
  %7 = add i32 %6, 30
  store i32 %7, i32* %c, align 4
  br label %if_next_2
if_next_2:
  %8 = load i32, i32* %c, align 4
  %9 = icmp sgt i32 %8, 1000
  br i1 %9, label %if_true_3, label %if_next_4
if_true_3:
  store i32 1000, i32* %c, align 4
  br label %if_next_4
if_next_4:
  %10 = load i32, i32* %c, align 4
  ret i32 %10
}

