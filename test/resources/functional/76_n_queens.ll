; ModuleID = 'moudle'
source_filename = "moudle"

@ans = global [50 x i32] zeroinitializer, align 4
@sum = global i32 0, align 4
@n = global i32 zeroinitializer, align 4
@row = global [50 x i32] zeroinitializer, align 4
@line1 = global [50 x i32] zeroinitializer, align 4
@line2 = global [100 x i32] zeroinitializer, align 4

define void @printans() {
entry:
  %0 = load i32, i32* @sum, align 4
  %1 = add i32 %0, 1
  store i32 %1, i32* @sum, align 4
  %i = alloca i32, align 4
  store i32 1, i32* %i, align 4
  br label %w_c0
w_c0:
  %2 = load i32, i32* %i, align 4
  %3 = load i32, i32* @n, align 4
  %4 = icmp sle i32 %2, %3
  br i1 %4, label %w_b0, label %w_n0
w_b0:
  %5 = load i32, i32* %i, align 4
  %6 = getelementptr [50 x i32], [50 x i32]* @ans, i32 0, i32 %5
  %7 = load i32, i32* %6, align 4
  call void @putint(i32 %7)
  %9 = load i32, i32* %i, align 4
  %10 = load i32, i32* @n, align 4
  %11 = icmp eq i32 %9, %10
  br i1 %11, label %if_t1, label %if_f1
if_t1:
  call void @putch(i32 10)
  ret void
if_f1:
  call void @putch(i32 32)
  br label %if_n1
if_n1:
  %14 = load i32, i32* %i, align 4
  %15 = add i32 %14, 1
  store i32 %15, i32* %i, align 4
  br label %w_c0
w_n0:
  ret void
}

declare void @putint(i32)

declare void @putch(i32)

define void @f(i32 %arg0) {
entry:
  %step = alloca i32, align 4
  store i32 %arg0, i32* %step, align 4
  %i = alloca i32, align 4
  store i32 1, i32* %i, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %i, align 4
  %1 = load i32, i32* @n, align 4
  %2 = icmp sle i32 %0, %1
  br i1 %2, label %w_b0, label %w_n0
w_b0:
  %3 = load i32, i32* %i, align 4
  %4 = getelementptr [50 x i32], [50 x i32]* @row, i32 0, i32 %3
  %5 = load i32, i32* %4, align 4
  %6 = icmp ne i32 %5, 1
  %7 = load i32, i32* %step, align 4
  %8 = load i32, i32* %i, align 4
  %9 = add i32 %7, %8
  %10 = getelementptr [50 x i32], [50 x i32]* @line1, i32 0, i32 %9
  %11 = load i32, i32* %10, align 4
  %12 = icmp eq i32 %11, 0
  %13 = and i1 %6, %12
  %14 = load i32, i32* @n, align 4
  %15 = load i32, i32* %step, align 4
  %16 = add i32 %14, %15
  %17 = load i32, i32* %i, align 4
  %18 = sub i32 %16, %17
  %19 = getelementptr [100 x i32], [100 x i32]* @line2, i32 0, i32 %18
  %20 = load i32, i32* %19, align 4
  %21 = icmp eq i32 %20, 0
  %22 = zext i1 %21 to i32
  %23 = icmp ne i32 %22, 0
  %24 = and i1 %13, %23
  br i1 %24, label %if_t1, label %if_n1
if_t1:
  %25 = load i32, i32* %step, align 4
  %26 = getelementptr [50 x i32], [50 x i32]* @ans, i32 0, i32 %25
  %27 = load i32, i32* %i, align 4
  store i32 %27, i32* %26, align 4
  %28 = load i32, i32* %step, align 4
  %29 = load i32, i32* @n, align 4
  %30 = icmp eq i32 %28, %29
  br i1 %30, label %if_t2, label %if_n2
if_t2:
  call void @printans()
  br label %if_n2
if_n2:
  %32 = load i32, i32* %i, align 4
  %33 = getelementptr [50 x i32], [50 x i32]* @row, i32 0, i32 %32
  store i32 1, i32* %33, align 4
  %34 = load i32, i32* %step, align 4
  %35 = load i32, i32* %i, align 4
  %36 = add i32 %34, %35
  %37 = getelementptr [50 x i32], [50 x i32]* @line1, i32 0, i32 %36
  store i32 1, i32* %37, align 4
  %38 = load i32, i32* @n, align 4
  %39 = load i32, i32* %step, align 4
  %40 = add i32 %38, %39
  %41 = load i32, i32* %i, align 4
  %42 = sub i32 %40, %41
  %43 = getelementptr [100 x i32], [100 x i32]* @line2, i32 0, i32 %42
  store i32 1, i32* %43, align 4
  %44 = load i32, i32* %step, align 4
  %45 = add i32 %44, 1
  call void @f(i32 %45)
  %47 = load i32, i32* %i, align 4
  %48 = getelementptr [50 x i32], [50 x i32]* @row, i32 0, i32 %47
  store i32 0, i32* %48, align 4
  %49 = load i32, i32* %step, align 4
  %50 = load i32, i32* %i, align 4
  %51 = add i32 %49, %50
  %52 = getelementptr [50 x i32], [50 x i32]* @line1, i32 0, i32 %51
  store i32 0, i32* %52, align 4
  %53 = load i32, i32* @n, align 4
  %54 = load i32, i32* %step, align 4
  %55 = add i32 %53, %54
  %56 = load i32, i32* %i, align 4
  %57 = sub i32 %55, %56
  %58 = getelementptr [100 x i32], [100 x i32]* @line2, i32 0, i32 %57
  store i32 0, i32* %58, align 4
  br label %if_n1
if_n1:
  %59 = load i32, i32* %i, align 4
  %60 = add i32 %59, 1
  store i32 %60, i32* %i, align 4
  br label %w_c0
w_n0:
  ret void
}

define i32 @main() {
entry:
  %N = alloca i32, align 4
  %0 = call i32 @getint()
  store i32 %0, i32* %N, align 4
  br label %w_c0
w_c0:
  %1 = load i32, i32* %N, align 4
  %2 = icmp sgt i32 %1, 0
  br i1 %2, label %w_b0, label %w_n0
w_b0:
  %3 = call i32 @getint()
  store i32 %3, i32* @n, align 4
  call void @f(i32 1)
  %5 = load i32, i32* %N, align 4
  %6 = sub i32 %5, 1
  store i32 %6, i32* %N, align 4
  br label %w_c0
w_n0:
  %7 = load i32, i32* @sum, align 4
  ret i32 %7
}

declare i32 @getint()

