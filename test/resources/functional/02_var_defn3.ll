; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @main() {
entry:
  %a_0 = alloca i32, align 4
  %b0_1 = alloca i32, align 4
  %_c_2 = alloca i32, align 4
  store i32 1, i32* %a_0, align 4
  store i32 2, i32* %b0_1, align 4
  store i32 3, i32* %_c_2, align 4
  %0 = load i32, i32* %b0_1, align 4
  %1 = load i32, i32* %_c_2, align 4
  %2 = add i32 %0, %1
  ret i32 %2
}

