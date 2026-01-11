; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @main() {
entry:
  %a = alloca i32, align 4
  %b = alloca i32, align 4
  %c = alloca i32, align 4
  %d = alloca i32, align 4
  store i32 10, i32* %a, align 4
  store i32 4, i32* %b, align 4
  store i32 2, i32* %c, align 4
  store i32 2, i32* %d, align 4
  %0 = load i32, i32* %c, align 4
  %1 = load i32, i32* %a, align 4
  %2 = add i32 %0, %1
  %3 = load i32, i32* %b, align 4
  %4 = load i32, i32* %d, align 4
  %5 = sub i32 %3, %4
  %6 = mul i32 %2, %5
  ret i32 %6
}

