; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @main() {
entry:
  %0 = mul i32 9, 3
  %1 = add i32 4, %0
  ret i32 %1
}

