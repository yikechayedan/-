; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @main() {
entry:
  %0 = add i32 3, 5
  %1 = mul i32 %0, 7
  %2 = srem i32 5, 3
  %3 = mul i32 %2, 7
  %4 = sdiv i32 %3, 2
  %5 = add i32 %1, %4
  ret i32 %5
}

