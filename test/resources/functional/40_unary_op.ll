; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
entry:
  %var_0 = alloca i32, align 4
  %0 = load i32, i32* %var_0, align 4
  store i32 10, i32* %var_0, align 4
  %1 = load i32, i32* %var_0, align 4
  %2 = icmp eq i32 %1, 0
  %3 = zext i1 %2 to i32
  %4 = icmp eq i32 %3, 0
  %5 = zext i1 %4 to i32
  %6 = icmp eq i32 %5, 0
  %7 = zext i1 %6 to i32
  %8 = sub i32 0, %7
  %9 = icmp ne i32 %8, 0
  br i1 %9, label %if_t0, label %if_f0
if_t0:
  %10 = load i32, i32* %var_0, align 4
  %11 = sub i32 0, 1
  %12 = sub i32 0, %11
  %13 = sub i32 0, %12
  store i32 %13, i32* %var_0, align 4
  br label %if_n0
if_f0:
  %14 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  br label %if_n0
if_n0:
  %15 = load i32, i32* %var_0, align 4
  ret i32 %15
}

