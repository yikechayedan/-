; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @main() {
entry:
  %a_0 = alloca i32, align 4
  %b_1 = alloca i32, align 4
  %c_2 = alloca i32, align 4
  %d_3 = alloca i32, align 4
  store i32 10, i32* %a_0, align 4
  store i32 4, i32* %b_1, align 4
  store i32 2, i32* %c_2, align 4
  store i32 2, i32* %d_3, align 4
  %0 = load i32, i32* %c_2, align 4
  %1 = load i32, i32* %a_0, align 4
  %2 = add i32 %0, %1
  %3 = load i32, i32* %b_1, align 4
  %4 = load i32, i32* %d_3, align 4
  %5 = sub i32 %3, %4
  %6 = mul i32 %2, %5
  ret i32 %6
}

