; ModuleID = 'module'
source_filename = "module"

@a = global i32 zeroinitializer, align 4
@b = global i32 zeroinitializer, align 4

define i32 @main() {
entry:
  %0 = load i32, i32* @a, align 4
  %1 = call i32 @getint()
  store i32 %1, i32* @a, align 4
  %2 = load i32, i32* @b, align 4
  %3 = call i32 @getint()
  store i32 %3, i32* @b, align 4
  %var_0 = alloca i32, align 4
  %4 = load i32, i32* @a, align 4
  %5 = load i32, i32* @b, align 4
  %6 = icmp eq i32 %4, %5
  br i1 %6, label %and_next_1, label %if_f0
and_next_1:
  %7 = load i32, i32* @a, align 4
  %8 = icmp ne i32 %7, 3
  br i1 %8, label %if_t0, label %if_f0
if_t0:
  %9 = load i32, i32* %var_0, align 4
  store i32 1, i32* %var_0, align 4
  br label %if_n0
if_f0:
  %10 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  br label %if_n0
if_n0:
  %11 = load i32, i32* %var_0, align 4
  ret i32 %11
}

declare i32 @getint()

