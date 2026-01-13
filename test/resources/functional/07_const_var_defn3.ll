; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
entry:
  %const_0 = alloca i32, align 4
  store i32 10, i32* %const_0, align 4
  %const_1 = alloca i32, align 4
  store i32 5, i32* %const_1, align 4
  %0 = load i32, i32* %const_1, align 4
  ret i32 %0
}

