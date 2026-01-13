; ModuleID = 'module'
source_filename = "module"

@g = global i32 0, align 4

define i32 @func(i32 %arg0) {
entry:
  %n_0 = alloca i32, align 4
  store i32 %arg0, i32* %n_0, align 4
  %0 = load i32, i32* @g, align 4
  %1 = load i32, i32* @g, align 4
  %2 = load i32, i32* %n_0, align 4
  %3 = add i32 %1, %2
  store i32 %3, i32* @g, align 4
  %4 = load i32, i32* @g, align 4
  call void @putint(i32 %4)
  %5 = load i32, i32* @g, align 4
  ret i32 %5
}

declare void @putint(i32)

define i32 @main() {
entry:
  %var_1 = alloca i32, align 4
  %0 = load i32, i32* %var_1, align 4
  %1 = call i32 @getint()
  store i32 %1, i32* %var_1, align 4
  %2 = load i32, i32* %var_1, align 4
  %3 = icmp sgt i32 %2, 10
  br i1 %3, label %and_next_1, label %if_f0
and_next_1:
  %4 = load i32, i32* %var_1, align 4
  %5 = call i32 @func(i32 %4)
  %6 = icmp ne i32 %5, 0
  br i1 %6, label %if_t0, label %if_f0
if_t0:
  %7 = load i32, i32* %var_1, align 4
  store i32 1, i32* %var_1, align 4
  br label %if_n0
if_f0:
  %8 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  br label %if_n0
if_n0:
  %9 = load i32, i32* %var_1, align 4
  %10 = call i32 @getint()
  store i32 %10, i32* %var_1, align 4
  %11 = load i32, i32* %var_1, align 4
  %12 = icmp sgt i32 %11, 11
  br i1 %12, label %and_next_3, label %if_f2
and_next_3:
  %13 = load i32, i32* %var_1, align 4
  %14 = call i32 @func(i32 %13)
  %15 = icmp ne i32 %14, 0
  br i1 %15, label %if_t2, label %if_f2
if_t2:
  %16 = load i32, i32* %var_1, align 4
  store i32 1, i32* %var_1, align 4
  br label %if_n2
if_f2:
  %17 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  br label %if_n2
if_n2:
  %18 = load i32, i32* %var_1, align 4
  %19 = call i32 @getint()
  store i32 %19, i32* %var_1, align 4
  %20 = load i32, i32* %var_1, align 4
  %21 = icmp sle i32 %20, 99
  br i1 %21, label %if_t4, label %or_next_5
or_next_5:
  %22 = load i32, i32* %var_1, align 4
  %23 = call i32 @func(i32 %22)
  %24 = icmp ne i32 %23, 0
  br i1 %24, label %if_t4, label %if_f4
if_t4:
  %25 = load i32, i32* %var_1, align 4
  store i32 1, i32* %var_1, align 4
  br label %if_n4
if_f4:
  %26 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  br label %if_n4
if_n4:
  %27 = load i32, i32* %var_1, align 4
  %28 = call i32 @getint()
  store i32 %28, i32* %var_1, align 4
  %29 = load i32, i32* %var_1, align 4
  %30 = icmp sle i32 %29, 100
  br i1 %30, label %if_t6, label %or_next_7
or_next_7:
  %31 = load i32, i32* %var_1, align 4
  %32 = call i32 @func(i32 %31)
  %33 = icmp ne i32 %32, 0
  br i1 %33, label %if_t6, label %if_f6
if_t6:
  %34 = load i32, i32* %var_1, align 4
  store i32 1, i32* %var_1, align 4
  br label %if_n6
if_f6:
  %35 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  br label %if_n6
if_n6:
  %36 = call i32 @func(i32 99)
  %37 = icmp eq i32 %36, 0
  %38 = zext i1 %37 to i32
  %39 = icmp ne i32 %38, 0
  br i1 %39, label %and_next_9, label %if_f8
and_next_9:
  %40 = call i32 @func(i32 100)
  %41 = icmp ne i32 %40, 0
  br i1 %41, label %if_t8, label %if_f8
if_t8:
  %42 = load i32, i32* %var_1, align 4
  store i32 1, i32* %var_1, align 4
  br label %if_n8
if_f8:
  %43 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  br label %if_n8
if_n8:
  ret i32 0
}

declare i32 @getint()

