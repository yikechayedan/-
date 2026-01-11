; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @main() {
entry:
  %a_0 = alloca i32, align 4
  %b_1 = alloca i32, align 4
  store i32 15, i32* %a_0, align 4
  store i32 12, i32* %b_1, align 4
  %0 = load i32, i32* %a_0, align 4
  %1 = load i32, i32* %b_1, align 4
  %2 = add i32 %0, %1
  %3 = add i32 %2, 61
  ret i32 %3
}

