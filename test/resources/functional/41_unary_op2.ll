; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @main() {
entry:
  %a = alloca i32, align 4
  %b = alloca i32, align 4
  store i32 70, i32* %a, align 4
  store i32 0, i32* %b, align 4
  %0 = load i32, i32* %a, align 4
  %1 = sub i32 0, 4
  %2 = sub i32 %0, %1
  %3 = load i32, i32* %b, align 4
  %4 = add i32 %2, %3
  store i32 %4, i32* %a, align 4
  %5 = load i32, i32* %a, align 4
  %6 = icmp eq i32 %5, 0
  %7 = icmp eq i1 %6, 0
  %8 = icmp eq i1 %7, 0
  %9 = sub i32 0, %8
  %10 = icmp ne i32 %9, 0
  br i1 %10, label %if_true_0, label %if_false_1
if_true_0:
  %11 = sub i32 0, 1
  %12 = sub i32 0, %11
  %13 = sub i32 0, %12
  store i32 %13, i32* %a, align 4
  br label %if_next_2
if_false_1:
  %14 = load i32, i32* %b, align 4
  %15 = add i32 0, %14
  store i32 %15, i32* %a, align 4
  br label %if_next_2
if_next_2:
  %16 = load i32, i32* %a, align 4
  call void @putint(i32 %16)
  ret i32 0
}

declare void @putint(i32)

