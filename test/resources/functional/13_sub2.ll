; ModuleID = 'moudle'
source_filename = "moudle"

@a = global i32 10, align 4

define i32 @main() {
entry:
  %b_0 = alloca i32, align 4
  store i32 2, i32* %b_0, align 4
  %0 = load i32, i32* %b_0, align 4
  %1 = load i32, i32* @a, align 4
  %2 = sub i32 %0, %1
  ret i32 %2
}

