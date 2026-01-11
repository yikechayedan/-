; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @main() {
entry:
  %a = alloca i32, align 4
  %b = alloca i32, align 4
  store i32 10, i32* %a, align 4
  store i32 30, i32* %b, align 4
  %0 = load i32, i32* %a, align 4
  %1 = sub i32 0, 5
  %2 = sub i32 %0, %1
  %3 = load i32, i32* %b, align 4
  %4 = add i32 %2, %3
  %5 = sub i32 0, 5
  %6 = add i32 %4, %5
  ret i32 %6
}

