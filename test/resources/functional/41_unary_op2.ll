; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
entry:
  %var_0 = alloca i32, align 4
  %var_1 = alloca i32, align 4
  %0 = load i32, i32* %var_0, align 4
  store i32 56, i32* %var_0, align 4
  %1 = load i32, i32* %var_1, align 4
  store i32 4, i32* %var_1, align 4
  %2 = load i32, i32* %var_0, align 4
  %3 = load i32, i32* %var_0, align 4
  %4 = sub i32 0, 4
  %5 = sub i32 %3, %4
  %6 = load i32, i32* %var_1, align 4
  %7 = add i32 %5, %6
  store i32 %7, i32* %var_0, align 4
  %8 = load i32, i32* %var_0, align 4
  %9 = icmp eq i32 %8, 0
  %10 = zext i1 %9 to i32
  %11 = icmp eq i32 %10, 0
  %12 = zext i1 %11 to i32
  %13 = icmp eq i32 %12, 0
  %14 = zext i1 %13 to i32
  %15 = sub i32 0, %14
  %16 = icmp ne i32 %15, 0
  br i1 %16, label %if_t0, label %if_f0
if_t0:
  %17 = load i32, i32* %var_0, align 4
  %18 = sub i32 0, 1
  %19 = sub i32 0, %18
  %20 = sub i32 0, %19
  store i32 %20, i32* %var_0, align 4
  br label %if_n0
if_f0:
  %21 = load i32, i32* %var_0, align 4
  %22 = load i32, i32* %var_1, align 4
  %23 = add i32 0, %22
  store i32 %23, i32* %var_0, align 4
  br label %if_n0
if_n0:
  %24 = load i32, i32* %var_0, align 4
  call void @putint(i32 %24)
  ret i32 0
}

declare void @putint(i32)

