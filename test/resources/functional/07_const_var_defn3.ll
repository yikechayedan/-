; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @main() {
entry:
  %a_0 = alloca i32, align 4
  store i32 10, i32* %a_0, align 4
  %b_1 = alloca i32, align 4
  store i32 5, i32* %b_1, align 4
  %0 = load i32, i32* %b_1, align 4
  ret i32 %0
}

