; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @ifElseIf() {
entry:
  %a = alloca i32, align 4
  store i32 5, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 10, i32* %b, align 4
  %0 = load i32, i32* %a, align 4
  %1 = icmp eq i32 %0, 6
  %2 = load i32, i32* %b, align 4
  %3 = icmp eq i32 %2, 11
  %4 = or i1 %1, %3
  br i1 %4, label %if_t0, label %if_f0
if_t0:
  %5 = load i32, i32* %a, align 4
  ret i32 %5
if_f0:
  %6 = load i32, i32* %b, align 4
  %7 = icmp eq i32 %6, 10
  %8 = load i32, i32* %a, align 4
  %9 = icmp eq i32 %8, 1
  %10 = and i1 %7, %9
  br i1 %10, label %if_t1, label %if_f1
if_t1:
  store i32 25, i32* %a, align 4
  br label %if_n1
if_f1:
  %11 = load i32, i32* %b, align 4
  %12 = icmp eq i32 %11, 10
  %13 = load i32, i32* %a, align 4
  %14 = sub i32 0, 5
  %15 = icmp eq i32 %13, %14
  %16 = and i1 %12, %15
  br i1 %16, label %if_t2, label %if_f2
if_t2:
  %17 = load i32, i32* %a, align 4
  %18 = add i32 %17, 15
  store i32 %18, i32* %a, align 4
  br label %if_n2
if_f2:
  %19 = load i32, i32* %a, align 4
  %20 = sub i32 0, %19
  store i32 %20, i32* %a, align 4
  br label %if_n2
if_n2:
  br label %if_n1
if_n1:
  br label %if_n0
if_n0:
  %21 = load i32, i32* %a, align 4
  ret i32 %21
}

define i32 @main() {
entry:
  %0 = call i32 @ifElseIf()
  call void @putint(i32 %0)
  ret i32 0
}

declare void @putint(i32)

