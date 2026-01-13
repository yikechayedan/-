; ModuleID = 'module'
source_filename = "module"

define i32 @main() {
entry:
  %var_0 = alloca i32, align 4
  %var_1 = alloca i32, align 4
  %var_2 = alloca [10 x i32], align 4
  %0 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  %1 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  br label %w_c0
w_c0:
  %2 = load i32, i32* %var_0, align 4
  %3 = icmp slt i32 %2, 10
  br i1 %3, label %w_b0, label %w_n0
w_b0:
  %4 = load i32, i32* %var_0, align 4
  %5 = getelementptr [10 x i32], [10 x i32]* %var_2, i32 0, i32 %4
  %6 = load i32, i32* %5, align 4
  %7 = load i32, i32* %var_0, align 4
  %8 = add i32 %7, 1
  store i32 %8, i32* %5, align 4
  %9 = load i32, i32* %var_0, align 4
  %10 = load i32, i32* %var_0, align 4
  %11 = add i32 %10, 1
  store i32 %11, i32* %var_0, align 4
  br label %w_c0
w_n0:
  %var_3 = alloca i32, align 4
  %var_4 = alloca i32, align 4
  %var_5 = alloca i32, align 4
  %var_6 = alloca i32, align 4
  %var_7 = alloca i32, align 4
  %12 = load i32, i32* %var_7, align 4
  store i32 10, i32* %var_7, align 4
  %13 = load i32, i32* %var_3, align 4
  %14 = call i32 @getint()
  store i32 %14, i32* %var_3, align 4
  %15 = load i32, i32* %var_4, align 4
  %16 = load i32, i32* %var_7, align 4
  %17 = sub i32 %16, 1
  store i32 %17, i32* %var_4, align 4
  %18 = load i32, i32* %var_5, align 4
  store i32 0, i32* %var_5, align 4
  %19 = load i32, i32* %var_6, align 4
  %20 = load i32, i32* %var_4, align 4
  %21 = load i32, i32* %var_5, align 4
  %22 = add i32 %20, %21
  %23 = sdiv i32 %22, 2
  store i32 %23, i32* %var_6, align 4
  br label %w_c1
w_c1:
  %24 = load i32, i32* %var_6, align 4
  %25 = getelementptr [10 x i32], [10 x i32]* %var_2, i32 0, i32 %24
  %26 = load i32, i32* %25, align 4
  %27 = load i32, i32* %var_3, align 4
  %28 = icmp ne i32 %26, %27
  br i1 %28, label %and_next_2, label %w_n1
and_next_2:
  %29 = load i32, i32* %var_5, align 4
  %30 = load i32, i32* %var_4, align 4
  %31 = icmp slt i32 %29, %30
  br i1 %31, label %w_b1, label %w_n1
w_b1:
  %32 = load i32, i32* %var_6, align 4
  %33 = load i32, i32* %var_4, align 4
  %34 = load i32, i32* %var_5, align 4
  %35 = add i32 %33, %34
  %36 = sdiv i32 %35, 2
  store i32 %36, i32* %var_6, align 4
  %37 = load i32, i32* %var_3, align 4
  %38 = load i32, i32* %var_6, align 4
  %39 = getelementptr [10 x i32], [10 x i32]* %var_2, i32 0, i32 %38
  %40 = load i32, i32* %39, align 4
  %41 = icmp slt i32 %37, %40
  br i1 %41, label %if_t3, label %if_f3
if_t3:
  %42 = load i32, i32* %var_4, align 4
  %43 = load i32, i32* %var_6, align 4
  %44 = sub i32 %43, 1
  store i32 %44, i32* %var_4, align 4
  br label %if_n3
if_f3:
  %45 = load i32, i32* %var_5, align 4
  %46 = load i32, i32* %var_6, align 4
  %47 = add i32 %46, 1
  store i32 %47, i32* %var_5, align 4
  br label %if_n3
if_n3:
  br label %w_c1
w_n1:
  %48 = load i32, i32* %var_3, align 4
  %49 = load i32, i32* %var_6, align 4
  %50 = getelementptr [10 x i32], [10 x i32]* %var_2, i32 0, i32 %49
  %51 = load i32, i32* %50, align 4
  %52 = icmp eq i32 %48, %51
  br i1 %52, label %if_t4, label %if_f4
if_t4:
  %53 = load i32, i32* %var_3, align 4
  call void @putint(i32 %53)
  br label %if_n4
if_f4:
  %54 = load i32, i32* %var_3, align 4
  store i32 0, i32* %var_3, align 4
  %55 = load i32, i32* %var_3, align 4
  call void @putint(i32 %55)
  br label %if_n4
if_n4:
  %56 = load i32, i32* %var_3, align 4
  store i32 10, i32* %var_3, align 4
  %57 = load i32, i32* %var_3, align 4
  call void @putch(i32 %57)
  ret i32 0
}

declare i32 @getint()

declare void @putint(i32)

declare void @putch(i32)

