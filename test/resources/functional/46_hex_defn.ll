; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @main() {
entry:
  %a_0 = alloca i32, align 4
  store i32 15, i32* %a_0, align 4
  %0 = load i32, i32* %a_0, align 4
  ret i32 %0
}

