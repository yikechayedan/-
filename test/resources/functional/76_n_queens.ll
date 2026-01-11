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
  %i_0 = alloca i32, align 4
  store i32 1, i32* %i_0, align 4
  br label %w_c0
w_c0:
  %2 = load i32, i32* %i_0, align 4
  %3 = load i32, i32* @n, align 4
  %4 = icmp sle i32 %2, %3
  br i1 %4, label %w_b0, label %w_n0
w_b0:
  %5 = load i32, i32* %i_0, align 4
  %6 = getelementptr [50 x i32], [50 x i32]* @ans, i32 0, i32 %5
  %7 = load i32, i32* %6, align 4
  call void @putint(i32 %7)
  %8 = load i32, i32* %i_0, align 4
  %9 = load i32, i32* @n, align 4
  %10 = icmp eq i32 %8, %9
  br i1 %10, label %if_t1, label %if_f1
if_t1:
  call void @putch(i32 10)
  ret void
if_f1:
  call void @putch(i32 32)
  br label %if_n1
if_n1:
  %11 = load i32, i32* %i_0, align 4
  %12 = add i32 %11, 1
  store i32 %12, i32* %i_0, align 4
  br label %w_c0
w_n0:
  ret void
}

declare void @putint(i32)

declare void @putch(i32)

define void @f(i32 %arg0) {
entry:
  %step_1 = alloca i32, align 4
  store i32 %arg0, i32* %step_1, align 4
  %i_2 = alloca i32, align 4
  store i32 1, i32* %i_2, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %i_2, align 4
  %1 = load i32, i32* @n, align 4
  %2 = icmp sle i32 %0, %1
  br i1 %2, label %w_b0, label %w_n0
w_b0:
  %3 = load i32, i32* %i_2, align 4
  %4 = getelementptr [50 x i32], [50 x i32]* @row, i32 0, i32 %3
  %5 = load i32, i32* %4, align 4
  %6 = icmp ne i32 %5, 1
  br i1 %6, label %and_next_3, label %if_n1
and_next_3:
  %7 = load i32, i32* %step_1, align 4
  %8 = load i32, i32* %i_2, align 4
  %9 = add i32 %7, %8
  %10 = getelementptr [50 x i32], [50 x i32]* @line1, i32 0, i32 %9
  %11 = load i32, i32* %10, align 4
  %12 = icmp eq i32 %11, 0
  br i1 %12, label %and_next_2, label %if_n1
and_next_2:
  %13 = load i32, i32* @n, align 4
  %14 = load i32, i32* %step_1, align 4
  %15 = add i32 %13, %14
  %16 = load i32, i32* %i_2, align 4
  %17 = sub i32 %15, %16
  %18 = getelementptr [100 x i32], [100 x i32]* @line2, i32 0, i32 %17
  %19 = load i32, i32* %18, align 4
  %20 = icmp eq i32 %19, 0
  %21 = zext i1 %20 to i32
  %22 = icmp ne i32 %21, 0
  br i1 %22, label %if_t1, label %if_n1
if_t1:
  %23 = load i32, i32* %step_1, align 4
  %24 = getelementptr [50 x i32], [50 x i32]* @ans, i32 0, i32 %23
  %25 = load i32, i32* %i_2, align 4
  store i32 %25, i32* %24, align 4
  %26 = load i32, i32* %step_1, align 4
  %27 = load i32, i32* @n, align 4
  %28 = icmp eq i32 %26, %27
  br i1 %28, label %if_t4, label %if_n4
if_t4:
  call void @printans()
  br label %if_n4
if_n4:
  %29 = load i32, i32* %i_2, align 4
  %30 = getelementptr [50 x i32], [50 x i32]* @row, i32 0, i32 %29
  store i32 1, i32* %30, align 4
  %31 = load i32, i32* %step_1, align 4
  %32 = load i32, i32* %i_2, align 4
  %33 = add i32 %31, %32
  %34 = getelementptr [50 x i32], [50 x i32]* @line1, i32 0, i32 %33
  store i32 1, i32* %34, align 4
  %35 = load i32, i32* @n, align 4
  %36 = load i32, i32* %step_1, align 4
  %37 = add i32 %35, %36
  %38 = load i32, i32* %i_2, align 4
  %39 = sub i32 %37, %38
  %40 = getelementptr [100 x i32], [100 x i32]* @line2, i32 0, i32 %39
  store i32 1, i32* %40, align 4
  %41 = load i32, i32* %step_1, align 4
  %42 = add i32 %41, 1
  call void @f(i32 %42)
  %43 = load i32, i32* %i_2, align 4
  %44 = getelementptr [50 x i32], [50 x i32]* @row, i32 0, i32 %43
  store i32 0, i32* %44, align 4
  %45 = load i32, i32* %step_1, align 4
  %46 = load i32, i32* %i_2, align 4
  %47 = add i32 %45, %46
  %48 = getelementptr [50 x i32], [50 x i32]* @line1, i32 0, i32 %47
  store i32 0, i32* %48, align 4
  %49 = load i32, i32* @n, align 4
  %50 = load i32, i32* %step_1, align 4
  %51 = add i32 %49, %50
  %52 = load i32, i32* %i_2, align 4
  %53 = sub i32 %51, %52
  %54 = getelementptr [100 x i32], [100 x i32]* @line2, i32 0, i32 %53
  store i32 0, i32* %54, align 4
  br label %if_n1
if_n1:
  %55 = load i32, i32* %i_2, align 4
  %56 = add i32 %55, 1
  store i32 %56, i32* %i_2, align 4
  br label %w_c0
w_n0:
  ret void
}

define i32 @main() {
entry:
  %N_3 = alloca i32, align 4
  %0 = call i32 @getint()
  store i32 %0, i32* %N_3, align 4
  br label %w_c0
w_c0:
  %1 = load i32, i32* %N_3, align 4
  %2 = icmp sgt i32 %1, 0
  br i1 %2, label %w_b0, label %w_n0
w_b0:
  %3 = call i32 @getint()
  store i32 %3, i32* @n, align 4
  call void @f(i32 1)
  %4 = load i32, i32* %N_3, align 4
  %5 = sub i32 %4, 1
  store i32 %5, i32* %N_3, align 4
  br label %w_c0
w_n0:
  %6 = load i32, i32* @sum, align 4
  ret i32 %6
}

declare i32 @getint()

