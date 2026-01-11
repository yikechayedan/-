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
  %c_0 = alloca i32, align 4
  %2 = load i32, i32* @a, align 4
  %3 = load i32, i32* @b, align 4
  %4 = icmp eq i32 %2, %3
  br i1 %4, label %and_next_1, label %if_f0
and_next_1:
  %5 = load i32, i32* @a, align 4
  %6 = icmp ne i32 %5, 3
  br i1 %6, label %if_t0, label %if_f0
if_t0:
  store i32 1, i32* %c_0, align 4
  br label %if_n0
if_f0:
  store i32 0, i32* %c_0, align 4
  br label %if_n0
if_n0:
  %7 = load i32, i32* %c_0, align 4
  ret i32 %7
}

declare i32 @getint()

