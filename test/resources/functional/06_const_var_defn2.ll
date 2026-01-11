; ModuleID = 'moudle'
source_filename = "moudle"

@a = global i32 10, align 4
@b = global i32 5, align 4

define i32 @main() {
entry:
  %0 = load i32, i32* @b, align 4
  ret i32 %0
}

