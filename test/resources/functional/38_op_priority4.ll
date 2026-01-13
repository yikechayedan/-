; ModuleID = 'module'
source_filename = "module"

@a = global i32 zeroinitializer, align 4
@b = global i32 zeroinitializer, align 4
@c = global i32 zeroinitializer, align 4
@d = global i32 zeroinitializer, align 4
@e = global i32 zeroinitializer, align 4

define i32 @main() {
entry:
  %0 = load i32, i32* @a, align 4
  %1 = call i32 @getint()
  store i32 %1, i32* @a, align 4
  %2 = load i32, i32* @b, align 4
  %3 = call i32 @getint()
  store i32 %3, i32* @b, align 4
  %4 = load i32, i32* @c, align 4
  %5 = call i32 @getint()
  store i32 %5, i32* @c, align 4
  %6 = load i32, i32* @d, align 4
  %7 = call i32 @getint()
  store i32 %7, i32* @d, align 4
  %8 = load i32, i32* @e, align 4
  %9 = call i32 @getint()
  store i32 %9, i32* @e, align 4
  %var_0 = alloca i32, align 4
  store i32 0, i32* %var_0, align 4
  %10 = load i32, i32* @a, align 4
  %11 = load i32, i32* @b, align 4
  %12 = load i32, i32* @c, align 4
  %13 = mul i32 %11, %12
  %14 = sub i32 %10, %13
  %15 = load i32, i32* @d, align 4
  %16 = load i32, i32* @a, align 4
  %17 = load i32, i32* @c, align 4
  %18 = sdiv i32 %16, %17
  %19 = sub i32 %15, %18
  %20 = icmp ne i32 %14, %19
  br i1 %20, label %if_t0, label %or_next_2
or_next_2:
  %21 = load i32, i32* @a, align 4
  %22 = load i32, i32* @b, align 4
  %23 = mul i32 %21, %22
  %24 = load i32, i32* @c, align 4
  %25 = sdiv i32 %23, %24
  %26 = load i32, i32* @e, align 4
  %27 = load i32, i32* @d, align 4
  %28 = add i32 %26, %27
  %29 = icmp eq i32 %25, %28
  br i1 %29, label %if_t0, label %or_next_1
or_next_1:
  %30 = load i32, i32* @a, align 4
  %31 = load i32, i32* @b, align 4
  %32 = add i32 %30, %31
  %33 = load i32, i32* @c, align 4
  %34 = add i32 %32, %33
  %35 = load i32, i32* @d, align 4
  %36 = load i32, i32* @e, align 4
  %37 = add i32 %35, %36
  %38 = icmp eq i32 %34, %37
  br i1 %38, label %if_t0, label %if_n0
if_t0:
  %39 = load i32, i32* %var_0, align 4
  store i32 1, i32* %var_0, align 4
  br label %if_n0
if_n0:
  %40 = load i32, i32* %var_0, align 4
  ret i32 %40
}

declare i32 @getint()

