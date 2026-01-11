; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @main() {
entry:
  %a = alloca i32, align 4
  %b0 = alloca i32, align 4
  %_c = alloca i32, align 4
  store i32 1, i32* %a, align 4
  store i32 2, i32* %b0, align 4
  store i32 3, i32* %_c, align 4
  %0 = load i32, i32* %b0, align 4
  %1 = load i32, i32* %_c, align 4
  %2 = add i32 %0, %1
  ret i32 %2
}

