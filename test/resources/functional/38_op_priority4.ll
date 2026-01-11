; ModuleID = 'moudle'
source_filename = "moudle"

@a = global i32 zeroinitializer, align 4
@b = global i32 zeroinitializer, align 4
@c = global i32 zeroinitializer, align 4
@d = global i32 zeroinitializer, align 4
@e = global i32 zeroinitializer, align 4

define i32 @main() {
entry:
  %0 = call i32 @getint()
  store i32 %0, i32* @a, align 4
  %1 = call i32 @getint()
  store i32 %1, i32* @b, align 4
  %2 = call i32 @getint()
  store i32 %2, i32* @c, align 4
  %3 = call i32 @getint()
  store i32 %3, i32* @d, align 4
  %4 = call i32 @getint()
  store i32 %4, i32* @e, align 4
  %flag_0 = alloca i32, align 4
  store i32 0, i32* %flag_0, align 4
  %5 = load i32, i32* @a, align 4
  %6 = load i32, i32* @b, align 4
  %7 = load i32, i32* @c, align 4
  %8 = mul i32 %6, %7
  %9 = sub i32 %5, %8
  %10 = load i32, i32* @d, align 4
  %11 = load i32, i32* @a, align 4
  %12 = load i32, i32* @c, align 4
  %13 = sdiv i32 %11, %12
  %14 = sub i32 %10, %13
  %15 = icmp ne i32 %9, %14
  br i1 %15, label %if_t0, label %or_next_2
or_next_2:
  %16 = load i32, i32* @a, align 4
  %17 = load i32, i32* @b, align 4
  %18 = mul i32 %16, %17
  %19 = load i32, i32* @c, align 4
  %20 = sdiv i32 %18, %19
  %21 = load i32, i32* @e, align 4
  %22 = load i32, i32* @d, align 4
  %23 = add i32 %21, %22
  %24 = icmp eq i32 %20, %23
  br i1 %24, label %if_t0, label %or_next_1
or_next_1:
  %25 = load i32, i32* @a, align 4
  %26 = load i32, i32* @b, align 4
  %27 = add i32 %25, %26
  %28 = load i32, i32* @c, align 4
  %29 = add i32 %27, %28
  %30 = load i32, i32* @d, align 4
  %31 = load i32, i32* @e, align 4
  %32 = add i32 %30, %31
  %33 = icmp eq i32 %29, %32
  br i1 %33, label %if_t0, label %if_n0
if_t0:
  store i32 1, i32* %flag_0, align 4
  br label %if_n0
if_n0:
  %34 = load i32, i32* %flag_0, align 4
  ret i32 %34
}

declare i32 @getint()

