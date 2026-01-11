; ModuleID = 'moudle'
source_filename = "moudle"

@g = global i32 0, align 4

define i32 @func(i32 %arg0) {
entry:
  %n_0 = alloca i32, align 4
  store i32 %arg0, i32* %n_0, align 4
  %0 = load i32, i32* @g, align 4
  %1 = load i32, i32* %n_0, align 4
  %2 = add i32 %0, %1
  store i32 %2, i32* @g, align 4
  %3 = load i32, i32* @g, align 4
  call void @putint(i32 %3)
  %4 = load i32, i32* @g, align 4
  ret i32 %4
}

declare void @putint(i32)

define i32 @main() {
entry:
  %i_1 = alloca i32, align 4
  %0 = call i32 @getint()
  store i32 %0, i32* %i_1, align 4
  %1 = load i32, i32* %i_1, align 4
  %2 = icmp sgt i32 %1, 10
  br i1 %2, label %and_next_1, label %if_f0
and_next_1:
  %3 = load i32, i32* %i_1, align 4
  %4 = call i32 @func(i32 %3)
  %5 = icmp ne i32 %4, 0
  br i1 %5, label %if_t0, label %if_f0
if_t0:
  store i32 1, i32* %i_1, align 4
  br label %if_n0
if_f0:
  store i32 0, i32* %i_1, align 4
  br label %if_n0
if_n0:
  %6 = call i32 @getint()
  store i32 %6, i32* %i_1, align 4
  %7 = load i32, i32* %i_1, align 4
  %8 = icmp sgt i32 %7, 11
  br i1 %8, label %and_next_3, label %if_f2
and_next_3:
  %9 = load i32, i32* %i_1, align 4
  %10 = call i32 @func(i32 %9)
  %11 = icmp ne i32 %10, 0
  br i1 %11, label %if_t2, label %if_f2
if_t2:
  store i32 1, i32* %i_1, align 4
  br label %if_n2
if_f2:
  store i32 0, i32* %i_1, align 4
  br label %if_n2
if_n2:
  %12 = call i32 @getint()
  store i32 %12, i32* %i_1, align 4
  %13 = load i32, i32* %i_1, align 4
  %14 = icmp sle i32 %13, 99
  br i1 %14, label %if_t4, label %or_next_5
or_next_5:
  %15 = load i32, i32* %i_1, align 4
  %16 = call i32 @func(i32 %15)
  %17 = icmp ne i32 %16, 0
  br i1 %17, label %if_t4, label %if_f4
if_t4:
  store i32 1, i32* %i_1, align 4
  br label %if_n4
if_f4:
  store i32 0, i32* %i_1, align 4
  br label %if_n4
if_n4:
  %18 = call i32 @getint()
  store i32 %18, i32* %i_1, align 4
  %19 = load i32, i32* %i_1, align 4
  %20 = icmp sle i32 %19, 100
  br i1 %20, label %if_t6, label %or_next_7
or_next_7:
  %21 = load i32, i32* %i_1, align 4
  %22 = call i32 @func(i32 %21)
  %23 = icmp ne i32 %22, 0
  br i1 %23, label %if_t6, label %if_f6
if_t6:
  store i32 1, i32* %i_1, align 4
  br label %if_n6
if_f6:
  store i32 0, i32* %i_1, align 4
  br label %if_n6
if_n6:
  %24 = call i32 @func(i32 99)
  %25 = icmp eq i32 %24, 0
  %26 = zext i1 %25 to i32
  %27 = icmp ne i32 %26, 0
  br i1 %27, label %and_next_9, label %if_f8
and_next_9:
  %28 = call i32 @func(i32 100)
  %29 = icmp ne i32 %28, 0
  br i1 %29, label %if_t8, label %if_f8
if_t8:
  store i32 1, i32* %i_1, align 4
  br label %if_n8
if_f8:
  store i32 0, i32* %i_1, align 4
  br label %if_n8
if_n8:
  ret i32 0
}

declare i32 @getint()

