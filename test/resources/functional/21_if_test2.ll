; ModuleID = 'module'
source_filename = "module"

define i32 @ifElseIf() {
entry:
  %var_0 = alloca i32, align 4
  %0 = load i32, i32* %var_0, align 4
  store i32 5, i32* %var_0, align 4
  %var_1 = alloca i32, align 4
  %1 = load i32, i32* %var_1, align 4
  store i32 10, i32* %var_1, align 4
  %2 = load i32, i32* %var_0, align 4
  %3 = icmp eq i32 %2, 6
  br i1 %3, label %if_t0, label %or_next_1
or_next_1:
  %4 = load i32, i32* %var_1, align 4
  %5 = icmp eq i32 %4, 11
  br i1 %5, label %if_t0, label %if_f0
if_t0:
  %6 = load i32, i32* %var_0, align 4
  ret i32 %6
if_f0:
  %7 = load i32, i32* %var_1, align 4
  %8 = icmp eq i32 %7, 10
  br i1 %8, label %and_next_3, label %if_f2
and_next_3:
  %9 = load i32, i32* %var_0, align 4
  %10 = icmp eq i32 %9, 1
  br i1 %10, label %if_t2, label %if_f2
if_t2:
  %11 = load i32, i32* %var_0, align 4
  store i32 25, i32* %var_0, align 4
  br label %if_n2
if_f2:
  %12 = load i32, i32* %var_1, align 4
  %13 = icmp eq i32 %12, 10
  br i1 %13, label %and_next_5, label %if_f4
and_next_5:
  %14 = load i32, i32* %var_0, align 4
  %15 = sub i32 0, 5
  %16 = icmp eq i32 %14, %15
  br i1 %16, label %if_t4, label %if_f4
if_t4:
  %17 = load i32, i32* %var_0, align 4
  %18 = load i32, i32* %var_0, align 4
  %19 = add i32 %18, 15
  store i32 %19, i32* %var_0, align 4
  br label %if_n4
if_f4:
  %20 = load i32, i32* %var_0, align 4
  %21 = load i32, i32* %var_0, align 4
  %22 = sub i32 0, %21
  store i32 %22, i32* %var_0, align 4
  br label %if_n4
if_n4:
  br label %if_n2
if_n2:
  br label %if_n0
if_n0:
  %23 = load i32, i32* %var_0, align 4
  ret i32 %23
}

define i32 @main() {
entry:
  %0 = call i32 @ifElseIf()
  call void @putint(i32 %0)
  ret i32 0
}

declare void @putint(i32)

