; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @main() {
entry:
  %a_0 = alloca i32, align 4
  store i32 10, i32* %a_0, align 4
  %0 = load i32, i32* %a_0, align 4
  %1 = icmp eq i32 %0, 0
  %2 = zext i1 %1 to i32
  %3 = icmp eq i32 %2, 0
  %4 = zext i1 %3 to i32
  %5 = icmp eq i32 %4, 0
  %6 = zext i1 %5 to i32
  %7 = sub i32 0, %6
  %8 = icmp ne i32 %7, 0
  br i1 %8, label %if_t0, label %if_f0
if_t0:
  %9 = sub i32 0, 1
  %10 = sub i32 0, %9
  %11 = sub i32 0, %10
  store i32 %11, i32* %a_0, align 4
  br label %if_n0
if_f0:
  store i32 0, i32* %a_0, align 4
  br label %if_n0
if_n0:
  %12 = load i32, i32* %a_0, align 4
  ret i32 %12
}

