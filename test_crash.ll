; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @func(i32 %arg0) {
entry:
  %p = alloca i32, align 4
  store i32 %arg0, i32* %p, align 4
  %0 = load i32, i32* %p, align 4
  ret i32 %0
}

define i32 @main() {
entry:
  %0 = call i32 @func(i32 10)
  ret i32 %0
}

