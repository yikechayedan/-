; ModuleID = 'moudle'
source_filename = "moudle"

@a = global i32 zeroinitializer, align 4

define i32 @func(i32 %arg0) {
entry:
  %p_0 = alloca i32, align 4
  store i32 %arg0, i32* %p_0, align 4
  %0 = load i32, i32* %p_0, align 4
  %1 = sub i32 %0, 1
  store i32 %1, i32* %p_0, align 4
  %2 = load i32, i32* %p_0, align 4
  ret i32 %2
}

define i32 @main() {
entry:
  %b_1 = alloca i32, align 4
  store i32 10, i32* @a, align 4
  %0 = load i32, i32* @a, align 4
  %1 = call i32 @func(i32 %0)
  store i32 %1, i32* %b_1, align 4
  %2 = load i32, i32* %b_1, align 4
  ret i32 %2
}

