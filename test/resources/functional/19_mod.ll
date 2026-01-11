; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @main() {
entry:
  %a_0 = alloca i32, align 4
  store i32 10, i32* %a_0, align 4
  %0 = load i32, i32* %a_0, align 4
  %1 = sdiv i32 %0, 3
  ret i32 %1
}

