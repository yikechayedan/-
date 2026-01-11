; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @defn() {
entry:
  ret i32 4
}

define i32 @main() {
entry:
  %a_0 = alloca i32, align 4
  %0 = call i32 @defn()
  store i32 %0, i32* %a_0, align 4
  %1 = load i32, i32* %a_0, align 4
  ret i32 %1
}

