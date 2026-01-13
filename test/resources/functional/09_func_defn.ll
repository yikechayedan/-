; ModuleID = 'module'
source_filename = "module"

@a = global i32 zeroinitializer, align 4

define i32 @func(i32 %arg0) {
entry:
  %p_0 = alloca i32, align 4
  store i32 %arg0, i32* %p_0, align 4
  %0 = load i32, i32* %p_0, align 4
  %1 = load i32, i32* %p_0, align 4
  %2 = sub i32 %1, 1
  store i32 %2, i32* %p_0, align 4
  %3 = load i32, i32* %p_0, align 4
  ret i32 %3
}

define i32 @main() {
entry:
  %var_1 = alloca i32, align 4
  %0 = load i32, i32* @a, align 4
  store i32 10, i32* @a, align 4
  %1 = load i32, i32* %var_1, align 4
  %2 = load i32, i32* @a, align 4
  %3 = call i32 @func(i32 %2)
  store i32 %3, i32* %var_1, align 4
  %4 = load i32, i32* %var_1, align 4
  ret i32 %4
}

