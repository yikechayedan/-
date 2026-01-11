; ModuleID = 'moudle'
source_filename = "moudle"

@a = global i32 10, align 4

define i32 @main() {
entry:
  %0 = load i32, i32* @a, align 4
  %1 = sdiv i32 %0, 5
  ret i32 %1
}

