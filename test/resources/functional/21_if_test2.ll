; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @ifElseIf() {
entry:
  %a_0 = alloca i32, align 4
  store i32 5, i32* %a_0, align 4
  %b_1 = alloca i32, align 4
  store i32 10, i32* %b_1, align 4
  %0 = load i32, i32* %a_0, align 4
  %1 = icmp eq i32 %0, 6
  br i1 %1, label %if_t0, label %or_next_1
or_next_1:
  %2 = load i32, i32* %b_1, align 4
  %3 = icmp eq i32 %2, 11
  br i1 %3, label %if_t0, label %if_f0
if_t0:
  %4 = load i32, i32* %a_0, align 4
  ret i32 %4
if_f0:
  %5 = load i32, i32* %b_1, align 4
  %6 = icmp eq i32 %5, 10
  br i1 %6, label %and_next_3, label %if_f2
and_next_3:
  %7 = load i32, i32* %a_0, align 4
  %8 = icmp eq i32 %7, 1
  br i1 %8, label %if_t2, label %if_f2
if_t2:
  store i32 25, i32* %a_0, align 4
  br label %if_n2
if_f2:
  %9 = load i32, i32* %b_1, align 4
  %10 = icmp eq i32 %9, 10
  br i1 %10, label %and_next_5, label %if_f4
and_next_5:
  %11 = load i32, i32* %a_0, align 4
  %12 = sub i32 0, 5
  %13 = icmp eq i32 %11, %12
  br i1 %13, label %if_t4, label %if_f4
if_t4:
  %14 = load i32, i32* %a_0, align 4
  %15 = add i32 %14, 15
  store i32 %15, i32* %a_0, align 4
  br label %if_n4
if_f4:
  %16 = load i32, i32* %a_0, align 4
  %17 = sub i32 0, %16
  store i32 %17, i32* %a_0, align 4
  br label %if_n4
if_n4:
  br label %if_n2
if_n2:
  br label %if_n0
if_n0:
  %18 = load i32, i32* %a_0, align 4
  ret i32 %18
}

define i32 @main() {
entry:
  %0 = call i32 @ifElseIf()
  call void @putint(i32 %0)
  ret i32 0
}

declare void @putint(i32)

