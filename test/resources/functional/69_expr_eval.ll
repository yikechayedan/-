; ModuleID = 'moudle'
source_filename = "moudle"

@TOKEN_NUM = global i32 0, align 4
@TOKEN_OTHER = global i32 1, align 4
@last_char = global i32 32, align 4
@num = global i32 zeroinitializer, align 4
@other = global i32 zeroinitializer, align 4
@cur_token = global i32 zeroinitializer, align 4

define i32 @next_char() {
entry:
  %0 = call i32 @getch()
  store i32 %0, i32* @last_char, align 4
  %1 = load i32, i32* @last_char, align 4
  ret i32 %1
}

declare i32 @getch()

define i32 @is_space(i32 %arg0) {
entry:
  %c = alloca i32, align 4
  store i32 %arg0, i32* %c, align 4
  %0 = load i32, i32* %c, align 4
  %1 = icmp eq i32 %0, 32
  %2 = load i32, i32* %c, align 4
  %3 = icmp eq i32 %2, 10
  %4 = or i1 %1, %3
  br i1 %4, label %if_t0, label %if_f0
if_t0:
  ret i32 1
if_f0:
  ret i32 0
if_n0:
  ret i32 0
}

define i32 @is_num(i32 %arg0) {
entry:
  %c = alloca i32, align 4
  store i32 %arg0, i32* %c, align 4
  %0 = load i32, i32* %c, align 4
  %1 = icmp sge i32 %0, 48
  %2 = load i32, i32* %c, align 4
  %3 = icmp sle i32 %2, 57
  %4 = and i1 %1, %3
  br i1 %4, label %if_t0, label %if_f0
if_t0:
  ret i32 1
if_f0:
  ret i32 0
if_n0:
  ret i32 0
}

define i32 @next_token() {
entry:
  br label %w_c0
w_c0:
  %0 = load i32, i32* @last_char, align 4
  %1 = call i32 @is_space(i32 %0)
  %2 = icmp ne i32 %1, 0
  br i1 %2, label %w_b0, label %w_n0
w_b0:
  %3 = call i32 @next_char()
  br label %w_c0
w_n0:
  %4 = load i32, i32* @last_char, align 4
  %5 = call i32 @is_num(i32 %4)
  %6 = icmp ne i32 %5, 0
  br i1 %6, label %if_t1, label %if_f1
if_t1:
  %7 = load i32, i32* @last_char, align 4
  %8 = sub i32 %7, 48
  store i32 %8, i32* @num, align 4
  br label %w_c2
w_c2:
  %9 = call i32 @next_char()
  %10 = call i32 @is_num(i32 %9)
  %11 = icmp ne i32 %10, 0
  br i1 %11, label %w_b2, label %w_n2
w_b2:
  %12 = load i32, i32* @num, align 4
  %13 = mul i32 %12, 10
  %14 = load i32, i32* @last_char, align 4
  %15 = add i32 %13, %14
  %16 = sub i32 %15, 48
  store i32 %16, i32* @num, align 4
  br label %w_c2
w_n2:
  %17 = load i32, i32* @TOKEN_NUM, align 4
  store i32 %17, i32* @cur_token, align 4
  br label %if_n1
if_f1:
  %18 = load i32, i32* @last_char, align 4
  store i32 %18, i32* @other, align 4
  %19 = call i32 @next_char()
  %20 = load i32, i32* @TOKEN_OTHER, align 4
  store i32 %20, i32* @cur_token, align 4
  br label %if_n1
if_n1:
  %21 = load i32, i32* @cur_token, align 4
  ret i32 %21
}

define i32 @panic() {
entry:
  call void @putch(i32 112)
  call void @putch(i32 97)
  call void @putch(i32 110)
  call void @putch(i32 105)
  call void @putch(i32 99)
  call void @putch(i32 33)
  call void @putch(i32 10)
  %7 = sub i32 0, 1
  ret i32 %7
}

declare void @putch(i32)

define i32 @get_op_prec(i32 %arg0) {
entry:
  %op = alloca i32, align 4
  store i32 %arg0, i32* %op, align 4
  %0 = load i32, i32* %op, align 4
  %1 = icmp eq i32 %0, 43
  %2 = load i32, i32* %op, align 4
  %3 = icmp eq i32 %2, 45
  %4 = or i1 %1, %3
  br i1 %4, label %if_t0, label %if_n0
if_t0:
  ret i32 10
if_n0:
  %5 = load i32, i32* %op, align 4
  %6 = icmp eq i32 %5, 42
  %7 = load i32, i32* %op, align 4
  %8 = icmp eq i32 %7, 47
  %9 = or i1 %6, %8
  %10 = load i32, i32* %op, align 4
  %11 = icmp eq i32 %10, 37
  %12 = or i1 %9, %11
  br i1 %12, label %if_t1, label %if_n1
if_t1:
  ret i32 20
if_n1:
  ret i32 0
}

define void @stack_push(i32* %arg0, i32 %arg1) {
entry:
  %s = alloca i32*, align 4
  store i32* %arg0, i32** %s, align 4
  %v = alloca i32, align 4
  store i32 %arg1, i32* %v, align 4
  %0 = getelementptr i32*, i32** %s, i32 0
  %1 = getelementptr i32*, i32** %s, i32 0
  %2 = load i32*, i32** %1, align 4
  %3 = add i32* %2, 1
  store i32* %3, i32** %0, align 4
  %4 = getelementptr i32*, i32** %s, i32 0
  %5 = load i32*, i32** %4, align 4
  %6 = getelementptr i32*, i32** %s, i32* %5
  %7 = load i32, i32* %v, align 4
  store i32 %7, i32** %6, align 4
  ret void
}

define i32 @stack_pop(i32* %arg0) {
entry:
  %s = alloca i32*, align 4
  store i32* %arg0, i32** %s, align 4
  %last = alloca i32, align 4
  %0 = getelementptr i32*, i32** %s, i32 0
  %1 = load i32*, i32** %0, align 4
  %2 = getelementptr i32*, i32** %s, i32* %1
  %3 = load i32*, i32** %2, align 4
  store i32* %3, i32* %last, align 4
  %4 = getelementptr i32*, i32** %s, i32 0
  %5 = getelementptr i32*, i32** %s, i32 0
  %6 = load i32*, i32** %5, align 4
  %7 = sub i32* %6, 1
  store i32* %7, i32** %4, align 4
  %8 = load i32, i32* %last, align 4
  ret i32 %8
}

define i32 @stack_peek(i32* %arg0) {
entry:
  %s = alloca i32*, align 4
  store i32* %arg0, i32** %s, align 4
  %0 = getelementptr i32*, i32** %s, i32 0
  %1 = load i32*, i32** %0, align 4
  %2 = getelementptr i32*, i32** %s, i32* %1
  %3 = load i32*, i32** %2, align 4
  ret i32* %3
}

define i32 @stack_size(i32* %arg0) {
entry:
  %s = alloca i32*, align 4
  store i32* %arg0, i32** %s, align 4
  %0 = getelementptr i32*, i32** %s, i32 0
  %1 = load i32*, i32** %0, align 4
  ret i32* %1
}

define i32 @eval_op(i32 %arg0, i32 %arg1, i32 %arg2) {
entry:
  %op = alloca i32, align 4
  store i32 %arg0, i32* %op, align 4
  %lhs = alloca i32, align 4
  store i32 %arg1, i32* %lhs, align 4
  %rhs = alloca i32, align 4
  store i32 %arg2, i32* %rhs, align 4
  %0 = load i32, i32* %op, align 4
  %1 = icmp eq i32 %0, 43
  br i1 %1, label %if_t0, label %if_n0
if_t0:
  %2 = load i32, i32* %lhs, align 4
  %3 = load i32, i32* %rhs, align 4
  %4 = add i32 %2, %3
  ret i32 %4
if_n0:
  %5 = load i32, i32* %op, align 4
  %6 = icmp eq i32 %5, 45
  br i1 %6, label %if_t1, label %if_n1
if_t1:
  %7 = load i32, i32* %lhs, align 4
  %8 = load i32, i32* %rhs, align 4
  %9 = sub i32 %7, %8
  ret i32 %9
if_n1:
  %10 = load i32, i32* %op, align 4
  %11 = icmp eq i32 %10, 42
  br i1 %11, label %if_t2, label %if_n2
if_t2:
  %12 = load i32, i32* %lhs, align 4
  %13 = load i32, i32* %rhs, align 4
  %14 = mul i32 %12, %13
  ret i32 %14
if_n2:
  %15 = load i32, i32* %op, align 4
  %16 = icmp eq i32 %15, 47
  br i1 %16, label %if_t3, label %if_n3
if_t3:
  %17 = load i32, i32* %lhs, align 4
  %18 = load i32, i32* %rhs, align 4
  %19 = sdiv i32 %17, %18
  ret i32 %19
if_n3:
  %20 = load i32, i32* %op, align 4
  %21 = icmp eq i32 %20, 37
  br i1 %21, label %if_t4, label %if_n4
if_t4:
  %22 = load i32, i32* %lhs, align 4
  %23 = load i32, i32* %rhs, align 4
  %24 = srem i32 %22, %23
  ret i32 %24
if_n4:
  ret i32 0
}

define i32 @eval() {
entry:
  %oprs = alloca [256 x i32], align 4
  %0 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 0
  store i32 0, i32* %0, align 4
  %1 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 1
  store i32 0, i32* %1, align 4
  %2 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 2
  store i32 0, i32* %2, align 4
  %3 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 3
  store i32 0, i32* %3, align 4
  %4 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 4
  store i32 0, i32* %4, align 4
  %5 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 5
  store i32 0, i32* %5, align 4
  %6 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 6
  store i32 0, i32* %6, align 4
  %7 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 7
  store i32 0, i32* %7, align 4
  %8 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 8
  store i32 0, i32* %8, align 4
  %9 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 9
  store i32 0, i32* %9, align 4
  %10 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 10
  store i32 0, i32* %10, align 4
  %11 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 11
  store i32 0, i32* %11, align 4
  %12 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 12
  store i32 0, i32* %12, align 4
  %13 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 13
  store i32 0, i32* %13, align 4
  %14 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 14
  store i32 0, i32* %14, align 4
  %15 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 15
  store i32 0, i32* %15, align 4
  %16 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 16
  store i32 0, i32* %16, align 4
  %17 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 17
  store i32 0, i32* %17, align 4
  %18 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 18
  store i32 0, i32* %18, align 4
  %19 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 19
  store i32 0, i32* %19, align 4
  %20 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 20
  store i32 0, i32* %20, align 4
  %21 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 21
  store i32 0, i32* %21, align 4
  %22 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 22
  store i32 0, i32* %22, align 4
  %23 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 23
  store i32 0, i32* %23, align 4
  %24 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 24
  store i32 0, i32* %24, align 4
  %25 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 25
  store i32 0, i32* %25, align 4
  %26 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 26
  store i32 0, i32* %26, align 4
  %27 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 27
  store i32 0, i32* %27, align 4
  %28 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 28
  store i32 0, i32* %28, align 4
  %29 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 29
  store i32 0, i32* %29, align 4
  %30 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 30
  store i32 0, i32* %30, align 4
  %31 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 31
  store i32 0, i32* %31, align 4
  %32 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 32
  store i32 0, i32* %32, align 4
  %33 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 33
  store i32 0, i32* %33, align 4
  %34 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 34
  store i32 0, i32* %34, align 4
  %35 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 35
  store i32 0, i32* %35, align 4
  %36 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 36
  store i32 0, i32* %36, align 4
  %37 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 37
  store i32 0, i32* %37, align 4
  %38 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 38
  store i32 0, i32* %38, align 4
  %39 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 39
  store i32 0, i32* %39, align 4
  %40 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 40
  store i32 0, i32* %40, align 4
  %41 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 41
  store i32 0, i32* %41, align 4
  %42 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 42
  store i32 0, i32* %42, align 4
  %43 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 43
  store i32 0, i32* %43, align 4
  %44 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 44
  store i32 0, i32* %44, align 4
  %45 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 45
  store i32 0, i32* %45, align 4
  %46 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 46
  store i32 0, i32* %46, align 4
  %47 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 47
  store i32 0, i32* %47, align 4
  %48 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 48
  store i32 0, i32* %48, align 4
  %49 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 49
  store i32 0, i32* %49, align 4
  %50 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 50
  store i32 0, i32* %50, align 4
  %51 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 51
  store i32 0, i32* %51, align 4
  %52 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 52
  store i32 0, i32* %52, align 4
  %53 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 53
  store i32 0, i32* %53, align 4
  %54 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 54
  store i32 0, i32* %54, align 4
  %55 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 55
  store i32 0, i32* %55, align 4
  %56 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 56
  store i32 0, i32* %56, align 4
  %57 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 57
  store i32 0, i32* %57, align 4
  %58 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 58
  store i32 0, i32* %58, align 4
  %59 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 59
  store i32 0, i32* %59, align 4
  %60 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 60
  store i32 0, i32* %60, align 4
  %61 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 61
  store i32 0, i32* %61, align 4
  %62 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 62
  store i32 0, i32* %62, align 4
  %63 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 63
  store i32 0, i32* %63, align 4
  %64 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 64
  store i32 0, i32* %64, align 4
  %65 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 65
  store i32 0, i32* %65, align 4
  %66 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 66
  store i32 0, i32* %66, align 4
  %67 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 67
  store i32 0, i32* %67, align 4
  %68 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 68
  store i32 0, i32* %68, align 4
  %69 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 69
  store i32 0, i32* %69, align 4
  %70 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 70
  store i32 0, i32* %70, align 4
  %71 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 71
  store i32 0, i32* %71, align 4
  %72 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 72
  store i32 0, i32* %72, align 4
  %73 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 73
  store i32 0, i32* %73, align 4
  %74 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 74
  store i32 0, i32* %74, align 4
  %75 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 75
  store i32 0, i32* %75, align 4
  %76 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 76
  store i32 0, i32* %76, align 4
  %77 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 77
  store i32 0, i32* %77, align 4
  %78 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 78
  store i32 0, i32* %78, align 4
  %79 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 79
  store i32 0, i32* %79, align 4
  %80 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 80
  store i32 0, i32* %80, align 4
  %81 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 81
  store i32 0, i32* %81, align 4
  %82 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 82
  store i32 0, i32* %82, align 4
  %83 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 83
  store i32 0, i32* %83, align 4
  %84 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 84
  store i32 0, i32* %84, align 4
  %85 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 85
  store i32 0, i32* %85, align 4
  %86 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 86
  store i32 0, i32* %86, align 4
  %87 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 87
  store i32 0, i32* %87, align 4
  %88 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 88
  store i32 0, i32* %88, align 4
  %89 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 89
  store i32 0, i32* %89, align 4
  %90 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 90
  store i32 0, i32* %90, align 4
  %91 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 91
  store i32 0, i32* %91, align 4
  %92 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 92
  store i32 0, i32* %92, align 4
  %93 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 93
  store i32 0, i32* %93, align 4
  %94 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 94
  store i32 0, i32* %94, align 4
  %95 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 95
  store i32 0, i32* %95, align 4
  %96 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 96
  store i32 0, i32* %96, align 4
  %97 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 97
  store i32 0, i32* %97, align 4
  %98 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 98
  store i32 0, i32* %98, align 4
  %99 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 99
  store i32 0, i32* %99, align 4
  %100 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 100
  store i32 0, i32* %100, align 4
  %101 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 101
  store i32 0, i32* %101, align 4
  %102 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 102
  store i32 0, i32* %102, align 4
  %103 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 103
  store i32 0, i32* %103, align 4
  %104 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 104
  store i32 0, i32* %104, align 4
  %105 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 105
  store i32 0, i32* %105, align 4
  %106 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 106
  store i32 0, i32* %106, align 4
  %107 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 107
  store i32 0, i32* %107, align 4
  %108 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 108
  store i32 0, i32* %108, align 4
  %109 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 109
  store i32 0, i32* %109, align 4
  %110 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 110
  store i32 0, i32* %110, align 4
  %111 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 111
  store i32 0, i32* %111, align 4
  %112 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 112
  store i32 0, i32* %112, align 4
  %113 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 113
  store i32 0, i32* %113, align 4
  %114 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 114
  store i32 0, i32* %114, align 4
  %115 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 115
  store i32 0, i32* %115, align 4
  %116 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 116
  store i32 0, i32* %116, align 4
  %117 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 117
  store i32 0, i32* %117, align 4
  %118 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 118
  store i32 0, i32* %118, align 4
  %119 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 119
  store i32 0, i32* %119, align 4
  %120 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 120
  store i32 0, i32* %120, align 4
  %121 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 121
  store i32 0, i32* %121, align 4
  %122 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 122
  store i32 0, i32* %122, align 4
  %123 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 123
  store i32 0, i32* %123, align 4
  %124 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 124
  store i32 0, i32* %124, align 4
  %125 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 125
  store i32 0, i32* %125, align 4
  %126 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 126
  store i32 0, i32* %126, align 4
  %127 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 127
  store i32 0, i32* %127, align 4
  %128 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 128
  store i32 0, i32* %128, align 4
  %129 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 129
  store i32 0, i32* %129, align 4
  %130 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 130
  store i32 0, i32* %130, align 4
  %131 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 131
  store i32 0, i32* %131, align 4
  %132 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 132
  store i32 0, i32* %132, align 4
  %133 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 133
  store i32 0, i32* %133, align 4
  %134 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 134
  store i32 0, i32* %134, align 4
  %135 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 135
  store i32 0, i32* %135, align 4
  %136 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 136
  store i32 0, i32* %136, align 4
  %137 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 137
  store i32 0, i32* %137, align 4
  %138 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 138
  store i32 0, i32* %138, align 4
  %139 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 139
  store i32 0, i32* %139, align 4
  %140 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 140
  store i32 0, i32* %140, align 4
  %141 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 141
  store i32 0, i32* %141, align 4
  %142 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 142
  store i32 0, i32* %142, align 4
  %143 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 143
  store i32 0, i32* %143, align 4
  %144 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 144
  store i32 0, i32* %144, align 4
  %145 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 145
  store i32 0, i32* %145, align 4
  %146 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 146
  store i32 0, i32* %146, align 4
  %147 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 147
  store i32 0, i32* %147, align 4
  %148 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 148
  store i32 0, i32* %148, align 4
  %149 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 149
  store i32 0, i32* %149, align 4
  %150 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 150
  store i32 0, i32* %150, align 4
  %151 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 151
  store i32 0, i32* %151, align 4
  %152 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 152
  store i32 0, i32* %152, align 4
  %153 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 153
  store i32 0, i32* %153, align 4
  %154 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 154
  store i32 0, i32* %154, align 4
  %155 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 155
  store i32 0, i32* %155, align 4
  %156 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 156
  store i32 0, i32* %156, align 4
  %157 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 157
  store i32 0, i32* %157, align 4
  %158 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 158
  store i32 0, i32* %158, align 4
  %159 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 159
  store i32 0, i32* %159, align 4
  %160 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 160
  store i32 0, i32* %160, align 4
  %161 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 161
  store i32 0, i32* %161, align 4
  %162 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 162
  store i32 0, i32* %162, align 4
  %163 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 163
  store i32 0, i32* %163, align 4
  %164 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 164
  store i32 0, i32* %164, align 4
  %165 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 165
  store i32 0, i32* %165, align 4
  %166 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 166
  store i32 0, i32* %166, align 4
  %167 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 167
  store i32 0, i32* %167, align 4
  %168 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 168
  store i32 0, i32* %168, align 4
  %169 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 169
  store i32 0, i32* %169, align 4
  %170 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 170
  store i32 0, i32* %170, align 4
  %171 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 171
  store i32 0, i32* %171, align 4
  %172 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 172
  store i32 0, i32* %172, align 4
  %173 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 173
  store i32 0, i32* %173, align 4
  %174 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 174
  store i32 0, i32* %174, align 4
  %175 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 175
  store i32 0, i32* %175, align 4
  %176 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 176
  store i32 0, i32* %176, align 4
  %177 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 177
  store i32 0, i32* %177, align 4
  %178 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 178
  store i32 0, i32* %178, align 4
  %179 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 179
  store i32 0, i32* %179, align 4
  %180 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 180
  store i32 0, i32* %180, align 4
  %181 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 181
  store i32 0, i32* %181, align 4
  %182 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 182
  store i32 0, i32* %182, align 4
  %183 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 183
  store i32 0, i32* %183, align 4
  %184 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 184
  store i32 0, i32* %184, align 4
  %185 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 185
  store i32 0, i32* %185, align 4
  %186 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 186
  store i32 0, i32* %186, align 4
  %187 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 187
  store i32 0, i32* %187, align 4
  %188 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 188
  store i32 0, i32* %188, align 4
  %189 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 189
  store i32 0, i32* %189, align 4
  %190 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 190
  store i32 0, i32* %190, align 4
  %191 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 191
  store i32 0, i32* %191, align 4
  %192 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 192
  store i32 0, i32* %192, align 4
  %193 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 193
  store i32 0, i32* %193, align 4
  %194 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 194
  store i32 0, i32* %194, align 4
  %195 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 195
  store i32 0, i32* %195, align 4
  %196 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 196
  store i32 0, i32* %196, align 4
  %197 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 197
  store i32 0, i32* %197, align 4
  %198 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 198
  store i32 0, i32* %198, align 4
  %199 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 199
  store i32 0, i32* %199, align 4
  %200 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 200
  store i32 0, i32* %200, align 4
  %201 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 201
  store i32 0, i32* %201, align 4
  %202 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 202
  store i32 0, i32* %202, align 4
  %203 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 203
  store i32 0, i32* %203, align 4
  %204 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 204
  store i32 0, i32* %204, align 4
  %205 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 205
  store i32 0, i32* %205, align 4
  %206 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 206
  store i32 0, i32* %206, align 4
  %207 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 207
  store i32 0, i32* %207, align 4
  %208 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 208
  store i32 0, i32* %208, align 4
  %209 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 209
  store i32 0, i32* %209, align 4
  %210 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 210
  store i32 0, i32* %210, align 4
  %211 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 211
  store i32 0, i32* %211, align 4
  %212 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 212
  store i32 0, i32* %212, align 4
  %213 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 213
  store i32 0, i32* %213, align 4
  %214 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 214
  store i32 0, i32* %214, align 4
  %215 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 215
  store i32 0, i32* %215, align 4
  %216 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 216
  store i32 0, i32* %216, align 4
  %217 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 217
  store i32 0, i32* %217, align 4
  %218 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 218
  store i32 0, i32* %218, align 4
  %219 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 219
  store i32 0, i32* %219, align 4
  %220 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 220
  store i32 0, i32* %220, align 4
  %221 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 221
  store i32 0, i32* %221, align 4
  %222 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 222
  store i32 0, i32* %222, align 4
  %223 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 223
  store i32 0, i32* %223, align 4
  %224 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 224
  store i32 0, i32* %224, align 4
  %225 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 225
  store i32 0, i32* %225, align 4
  %226 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 226
  store i32 0, i32* %226, align 4
  %227 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 227
  store i32 0, i32* %227, align 4
  %228 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 228
  store i32 0, i32* %228, align 4
  %229 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 229
  store i32 0, i32* %229, align 4
  %230 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 230
  store i32 0, i32* %230, align 4
  %231 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 231
  store i32 0, i32* %231, align 4
  %232 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 232
  store i32 0, i32* %232, align 4
  %233 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 233
  store i32 0, i32* %233, align 4
  %234 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 234
  store i32 0, i32* %234, align 4
  %235 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 235
  store i32 0, i32* %235, align 4
  %236 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 236
  store i32 0, i32* %236, align 4
  %237 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 237
  store i32 0, i32* %237, align 4
  %238 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 238
  store i32 0, i32* %238, align 4
  %239 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 239
  store i32 0, i32* %239, align 4
  %240 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 240
  store i32 0, i32* %240, align 4
  %241 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 241
  store i32 0, i32* %241, align 4
  %242 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 242
  store i32 0, i32* %242, align 4
  %243 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 243
  store i32 0, i32* %243, align 4
  %244 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 244
  store i32 0, i32* %244, align 4
  %245 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 245
  store i32 0, i32* %245, align 4
  %246 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 246
  store i32 0, i32* %246, align 4
  %247 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 247
  store i32 0, i32* %247, align 4
  %248 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 248
  store i32 0, i32* %248, align 4
  %249 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 249
  store i32 0, i32* %249, align 4
  %250 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 250
  store i32 0, i32* %250, align 4
  %251 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 251
  store i32 0, i32* %251, align 4
  %252 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 252
  store i32 0, i32* %252, align 4
  %253 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 253
  store i32 0, i32* %253, align 4
  %254 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 254
  store i32 0, i32* %254, align 4
  %255 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 255
  store i32 0, i32* %255, align 4
  %ops = alloca [256 x i32], align 4
  %256 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 0
  store i32 0, i32* %256, align 4
  %257 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 1
  store i32 0, i32* %257, align 4
  %258 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 2
  store i32 0, i32* %258, align 4
  %259 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 3
  store i32 0, i32* %259, align 4
  %260 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 4
  store i32 0, i32* %260, align 4
  %261 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 5
  store i32 0, i32* %261, align 4
  %262 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 6
  store i32 0, i32* %262, align 4
  %263 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 7
  store i32 0, i32* %263, align 4
  %264 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 8
  store i32 0, i32* %264, align 4
  %265 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 9
  store i32 0, i32* %265, align 4
  %266 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 10
  store i32 0, i32* %266, align 4
  %267 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 11
  store i32 0, i32* %267, align 4
  %268 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 12
  store i32 0, i32* %268, align 4
  %269 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 13
  store i32 0, i32* %269, align 4
  %270 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 14
  store i32 0, i32* %270, align 4
  %271 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 15
  store i32 0, i32* %271, align 4
  %272 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 16
  store i32 0, i32* %272, align 4
  %273 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 17
  store i32 0, i32* %273, align 4
  %274 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 18
  store i32 0, i32* %274, align 4
  %275 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 19
  store i32 0, i32* %275, align 4
  %276 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 20
  store i32 0, i32* %276, align 4
  %277 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 21
  store i32 0, i32* %277, align 4
  %278 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 22
  store i32 0, i32* %278, align 4
  %279 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 23
  store i32 0, i32* %279, align 4
  %280 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 24
  store i32 0, i32* %280, align 4
  %281 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 25
  store i32 0, i32* %281, align 4
  %282 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 26
  store i32 0, i32* %282, align 4
  %283 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 27
  store i32 0, i32* %283, align 4
  %284 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 28
  store i32 0, i32* %284, align 4
  %285 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 29
  store i32 0, i32* %285, align 4
  %286 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 30
  store i32 0, i32* %286, align 4
  %287 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 31
  store i32 0, i32* %287, align 4
  %288 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 32
  store i32 0, i32* %288, align 4
  %289 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 33
  store i32 0, i32* %289, align 4
  %290 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 34
  store i32 0, i32* %290, align 4
  %291 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 35
  store i32 0, i32* %291, align 4
  %292 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 36
  store i32 0, i32* %292, align 4
  %293 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 37
  store i32 0, i32* %293, align 4
  %294 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 38
  store i32 0, i32* %294, align 4
  %295 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 39
  store i32 0, i32* %295, align 4
  %296 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 40
  store i32 0, i32* %296, align 4
  %297 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 41
  store i32 0, i32* %297, align 4
  %298 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 42
  store i32 0, i32* %298, align 4
  %299 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 43
  store i32 0, i32* %299, align 4
  %300 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 44
  store i32 0, i32* %300, align 4
  %301 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 45
  store i32 0, i32* %301, align 4
  %302 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 46
  store i32 0, i32* %302, align 4
  %303 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 47
  store i32 0, i32* %303, align 4
  %304 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 48
  store i32 0, i32* %304, align 4
  %305 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 49
  store i32 0, i32* %305, align 4
  %306 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 50
  store i32 0, i32* %306, align 4
  %307 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 51
  store i32 0, i32* %307, align 4
  %308 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 52
  store i32 0, i32* %308, align 4
  %309 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 53
  store i32 0, i32* %309, align 4
  %310 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 54
  store i32 0, i32* %310, align 4
  %311 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 55
  store i32 0, i32* %311, align 4
  %312 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 56
  store i32 0, i32* %312, align 4
  %313 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 57
  store i32 0, i32* %313, align 4
  %314 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 58
  store i32 0, i32* %314, align 4
  %315 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 59
  store i32 0, i32* %315, align 4
  %316 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 60
  store i32 0, i32* %316, align 4
  %317 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 61
  store i32 0, i32* %317, align 4
  %318 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 62
  store i32 0, i32* %318, align 4
  %319 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 63
  store i32 0, i32* %319, align 4
  %320 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 64
  store i32 0, i32* %320, align 4
  %321 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 65
  store i32 0, i32* %321, align 4
  %322 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 66
  store i32 0, i32* %322, align 4
  %323 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 67
  store i32 0, i32* %323, align 4
  %324 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 68
  store i32 0, i32* %324, align 4
  %325 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 69
  store i32 0, i32* %325, align 4
  %326 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 70
  store i32 0, i32* %326, align 4
  %327 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 71
  store i32 0, i32* %327, align 4
  %328 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 72
  store i32 0, i32* %328, align 4
  %329 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 73
  store i32 0, i32* %329, align 4
  %330 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 74
  store i32 0, i32* %330, align 4
  %331 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 75
  store i32 0, i32* %331, align 4
  %332 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 76
  store i32 0, i32* %332, align 4
  %333 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 77
  store i32 0, i32* %333, align 4
  %334 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 78
  store i32 0, i32* %334, align 4
  %335 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 79
  store i32 0, i32* %335, align 4
  %336 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 80
  store i32 0, i32* %336, align 4
  %337 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 81
  store i32 0, i32* %337, align 4
  %338 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 82
  store i32 0, i32* %338, align 4
  %339 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 83
  store i32 0, i32* %339, align 4
  %340 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 84
  store i32 0, i32* %340, align 4
  %341 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 85
  store i32 0, i32* %341, align 4
  %342 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 86
  store i32 0, i32* %342, align 4
  %343 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 87
  store i32 0, i32* %343, align 4
  %344 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 88
  store i32 0, i32* %344, align 4
  %345 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 89
  store i32 0, i32* %345, align 4
  %346 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 90
  store i32 0, i32* %346, align 4
  %347 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 91
  store i32 0, i32* %347, align 4
  %348 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 92
  store i32 0, i32* %348, align 4
  %349 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 93
  store i32 0, i32* %349, align 4
  %350 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 94
  store i32 0, i32* %350, align 4
  %351 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 95
  store i32 0, i32* %351, align 4
  %352 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 96
  store i32 0, i32* %352, align 4
  %353 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 97
  store i32 0, i32* %353, align 4
  %354 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 98
  store i32 0, i32* %354, align 4
  %355 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 99
  store i32 0, i32* %355, align 4
  %356 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 100
  store i32 0, i32* %356, align 4
  %357 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 101
  store i32 0, i32* %357, align 4
  %358 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 102
  store i32 0, i32* %358, align 4
  %359 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 103
  store i32 0, i32* %359, align 4
  %360 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 104
  store i32 0, i32* %360, align 4
  %361 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 105
  store i32 0, i32* %361, align 4
  %362 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 106
  store i32 0, i32* %362, align 4
  %363 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 107
  store i32 0, i32* %363, align 4
  %364 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 108
  store i32 0, i32* %364, align 4
  %365 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 109
  store i32 0, i32* %365, align 4
  %366 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 110
  store i32 0, i32* %366, align 4
  %367 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 111
  store i32 0, i32* %367, align 4
  %368 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 112
  store i32 0, i32* %368, align 4
  %369 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 113
  store i32 0, i32* %369, align 4
  %370 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 114
  store i32 0, i32* %370, align 4
  %371 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 115
  store i32 0, i32* %371, align 4
  %372 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 116
  store i32 0, i32* %372, align 4
  %373 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 117
  store i32 0, i32* %373, align 4
  %374 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 118
  store i32 0, i32* %374, align 4
  %375 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 119
  store i32 0, i32* %375, align 4
  %376 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 120
  store i32 0, i32* %376, align 4
  %377 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 121
  store i32 0, i32* %377, align 4
  %378 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 122
  store i32 0, i32* %378, align 4
  %379 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 123
  store i32 0, i32* %379, align 4
  %380 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 124
  store i32 0, i32* %380, align 4
  %381 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 125
  store i32 0, i32* %381, align 4
  %382 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 126
  store i32 0, i32* %382, align 4
  %383 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 127
  store i32 0, i32* %383, align 4
  %384 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 128
  store i32 0, i32* %384, align 4
  %385 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 129
  store i32 0, i32* %385, align 4
  %386 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 130
  store i32 0, i32* %386, align 4
  %387 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 131
  store i32 0, i32* %387, align 4
  %388 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 132
  store i32 0, i32* %388, align 4
  %389 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 133
  store i32 0, i32* %389, align 4
  %390 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 134
  store i32 0, i32* %390, align 4
  %391 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 135
  store i32 0, i32* %391, align 4
  %392 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 136
  store i32 0, i32* %392, align 4
  %393 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 137
  store i32 0, i32* %393, align 4
  %394 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 138
  store i32 0, i32* %394, align 4
  %395 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 139
  store i32 0, i32* %395, align 4
  %396 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 140
  store i32 0, i32* %396, align 4
  %397 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 141
  store i32 0, i32* %397, align 4
  %398 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 142
  store i32 0, i32* %398, align 4
  %399 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 143
  store i32 0, i32* %399, align 4
  %400 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 144
  store i32 0, i32* %400, align 4
  %401 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 145
  store i32 0, i32* %401, align 4
  %402 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 146
  store i32 0, i32* %402, align 4
  %403 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 147
  store i32 0, i32* %403, align 4
  %404 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 148
  store i32 0, i32* %404, align 4
  %405 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 149
  store i32 0, i32* %405, align 4
  %406 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 150
  store i32 0, i32* %406, align 4
  %407 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 151
  store i32 0, i32* %407, align 4
  %408 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 152
  store i32 0, i32* %408, align 4
  %409 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 153
  store i32 0, i32* %409, align 4
  %410 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 154
  store i32 0, i32* %410, align 4
  %411 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 155
  store i32 0, i32* %411, align 4
  %412 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 156
  store i32 0, i32* %412, align 4
  %413 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 157
  store i32 0, i32* %413, align 4
  %414 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 158
  store i32 0, i32* %414, align 4
  %415 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 159
  store i32 0, i32* %415, align 4
  %416 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 160
  store i32 0, i32* %416, align 4
  %417 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 161
  store i32 0, i32* %417, align 4
  %418 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 162
  store i32 0, i32* %418, align 4
  %419 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 163
  store i32 0, i32* %419, align 4
  %420 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 164
  store i32 0, i32* %420, align 4
  %421 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 165
  store i32 0, i32* %421, align 4
  %422 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 166
  store i32 0, i32* %422, align 4
  %423 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 167
  store i32 0, i32* %423, align 4
  %424 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 168
  store i32 0, i32* %424, align 4
  %425 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 169
  store i32 0, i32* %425, align 4
  %426 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 170
  store i32 0, i32* %426, align 4
  %427 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 171
  store i32 0, i32* %427, align 4
  %428 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 172
  store i32 0, i32* %428, align 4
  %429 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 173
  store i32 0, i32* %429, align 4
  %430 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 174
  store i32 0, i32* %430, align 4
  %431 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 175
  store i32 0, i32* %431, align 4
  %432 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 176
  store i32 0, i32* %432, align 4
  %433 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 177
  store i32 0, i32* %433, align 4
  %434 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 178
  store i32 0, i32* %434, align 4
  %435 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 179
  store i32 0, i32* %435, align 4
  %436 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 180
  store i32 0, i32* %436, align 4
  %437 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 181
  store i32 0, i32* %437, align 4
  %438 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 182
  store i32 0, i32* %438, align 4
  %439 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 183
  store i32 0, i32* %439, align 4
  %440 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 184
  store i32 0, i32* %440, align 4
  %441 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 185
  store i32 0, i32* %441, align 4
  %442 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 186
  store i32 0, i32* %442, align 4
  %443 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 187
  store i32 0, i32* %443, align 4
  %444 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 188
  store i32 0, i32* %444, align 4
  %445 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 189
  store i32 0, i32* %445, align 4
  %446 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 190
  store i32 0, i32* %446, align 4
  %447 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 191
  store i32 0, i32* %447, align 4
  %448 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 192
  store i32 0, i32* %448, align 4
  %449 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 193
  store i32 0, i32* %449, align 4
  %450 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 194
  store i32 0, i32* %450, align 4
  %451 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 195
  store i32 0, i32* %451, align 4
  %452 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 196
  store i32 0, i32* %452, align 4
  %453 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 197
  store i32 0, i32* %453, align 4
  %454 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 198
  store i32 0, i32* %454, align 4
  %455 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 199
  store i32 0, i32* %455, align 4
  %456 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 200
  store i32 0, i32* %456, align 4
  %457 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 201
  store i32 0, i32* %457, align 4
  %458 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 202
  store i32 0, i32* %458, align 4
  %459 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 203
  store i32 0, i32* %459, align 4
  %460 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 204
  store i32 0, i32* %460, align 4
  %461 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 205
  store i32 0, i32* %461, align 4
  %462 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 206
  store i32 0, i32* %462, align 4
  %463 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 207
  store i32 0, i32* %463, align 4
  %464 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 208
  store i32 0, i32* %464, align 4
  %465 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 209
  store i32 0, i32* %465, align 4
  %466 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 210
  store i32 0, i32* %466, align 4
  %467 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 211
  store i32 0, i32* %467, align 4
  %468 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 212
  store i32 0, i32* %468, align 4
  %469 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 213
  store i32 0, i32* %469, align 4
  %470 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 214
  store i32 0, i32* %470, align 4
  %471 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 215
  store i32 0, i32* %471, align 4
  %472 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 216
  store i32 0, i32* %472, align 4
  %473 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 217
  store i32 0, i32* %473, align 4
  %474 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 218
  store i32 0, i32* %474, align 4
  %475 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 219
  store i32 0, i32* %475, align 4
  %476 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 220
  store i32 0, i32* %476, align 4
  %477 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 221
  store i32 0, i32* %477, align 4
  %478 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 222
  store i32 0, i32* %478, align 4
  %479 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 223
  store i32 0, i32* %479, align 4
  %480 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 224
  store i32 0, i32* %480, align 4
  %481 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 225
  store i32 0, i32* %481, align 4
  %482 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 226
  store i32 0, i32* %482, align 4
  %483 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 227
  store i32 0, i32* %483, align 4
  %484 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 228
  store i32 0, i32* %484, align 4
  %485 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 229
  store i32 0, i32* %485, align 4
  %486 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 230
  store i32 0, i32* %486, align 4
  %487 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 231
  store i32 0, i32* %487, align 4
  %488 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 232
  store i32 0, i32* %488, align 4
  %489 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 233
  store i32 0, i32* %489, align 4
  %490 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 234
  store i32 0, i32* %490, align 4
  %491 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 235
  store i32 0, i32* %491, align 4
  %492 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 236
  store i32 0, i32* %492, align 4
  %493 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 237
  store i32 0, i32* %493, align 4
  %494 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 238
  store i32 0, i32* %494, align 4
  %495 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 239
  store i32 0, i32* %495, align 4
  %496 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 240
  store i32 0, i32* %496, align 4
  %497 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 241
  store i32 0, i32* %497, align 4
  %498 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 242
  store i32 0, i32* %498, align 4
  %499 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 243
  store i32 0, i32* %499, align 4
  %500 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 244
  store i32 0, i32* %500, align 4
  %501 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 245
  store i32 0, i32* %501, align 4
  %502 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 246
  store i32 0, i32* %502, align 4
  %503 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 247
  store i32 0, i32* %503, align 4
  %504 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 248
  store i32 0, i32* %504, align 4
  %505 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 249
  store i32 0, i32* %505, align 4
  %506 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 250
  store i32 0, i32* %506, align 4
  %507 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 251
  store i32 0, i32* %507, align 4
  %508 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 252
  store i32 0, i32* %508, align 4
  %509 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 253
  store i32 0, i32* %509, align 4
  %510 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 254
  store i32 0, i32* %510, align 4
  %511 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 255
  store i32 0, i32* %511, align 4
  %512 = load i32, i32* @cur_token, align 4
  %513 = load i32, i32* @TOKEN_NUM, align 4
  %514 = icmp ne i32 %512, %513
  br i1 %514, label %if_t0, label %if_n0
if_t0:
  %515 = call i32 @panic()
  ret i32 %515
if_n0:
  %516 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 0
  %517 = load i32, i32* @num, align 4
  call void @stack_push(i32* %516, i32 %517)
  %519 = call i32 @next_token()
  br label %w_c1
w_c1:
  %520 = load i32, i32* @cur_token, align 4
  %521 = load i32, i32* @TOKEN_OTHER, align 4
  %522 = icmp eq i32 %520, %521
  br i1 %522, label %w_b1, label %w_n1
w_b1:
  %op = alloca i32, align 4
  %523 = load i32, i32* @other, align 4
  store i32 %523, i32* %op, align 4
  %524 = load i32, i32* %op, align 4
  %525 = call i32 @get_op_prec(i32 %524)
  %526 = icmp eq i32 %525, 0
  %527 = zext i1 %526 to i32
  %528 = icmp ne i32 %527, 0
  br i1 %528, label %if_t2, label %if_n2
if_t2:
  br label %w_n1
if_n2:
  %529 = call i32 @next_token()
  br label %w_c3
w_c3:
  %530 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 0
  %531 = call i32 @stack_size(i32* %530)
  %532 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 0
  %533 = call i32 @stack_peek(i32* %532)
  %534 = call i32 @get_op_prec(i32 %533)
  %535 = load i32, i32* %op, align 4
  %536 = call i32 @get_op_prec(i32 %535)
  %537 = icmp sge i32 %534, %536
  %538 = icmp ne i32 %531, 0
  %539 = and i1 %538, %537
  br i1 %539, label %w_b3, label %w_n3
w_b3:
  %cur_op = alloca i32, align 4
  %540 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 0
  %541 = call i32 @stack_pop(i32* %540)
  store i32 %541, i32* %cur_op, align 4
  %rhs = alloca i32, align 4
  %542 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 0
  %543 = call i32 @stack_pop(i32* %542)
  store i32 %543, i32* %rhs, align 4
  %lhs = alloca i32, align 4
  %544 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 0
  %545 = call i32 @stack_pop(i32* %544)
  store i32 %545, i32* %lhs, align 4
  %546 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 0
  %547 = load i32, i32* %cur_op, align 4
  %548 = load i32, i32* %lhs, align 4
  %549 = load i32, i32* %rhs, align 4
  %550 = call i32 @eval_op(i32 %547, i32 %548, i32 %549)
  call void @stack_push(i32* %546, i32 %550)
  br label %w_c3
w_n3:
  %552 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 0
  %553 = load i32, i32* %op, align 4
  call void @stack_push(i32* %552, i32 %553)
  %555 = load i32, i32* @cur_token, align 4
  %556 = load i32, i32* @TOKEN_NUM, align 4
  %557 = icmp ne i32 %555, %556
  br i1 %557, label %if_t4, label %if_n4
if_t4:
  %558 = call i32 @panic()
  ret i32 %558
if_n4:
  %559 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 0
  %560 = load i32, i32* @num, align 4
  call void @stack_push(i32* %559, i32 %560)
  %562 = call i32 @next_token()
  br label %w_c1
w_n1:
  %563 = call i32 @next_token()
  br label %w_c5
w_c5:
  %564 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 0
  %565 = call i32 @stack_size(i32* %564)
  %566 = icmp ne i32 %565, 0
  br i1 %566, label %w_b5, label %w_n5
w_b5:
  %cur_op = alloca i32, align 4
  %567 = getelementptr [256 x i32], [256 x i32]* %ops, i32 0, i32 0
  %568 = call i32 @stack_pop(i32* %567)
  store i32 %568, i32* %cur_op, align 4
  %rhs = alloca i32, align 4
  %569 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 0
  %570 = call i32 @stack_pop(i32* %569)
  store i32 %570, i32* %rhs, align 4
  %lhs = alloca i32, align 4
  %571 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 0
  %572 = call i32 @stack_pop(i32* %571)
  store i32 %572, i32* %lhs, align 4
  %573 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 0
  %574 = load i32, i32* %cur_op, align 4
  %575 = load i32, i32* %lhs, align 4
  %576 = load i32, i32* %rhs, align 4
  %577 = call i32 @eval_op(i32 %574, i32 %575, i32 %576)
  call void @stack_push(i32* %573, i32 %577)
  br label %w_c5
w_n5:
  %579 = getelementptr [256 x i32], [256 x i32]* %oprs, i32 0, i32 0
  %580 = call i32 @stack_peek(i32* %579)
  ret i32 %580
}

define i32 @main() {
entry:
  %count = alloca i32, align 4
  %0 = call i32 @getint()
  store i32 %0, i32* %count, align 4
  %1 = call i32 @getch()
  %2 = call i32 @next_token()
  br label %w_c0
w_c0:
  %3 = load i32, i32* %count, align 4
  %4 = icmp ne i32 %3, 0
  br i1 %4, label %w_b0, label %w_n0
w_b0:
  %5 = call i32 @eval()
  call void @putint(i32 %5)
  call void @putch(i32 10)
  %8 = load i32, i32* %count, align 4
  %9 = sub i32 %8, 1
  store i32 %9, i32* %count, align 4
  br label %w_c0
w_n0:
  ret i32 0
}

declare i32 @getint()

declare void @putint(i32)

