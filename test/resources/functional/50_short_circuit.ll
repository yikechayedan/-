; ModuleID = 'moudle'
source_filename = "moudle"

@g = global i32 0, align 4

define i32 @func(i32 %arg0) {
entry:
  %n = alloca i32, align 4
  store i32 %arg0, i32* %n, align 4
  %0 = load i32, i32* @g, align 4
  %1 = load i32, i32* %n, align 4
  %2 = add i32 %0, %1
  store i32 %2, i32* @g, align 4
  %3 = load i32, i32* @g, align 4
  call void @putint(i32 %3)
  %5 = load i32, i32* @g, align 4
  ret i32 %5
}

declare void @putint(i32)

define i32 @main() {
entry:
  %i = alloca i32, align 4
  %0 = call i32 @getint()
  store i32 %0, i32* %i, align 4
  %1 = load i32, i32* %i, align 4
  %2 = icmp sgt i32 %1, 10
  %3 = load i32, i32* %i, align 4
  %4 = call i32 @func(i32 %3)
  %5 = icmp ne i32 %4, 0
  %6 = and i1 %2, %5
  br i1 %6, label %if_t0, label %if_f0
if_t0:
  store i32 1, i32* %i, align 4
  br label %if_n0
if_f0:
  store i32 0, i32* %i, align 4
  br label %if_n0
if_n0:
  %7 = call i32 @getint()
  store i32 %7, i32* %i, align 4
  %8 = load i32, i32* %i, align 4
  %9 = icmp sgt i32 %8, 11
  %10 = load i32, i32* %i, align 4
  %11 = call i32 @func(i32 %10)
  %12 = icmp ne i32 %11, 0
  %13 = and i1 %9, %12
  br i1 %13, label %if_t1, label %if_f1
if_t1:
  store i32 1, i32* %i, align 4
  br label %if_n1
if_f1:
  store i32 0, i32* %i, align 4
  br label %if_n1
if_n1:
  %14 = call i32 @getint()
  store i32 %14, i32* %i, align 4
  %15 = load i32, i32* %i, align 4
  %16 = icmp sle i32 %15, 99
  %17 = load i32, i32* %i, align 4
  %18 = call i32 @func(i32 %17)
  %19 = icmp ne i32 %18, 0
  %20 = or i1 %16, %19
  br i1 %20, label %if_t2, label %if_f2
if_t2:
  store i32 1, i32* %i, align 4
  br label %if_n2
if_f2:
  store i32 0, i32* %i, align 4
  br label %if_n2
if_n2:
  %21 = call i32 @getint()
  store i32 %21, i32* %i, align 4
  %22 = load i32, i32* %i, align 4
  %23 = icmp sle i32 %22, 100
  %24 = load i32, i32* %i, align 4
  %25 = call i32 @func(i32 %24)
  %26 = icmp ne i32 %25, 0
  %27 = or i1 %23, %26
  br i1 %27, label %if_t3, label %if_f3
if_t3:
  store i32 1, i32* %i, align 4
  br label %if_n3
if_f3:
  store i32 0, i32* %i, align 4
  br label %if_n3
if_n3:
  %28 = call i32 @func(i32 99)
  %29 = icmp eq i32 %28, 0
  %30 = zext i1 %29 to i32
  %31 = call i32 @func(i32 100)
  %32 = icmp ne i32 %30, 0
  %33 = icmp ne i32 %31, 0
  %34 = and i1 %32, %33
  br i1 %34, label %if_t4, label %if_f4
if_t4:
  store i32 1, i32* %i, align 4
  br label %if_n4
if_f4:
  store i32 0, i32* %i, align 4
  br label %if_n4
if_n4:
  ret i32 0
}

declare i32 @getint()

