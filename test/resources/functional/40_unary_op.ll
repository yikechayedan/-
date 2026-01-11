; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @main() {
entry:
  %a = alloca i32, align 4
  store i32 10, i32* %a, align 4
  %0 = load i32, i32* %a, align 4
  %1 = icmp eq i32 %0, 0
  %2 = icmp eq i1 %1, 0
  %3 = icmp eq i1 %2, 0
  %4 = sub i32 0, %3
  %5 = icmp ne i32 %4, 0
  br i1 %5, label %if_true_0, label %if_false_1
if_true_0:
  %6 = sub i32 0, 1
  %7 = sub i32 0, %6
  %8 = sub i32 0, %7
  store i32 %8, i32* %a, align 4
  br label %if_next_2
if_false_1:
  store i32 0, i32* %a, align 4
  br label %if_next_2
if_next_2:
  %9 = load i32, i32* %a, align 4
  ret i32 %9
}

