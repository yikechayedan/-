; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @main() {
entry:
  %a_0 = alloca i32, align 4
  store i32 2, i32* %a_0, align 4
  %b_1 = alloca i32, align 4
  store i32 10, i32* %b_1, align 4
  %c_2 = alloca i32, align 4
  %0 = load i32, i32* %a_0, align 4
  %1 = load i32, i32* %b_1, align 4
  %2 = icmp slt i32 %0, %1
  br i1 %2, label %if_t0, label %if_f0
if_t0:
  store i32 30, i32* %c_2, align 4
  br label %if_n0
if_f0:
  %3 = load i32, i32* %a_0, align 4
  %4 = load i32, i32* %b_1, align 4
  %5 = sub i32 %3, %4
  %6 = mul i32 %5, 10
  %7 = add i32 %6, 30
  store i32 %7, i32* %c_2, align 4
  br label %if_n0
if_n0:
  %8 = load i32, i32* %c_2, align 4
  %9 = icmp sgt i32 %8, 1000
  br i1 %9, label %if_t1, label %if_n1
if_t1:
  store i32 1000, i32* %c_2, align 4
  br label %if_n1
if_n1:
  %10 = load i32, i32* %c_2, align 4
  ret i32 %10
}

