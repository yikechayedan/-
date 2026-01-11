; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @main() {
entry:
  %a = alloca i32, align 4
  store i32 10, i32* %a, align 4
  %0 = load i32, i32* %a, align 4
  %1 = sub i32 %0, 2
  ret i32 %1
}

