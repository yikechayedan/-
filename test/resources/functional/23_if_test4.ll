; ModuleID = 'module'
source_filename = "module"

define i32 @if_ifElse_() {
entry:
  %var_0 = alloca i32, align 4
  %0 = load i32, i32* %var_0, align 4
  store i32 5, i32* %var_0, align 4
  %var_1 = alloca i32, align 4
  %1 = load i32, i32* %var_1, align 4
  store i32 10, i32* %var_1, align 4
  %2 = load i32, i32* %var_0, align 4
  %3 = icmp eq i32 %2, 5
  br i1 %3, label %if_t0, label %if_n0
if_t0:
  %4 = load i32, i32* %var_1, align 4
  %5 = icmp eq i32 %4, 10
  br i1 %5, label %if_t1, label %if_f1
if_t1:
  %6 = load i32, i32* %var_0, align 4
  store i32 25, i32* %var_0, align 4
  br label %if_n1
if_f1:
  %7 = load i32, i32* %var_0, align 4
  %8 = load i32, i32* %var_0, align 4
  %9 = add i32 %8, 15
  store i32 %9, i32* %var_0, align 4
  br label %if_n1
if_n1:
  br label %if_n0
if_n0:
  %10 = load i32, i32* %var_0, align 4
  ret i32 %10
}

define i32 @main() {
entry:
  %0 = call i32 @if_ifElse_()
  ret i32 %0
}

