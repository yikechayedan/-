; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @main() {
entry:
  %a_0 = alloca i32, align 4
  %b_1 = alloca i32, align 4
  store i32 10, i32* %a_0, align 4
  %0 = sub i32 0, 1
  store i32 %0, i32* %b_1, align 4
  %1 = load i32, i32* %a_0, align 4
  %2 = load i32, i32* %b_1, align 4
  %3 = add i32 %1, %2
  ret i32 %3
}

