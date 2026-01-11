; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @main() {
entry:
  %a_0 = alloca i32, align 4
  store i32 10, i32* %a_0, align 4
  %0 = load i32, i32* %a_0, align 4
  %1 = mul i32 %0, 2
  %2 = add i32 %1, 1
  ret i32 %2
}

