; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @if_ifElse_() {
entry:
  %a_0 = alloca i32, align 4
  store i32 5, i32* %a_0, align 4
  %b_1 = alloca i32, align 4
  store i32 10, i32* %b_1, align 4
  %0 = load i32, i32* %a_0, align 4
  %1 = icmp eq i32 %0, 5
  br i1 %1, label %if_t0, label %if_n0
if_t0:
  %2 = load i32, i32* %b_1, align 4
  %3 = icmp eq i32 %2, 10
  br i1 %3, label %if_t1, label %if_f1
if_t1:
  store i32 25, i32* %a_0, align 4
  br label %if_n1
if_f1:
  %4 = load i32, i32* %a_0, align 4
  %5 = add i32 %4, 15
  store i32 %5, i32* %a_0, align 4
  br label %if_n1
if_n1:
  br label %if_n0
if_n0:
  %6 = load i32, i32* %a_0, align 4
  ret i32 %6
}

define i32 @main() {
entry:
  %0 = call i32 @if_ifElse_()
  ret i32 %0
}

