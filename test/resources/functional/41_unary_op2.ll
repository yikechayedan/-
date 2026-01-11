; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @main() {
entry:
  %a_0 = alloca i32, align 4
  %b_1 = alloca i32, align 4
  store i32 56, i32* %a_0, align 4
  store i32 4, i32* %b_1, align 4
  %0 = load i32, i32* %a_0, align 4
  %1 = sub i32 0, 4
  %2 = sub i32 %0, %1
  %3 = load i32, i32* %b_1, align 4
  %4 = add i32 %2, %3
  store i32 %4, i32* %a_0, align 4
  %5 = load i32, i32* %a_0, align 4
  %6 = icmp eq i32 %5, 0
  %7 = zext i1 %6 to i32
  %8 = icmp eq i32 %7, 0
  %9 = zext i1 %8 to i32
  %10 = icmp eq i32 %9, 0
  %11 = zext i1 %10 to i32
  %12 = sub i32 0, %11
  %13 = icmp ne i32 %12, 0
  br i1 %13, label %if_t0, label %if_f0
if_t0:
  %14 = sub i32 0, 1
  %15 = sub i32 0, %14
  %16 = sub i32 0, %15
  store i32 %16, i32* %a_0, align 4
  br label %if_n0
if_f0:
  %17 = load i32, i32* %b_1, align 4
  %18 = add i32 0, %17
  store i32 %18, i32* %a_0, align 4
  br label %if_n0
if_n0:
  %19 = load i32, i32* %a_0, align 4
  call void @putint(i32 %19)
  ret i32 0
}

declare void @putint(i32)

