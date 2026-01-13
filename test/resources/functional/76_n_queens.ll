; ModuleID = 'module'
source_filename = "module"

@ans = global [50 x i32] zeroinitializer, align 4
@sum = global i32 0, align 4
@n = global i32 zeroinitializer, align 4
@row = global [50 x i32] zeroinitializer, align 4
@line1 = global [50 x i32] zeroinitializer, align 4
@line2 = global [100 x i32] zeroinitializer, align 4

define void @printans() {
entry:
  %0 = load i32, i32* @sum, align 4
  %1 = load i32, i32* @sum, align 4
  %2 = add i32 %1, 1
  store i32 %2, i32* @sum, align 4
  %var_0 = alloca i32, align 4
  store i32 1, i32* %var_0, align 4
  br label %w_c0
w_c0:
  %3 = load i32, i32* %var_0, align 4
  %4 = load i32, i32* @n, align 4
  %5 = icmp sle i32 %3, %4
  br i1 %5, label %w_b0, label %w_n0
w_b0:
  %6 = load i32, i32* %var_0, align 4
  %7 = getelementptr [50 x i32], [50 x i32]* @ans, i32 0, i32 %6
  %8 = load i32, i32* %7, align 4
  call void @putint(i32 %8)
  %9 = load i32, i32* %var_0, align 4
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
  %12 = load i32, i32* %var_0, align 4
  %13 = load i32, i32* %var_0, align 4
  %14 = add i32 %13, 1
  store i32 %14, i32* %var_0, align 4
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
  %var_2 = alloca i32, align 4
  store i32 1, i32* %var_2, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %var_2, align 4
  %1 = load i32, i32* @n, align 4
  %2 = icmp sle i32 %0, %1
  br i1 %2, label %w_b0, label %w_n0
w_b0:
  %3 = load i32, i32* %var_2, align 4
  %4 = getelementptr [50 x i32], [50 x i32]* @row, i32 0, i32 %3
  %5 = load i32, i32* %4, align 4
  %6 = icmp ne i32 %5, 1
  br i1 %6, label %and_next_3, label %if_n1
and_next_3:
  %7 = load i32, i32* %step_1, align 4
  %8 = load i32, i32* %var_2, align 4
  %9 = add i32 %7, %8
  %10 = getelementptr [50 x i32], [50 x i32]* @line1, i32 0, i32 %9
  %11 = load i32, i32* %10, align 4
  %12 = icmp eq i32 %11, 0
  br i1 %12, label %and_next_2, label %if_n1
and_next_2:
  %13 = load i32, i32* @n, align 4
  %14 = load i32, i32* %step_1, align 4
  %15 = add i32 %13, %14
  %16 = load i32, i32* %var_2, align 4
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
  %25 = load i32, i32* %24, align 4
  %26 = load i32, i32* %var_2, align 4
  store i32 %26, i32* %24, align 4
  %27 = load i32, i32* %step_1, align 4
  %28 = load i32, i32* @n, align 4
  %29 = icmp eq i32 %27, %28
  br i1 %29, label %if_t4, label %if_n4
if_t4:
  call void @printans()
  br label %if_n4
if_n4:
  %30 = load i32, i32* %var_2, align 4
  %31 = getelementptr [50 x i32], [50 x i32]* @row, i32 0, i32 %30
  %32 = load i32, i32* %31, align 4
  store i32 1, i32* %31, align 4
  %33 = load i32, i32* %step_1, align 4
  %34 = load i32, i32* %var_2, align 4
  %35 = add i32 %33, %34
  %36 = getelementptr [50 x i32], [50 x i32]* @line1, i32 0, i32 %35
  %37 = load i32, i32* %36, align 4
  store i32 1, i32* %36, align 4
  %38 = load i32, i32* @n, align 4
  %39 = load i32, i32* %step_1, align 4
  %40 = add i32 %38, %39
  %41 = load i32, i32* %var_2, align 4
  %42 = sub i32 %40, %41
  %43 = getelementptr [100 x i32], [100 x i32]* @line2, i32 0, i32 %42
  %44 = load i32, i32* %43, align 4
  store i32 1, i32* %43, align 4
  %45 = load i32, i32* %step_1, align 4
  %46 = add i32 %45, 1
  call void @f(i32 %46)
  %47 = load i32, i32* %var_2, align 4
  %48 = getelementptr [50 x i32], [50 x i32]* @row, i32 0, i32 %47
  %49 = load i32, i32* %48, align 4
  store i32 0, i32* %48, align 4
  %50 = load i32, i32* %step_1, align 4
  %51 = load i32, i32* %var_2, align 4
  %52 = add i32 %50, %51
  %53 = getelementptr [50 x i32], [50 x i32]* @line1, i32 0, i32 %52
  %54 = load i32, i32* %53, align 4
  store i32 0, i32* %53, align 4
  %55 = load i32, i32* @n, align 4
  %56 = load i32, i32* %step_1, align 4
  %57 = add i32 %55, %56
  %58 = load i32, i32* %var_2, align 4
  %59 = sub i32 %57, %58
  %60 = getelementptr [100 x i32], [100 x i32]* @line2, i32 0, i32 %59
  %61 = load i32, i32* %60, align 4
  store i32 0, i32* %60, align 4
  br label %if_n1
if_n1:
  %62 = load i32, i32* %var_2, align 4
  %63 = load i32, i32* %var_2, align 4
  %64 = add i32 %63, 1
  store i32 %64, i32* %var_2, align 4
  br label %w_c0
w_n0:
  ret void
}

define i32 @main() {
entry:
  %var_3 = alloca i32, align 4
  %0 = call i32 @getint()
  store i32 %0, i32* %var_3, align 4
  br label %w_c0
w_c0:
  %1 = load i32, i32* %var_3, align 4
  %2 = icmp sgt i32 %1, 0
  br i1 %2, label %w_b0, label %w_n0
w_b0:
  %3 = load i32, i32* @n, align 4
  %4 = call i32 @getint()
  store i32 %4, i32* @n, align 4
  call void @f(i32 1)
  %5 = load i32, i32* %var_3, align 4
  %6 = load i32, i32* %var_3, align 4
  %7 = sub i32 %6, 1
  store i32 %7, i32* %var_3, align 4
  br label %w_c0
w_n0:
  %8 = load i32, i32* @sum, align 4
  ret i32 %8
}

declare i32 @getint()

