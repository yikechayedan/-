; ModuleID = 'moudle'
source_filename = "moudle"

@a = global i32 zeroinitializer, align 4
@b = global i32 zeroinitializer, align 4

define i32 @main() {
entry:
  %0 = call i32 @getint()
  store i32 %0, i32* @a, align 4
  %1 = call i32 @getint()
  store i32 %1, i32* @b, align 4
  %c = alloca i32, align 4
  %2 = load i32, i32* @a, align 4
  %3 = load i32, i32* @b, align 4
  %4 = icmp eq i32 %2, %3
  %5 = load i32, i32* @a, align 4
  %6 = icmp ne i32 %5, 3
  %7 = and i1 %4, %6
  br i1 %7, label %if_t0, label %if_f0
if_t0:
  store i32 1, i32* %c, align 4
  br label %if_n0
if_f0:
  store i32 0, i32* %c, align 4
  br label %if_n0
if_n0:
  %8 = load i32, i32* %c, align 4
  ret i32 %8
}

declare i32 @getint()

