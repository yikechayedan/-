; ModuleID = 'moudle'
source_filename = "moudle"

@a = global [5 x i32] [i32 0, i32 1, i32 2, i32 3, i32 4], align 4

define i32 @main() {
entry:
  %0 = getelementptr [5 x i32], [5 x i32]* @a, i32 0, i32 4
  %1 = load i32, i32* %0, align 4
  ret i32 %1
}

