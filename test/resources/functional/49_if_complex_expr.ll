; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @main() {
entry:
  %a_0 = alloca i32, align 4
  %b_1 = alloca i32, align 4
  %c_2 = alloca i32, align 4
  %d_3 = alloca i32, align 4
  %result_4 = alloca i32, align 4
  store i32 5, i32* %a_0, align 4
  store i32 5, i32* %b_1, align 4
  store i32 1, i32* %c_2, align 4
  %0 = sub i32 0, 2
  store i32 %0, i32* %d_3, align 4
  store i32 2, i32* %result_4, align 4
  %1 = load i32, i32* %d_3, align 4
  %2 = mul i32 %1, 1
  %3 = sdiv i32 %2, 2
  %4 = icmp slt i32 %3, 0
  br i1 %4, label %if_t0, label %or_next_1
or_next_1:
  %5 = load i32, i32* %a_0, align 4
  %6 = load i32, i32* %b_1, align 4
  %7 = sub i32 %5, %6
  %8 = icmp ne i32 %7, 0
  br i1 %8, label %and_next_2, label %if_n0
and_next_2:
  %9 = load i32, i32* %c_2, align 4
  %10 = add i32 %9, 3
  %11 = srem i32 %10, 2
  %12 = icmp ne i32 %11, 0
  br i1 %12, label %if_t0, label %if_n0
if_t0:
  %13 = load i32, i32* %result_4, align 4
  call void @putint(i32 %13)
  br label %if_n0
if_n0:
  %14 = load i32, i32* %d_3, align 4
  %15 = srem i32 %14, 2
  %16 = add i32 %15, 67
  %17 = icmp slt i32 %16, 0
  br i1 %17, label %if_t3, label %or_next_4
or_next_4:
  %18 = load i32, i32* %a_0, align 4
  %19 = load i32, i32* %b_1, align 4
  %20 = sub i32 %18, %19
  %21 = icmp ne i32 %20, 0
  br i1 %21, label %and_next_5, label %if_n3
and_next_5:
  %22 = load i32, i32* %c_2, align 4
  %23 = add i32 %22, 2
  %24 = srem i32 %23, 2
  %25 = icmp ne i32 %24, 0
  br i1 %25, label %if_t3, label %if_n3
if_t3:
  store i32 4, i32* %result_4, align 4
  %26 = load i32, i32* %result_4, align 4
  call void @putint(i32 %26)
  br label %if_n3
if_n3:
  ret i32 0
}

declare void @putint(i32)

