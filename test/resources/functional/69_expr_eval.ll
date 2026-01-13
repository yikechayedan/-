; ModuleID = 'module'
source_filename = "module"

@TOKEN_NUM = global i32 0, align 4
@TOKEN_OTHER = global i32 1, align 4
@last_char = global i32 32, align 4
@num = global i32 zeroinitializer, align 4
@other = global i32 zeroinitializer, align 4
@cur_token = global i32 zeroinitializer, align 4

define i32 @next_char() {
entry:
  %0 = load i32, i32* @last_char, align 4
  %1 = call i32 @getch()
  store i32 %1, i32* @last_char, align 4
  %2 = load i32, i32* @last_char, align 4
  ret i32 %2
}

declare i32 @getch()

define i32 @is_space(i32 %arg0) {
entry:
  %c_0 = alloca i32, align 4
  store i32 %arg0, i32* %c_0, align 4
  %0 = load i32, i32* %c_0, align 4
  %1 = icmp eq i32 %0, 32
  br i1 %1, label %if_t0, label %or_next_1
or_next_1:
  %2 = load i32, i32* %c_0, align 4
  %3 = icmp eq i32 %2, 10
  br i1 %3, label %if_t0, label %if_f0
if_t0:
  ret i32 1
if_f0:
  ret i32 0
if_n0:
  ret i32 0
}

define i32 @is_num(i32 %arg0) {
entry:
  %c_1 = alloca i32, align 4
  store i32 %arg0, i32* %c_1, align 4
  %0 = load i32, i32* %c_1, align 4
  %1 = icmp sge i32 %0, 48
  br i1 %1, label %and_next_1, label %if_f0
and_next_1:
  %2 = load i32, i32* %c_1, align 4
  %3 = icmp sle i32 %2, 57
  br i1 %3, label %if_t0, label %if_f0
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
  %7 = load i32, i32* @num, align 4
  %8 = load i32, i32* @last_char, align 4
  %9 = sub i32 %8, 48
  store i32 %9, i32* @num, align 4
  br label %w_c2
w_c2:
  %10 = call i32 @next_char()
  %11 = call i32 @is_num(i32 %10)
  %12 = icmp ne i32 %11, 0
  br i1 %12, label %w_b2, label %w_n2
w_b2:
  %13 = load i32, i32* @num, align 4
  %14 = load i32, i32* @num, align 4
  %15 = mul i32 %14, 10
  %16 = load i32, i32* @last_char, align 4
  %17 = add i32 %15, %16
  %18 = sub i32 %17, 48
  store i32 %18, i32* @num, align 4
  br label %w_c2
w_n2:
  %19 = load i32, i32* @cur_token, align 4
  %20 = load i32, i32* @TOKEN_NUM, align 4
  store i32 %20, i32* @cur_token, align 4
  br label %if_n1
if_f1:
  %21 = load i32, i32* @other, align 4
  %22 = load i32, i32* @last_char, align 4
  store i32 %22, i32* @other, align 4
  %23 = call i32 @next_char()
  %24 = load i32, i32* @cur_token, align 4
  %25 = load i32, i32* @TOKEN_OTHER, align 4
  store i32 %25, i32* @cur_token, align 4
  br label %if_n1
if_n1:
  %26 = load i32, i32* @cur_token, align 4
  ret i32 %26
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
  %0 = sub i32 0, 1
  ret i32 %0
}

declare void @putch(i32)

define i32 @get_op_prec(i32 %arg0) {
entry:
  %op_2 = alloca i32, align 4
  store i32 %arg0, i32* %op_2, align 4
  %0 = load i32, i32* %op_2, align 4
  %1 = icmp eq i32 %0, 43
  br i1 %1, label %if_t0, label %or_next_1
or_next_1:
  %2 = load i32, i32* %op_2, align 4
  %3 = icmp eq i32 %2, 45
  br i1 %3, label %if_t0, label %if_n0
if_t0:
  ret i32 10
if_n0:
  %4 = load i32, i32* %op_2, align 4
  %5 = icmp eq i32 %4, 42
  br i1 %5, label %if_t2, label %or_next_4
or_next_4:
  %6 = load i32, i32* %op_2, align 4
  %7 = icmp eq i32 %6, 47
  br i1 %7, label %if_t2, label %or_next_3
or_next_3:
  %8 = load i32, i32* %op_2, align 4
  %9 = icmp eq i32 %8, 37
  br i1 %9, label %if_t2, label %if_n2
if_t2:
  ret i32 20
if_n2:
  ret i32 0
}

define void @stack_push(i32* %arg0, i32 %arg1) {
entry:
  %s_3 = alloca i32*, align 4
  store i32* %arg0, i32** %s_3, align 4
  %v_4 = alloca i32, align 4
  store i32 %arg1, i32* %v_4, align 4
  %0 = load i32*, i32** %s_3, align 4
  %1 = getelementptr i32, i32* %0, i32 0
  %2 = load i32, i32* %1, align 4
  %3 = load i32*, i32** %s_3, align 4
  %4 = getelementptr i32, i32* %3, i32 0
  %5 = load i32, i32* %4, align 4
  %6 = add i32 %5, 1
  store i32 %6, i32* %1, align 4
  %7 = load i32*, i32** %s_3, align 4
  %8 = load i32*, i32** %s_3, align 4
  %9 = getelementptr i32, i32* %8, i32 0
  %10 = load i32, i32* %9, align 4
  %11 = getelementptr i32, i32* %7, i32 %10
  %12 = load i32, i32* %11, align 4
  %13 = load i32, i32* %v_4, align 4
  store i32 %13, i32* %11, align 4
  ret void
}

define i32 @stack_pop(i32* %arg0) {
entry:
  %s_5 = alloca i32*, align 4
  store i32* %arg0, i32** %s_5, align 4
  %var_6 = alloca i32, align 4
  %0 = load i32*, i32** %s_5, align 4
  %1 = load i32*, i32** %s_5, align 4
  %2 = getelementptr i32, i32* %1, i32 0
  %3 = load i32, i32* %2, align 4
  %4 = getelementptr i32, i32* %0, i32 %3
  %5 = load i32, i32* %4, align 4
  store i32 %5, i32* %var_6, align 4
  %6 = load i32*, i32** %s_5, align 4
  %7 = getelementptr i32, i32* %6, i32 0
  %8 = load i32, i32* %7, align 4
  %9 = load i32*, i32** %s_5, align 4
  %10 = getelementptr i32, i32* %9, i32 0
  %11 = load i32, i32* %10, align 4
  %12 = sub i32 %11, 1
  store i32 %12, i32* %7, align 4
  %13 = load i32, i32* %var_6, align 4
  ret i32 %13
}

define i32 @stack_peek(i32* %arg0) {
entry:
  %s_7 = alloca i32*, align 4
  store i32* %arg0, i32** %s_7, align 4
  %0 = load i32*, i32** %s_7, align 4
  %1 = load i32*, i32** %s_7, align 4
  %2 = getelementptr i32, i32* %1, i32 0
  %3 = load i32, i32* %2, align 4
  %4 = getelementptr i32, i32* %0, i32 %3
  %5 = load i32, i32* %4, align 4
  ret i32 %5
}

define i32 @stack_size(i32* %arg0) {
entry:
  %s_8 = alloca i32*, align 4
  store i32* %arg0, i32** %s_8, align 4
  %0 = load i32*, i32** %s_8, align 4
  %1 = getelementptr i32, i32* %0, i32 0
  %2 = load i32, i32* %1, align 4
  ret i32 %2
}

define i32 @eval_op(i32 %arg0, i32 %arg1, i32 %arg2) {
entry:
  %op_9 = alloca i32, align 4
  store i32 %arg0, i32* %op_9, align 4
  %lhs_10 = alloca i32, align 4
  store i32 %arg1, i32* %lhs_10, align 4
  %rhs_11 = alloca i32, align 4
  store i32 %arg2, i32* %rhs_11, align 4
  %0 = load i32, i32* %op_9, align 4
  %1 = icmp eq i32 %0, 43
  br i1 %1, label %if_t0, label %if_n0
if_t0:
  %2 = load i32, i32* %lhs_10, align 4
  %3 = load i32, i32* %rhs_11, align 4
  %4 = add i32 %2, %3
  ret i32 %4
if_n0:
  %5 = load i32, i32* %op_9, align 4
  %6 = icmp eq i32 %5, 45
  br i1 %6, label %if_t1, label %if_n1
if_t1:
  %7 = load i32, i32* %lhs_10, align 4
  %8 = load i32, i32* %rhs_11, align 4
  %9 = sub i32 %7, %8
  ret i32 %9
if_n1:
  %10 = load i32, i32* %op_9, align 4
  %11 = icmp eq i32 %10, 42
  br i1 %11, label %if_t2, label %if_n2
if_t2:
  %12 = load i32, i32* %lhs_10, align 4
  %13 = load i32, i32* %rhs_11, align 4
  %14 = mul i32 %12, %13
  ret i32 %14
if_n2:
  %15 = load i32, i32* %op_9, align 4
  %16 = icmp eq i32 %15, 47
  br i1 %16, label %if_t3, label %if_n3
if_t3:
  %17 = load i32, i32* %lhs_10, align 4
  %18 = load i32, i32* %rhs_11, align 4
  %19 = sdiv i32 %17, %18
  ret i32 %19
if_n3:
  %20 = load i32, i32* %op_9, align 4
  %21 = icmp eq i32 %20, 37
  br i1 %21, label %if_t4, label %if_n4
if_t4:
  %22 = load i32, i32* %lhs_10, align 4
  %23 = load i32, i32* %rhs_11, align 4
  %24 = srem i32 %22, %23
  ret i32 %24
if_n4:
  ret i32 0
}

define i32 @eval() {
entry:
  %var_12 = alloca [256 x i32], align 4
  %init_i_13 = alloca i32, align 4
  store i32 0, i32* %init_i_13, align 4
  br label %init_cond_0
init_cond_0:
  %0 = load i32, i32* %init_i_13, align 4
  %1 = icmp slt i32 %0, 256
  br i1 %1, label %init_body_0, label %init_end_0
init_body_0:
  %2 = load i32, i32* %init_i_13, align 4
  %3 = getelementptr [256 x i32], [256 x i32]* %var_12, i32 0, i32 0
  %4 = getelementptr i32, i32* %3, i32 %2
  store i32 0, i32* %4, align 4
  %5 = add i32 %2, 1
  store i32 %5, i32* %init_i_13, align 4
  br label %init_cond_0
init_end_0:
  %var_14 = alloca [256 x i32], align 4
  %init_i_15 = alloca i32, align 4
  store i32 0, i32* %init_i_15, align 4
  br label %init_cond_1
init_cond_1:
  %6 = load i32, i32* %init_i_15, align 4
  %7 = icmp slt i32 %6, 256
  br i1 %7, label %init_body_1, label %init_end_1
init_body_1:
  %8 = load i32, i32* %init_i_15, align 4
  %9 = getelementptr [256 x i32], [256 x i32]* %var_14, i32 0, i32 0
  %10 = getelementptr i32, i32* %9, i32 %8
  store i32 0, i32* %10, align 4
  %11 = add i32 %8, 1
  store i32 %11, i32* %init_i_15, align 4
  br label %init_cond_1
init_end_1:
  %12 = load i32, i32* @cur_token, align 4
  %13 = load i32, i32* @TOKEN_NUM, align 4
  %14 = icmp ne i32 %12, %13
  br i1 %14, label %if_t2, label %if_n2
if_t2:
  %15 = call i32 @panic()
  ret i32 %15
if_n2:
  %16 = getelementptr [256 x i32], [256 x i32]* %var_12, i32 0, i32 0
  %17 = load i32, i32* @num, align 4
  call void @stack_push(i32* %16, i32 %17)
  %18 = call i32 @next_token()
  br label %w_c3
w_c3:
  %19 = load i32, i32* @cur_token, align 4
  %20 = load i32, i32* @TOKEN_OTHER, align 4
  %21 = icmp eq i32 %19, %20
  br i1 %21, label %w_b3, label %w_n3
w_b3:
  %var_16 = alloca i32, align 4
  %22 = load i32, i32* @other, align 4
  store i32 %22, i32* %var_16, align 4
  %23 = load i32, i32* %var_16, align 4
  %24 = call i32 @get_op_prec(i32 %23)
  %25 = icmp eq i32 %24, 0
  %26 = zext i1 %25 to i32
  %27 = icmp ne i32 %26, 0
  br i1 %27, label %if_t4, label %if_n4
if_t4:
  br label %w_n3
if_n4:
  %28 = call i32 @next_token()
  br label %w_c5
w_c5:
  %29 = getelementptr [256 x i32], [256 x i32]* %var_14, i32 0, i32 0
  %30 = call i32 @stack_size(i32* %29)
  %31 = icmp ne i32 %30, 0
  br i1 %31, label %and_next_6, label %w_n5
and_next_6:
  %32 = getelementptr [256 x i32], [256 x i32]* %var_14, i32 0, i32 0
  %33 = call i32 @stack_peek(i32* %32)
  %34 = call i32 @get_op_prec(i32 %33)
  %35 = load i32, i32* %var_16, align 4
  %36 = call i32 @get_op_prec(i32 %35)
  %37 = icmp sge i32 %34, %36
  br i1 %37, label %w_b5, label %w_n5
w_b5:
  %var_17 = alloca i32, align 4
  %38 = getelementptr [256 x i32], [256 x i32]* %var_14, i32 0, i32 0
  %39 = call i32 @stack_pop(i32* %38)
  store i32 %39, i32* %var_17, align 4
  %var_18 = alloca i32, align 4
  %40 = getelementptr [256 x i32], [256 x i32]* %var_12, i32 0, i32 0
  %41 = call i32 @stack_pop(i32* %40)
  store i32 %41, i32* %var_18, align 4
  %var_19 = alloca i32, align 4
  %42 = getelementptr [256 x i32], [256 x i32]* %var_12, i32 0, i32 0
  %43 = call i32 @stack_pop(i32* %42)
  store i32 %43, i32* %var_19, align 4
  %44 = getelementptr [256 x i32], [256 x i32]* %var_12, i32 0, i32 0
  %45 = load i32, i32* %var_17, align 4
  %46 = load i32, i32* %var_19, align 4
  %47 = load i32, i32* %var_18, align 4
  %48 = call i32 @eval_op(i32 %45, i32 %46, i32 %47)
  call void @stack_push(i32* %44, i32 %48)
  br label %w_c5
w_n5:
  %49 = getelementptr [256 x i32], [256 x i32]* %var_14, i32 0, i32 0
  %50 = load i32, i32* %var_16, align 4
  call void @stack_push(i32* %49, i32 %50)
  %51 = load i32, i32* @cur_token, align 4
  %52 = load i32, i32* @TOKEN_NUM, align 4
  %53 = icmp ne i32 %51, %52
  br i1 %53, label %if_t7, label %if_n7
if_t7:
  %54 = call i32 @panic()
  ret i32 %54
if_n7:
  %55 = getelementptr [256 x i32], [256 x i32]* %var_12, i32 0, i32 0
  %56 = load i32, i32* @num, align 4
  call void @stack_push(i32* %55, i32 %56)
  %57 = call i32 @next_token()
  br label %w_c3
w_n3:
  %58 = call i32 @next_token()
  br label %w_c8
w_c8:
  %59 = getelementptr [256 x i32], [256 x i32]* %var_14, i32 0, i32 0
  %60 = call i32 @stack_size(i32* %59)
  %61 = icmp ne i32 %60, 0
  br i1 %61, label %w_b8, label %w_n8
w_b8:
  %var_20 = alloca i32, align 4
  %62 = getelementptr [256 x i32], [256 x i32]* %var_14, i32 0, i32 0
  %63 = call i32 @stack_pop(i32* %62)
  store i32 %63, i32* %var_20, align 4
  %var_21 = alloca i32, align 4
  %64 = getelementptr [256 x i32], [256 x i32]* %var_12, i32 0, i32 0
  %65 = call i32 @stack_pop(i32* %64)
  store i32 %65, i32* %var_21, align 4
  %var_22 = alloca i32, align 4
  %66 = getelementptr [256 x i32], [256 x i32]* %var_12, i32 0, i32 0
  %67 = call i32 @stack_pop(i32* %66)
  store i32 %67, i32* %var_22, align 4
  %68 = getelementptr [256 x i32], [256 x i32]* %var_12, i32 0, i32 0
  %69 = load i32, i32* %var_20, align 4
  %70 = load i32, i32* %var_22, align 4
  %71 = load i32, i32* %var_21, align 4
  %72 = call i32 @eval_op(i32 %69, i32 %70, i32 %71)
  call void @stack_push(i32* %68, i32 %72)
  br label %w_c8
w_n8:
  %73 = getelementptr [256 x i32], [256 x i32]* %var_12, i32 0, i32 0
  %74 = call i32 @stack_peek(i32* %73)
  ret i32 %74
}

define i32 @main() {
entry:
  %var_23 = alloca i32, align 4
  %0 = call i32 @getint()
  store i32 %0, i32* %var_23, align 4
  %1 = call i32 @getch()
  %2 = call i32 @next_token()
  br label %w_c0
w_c0:
  %3 = load i32, i32* %var_23, align 4
  %4 = icmp ne i32 %3, 0
  br i1 %4, label %w_b0, label %w_n0
w_b0:
  %5 = call i32 @eval()
  call void @putint(i32 %5)
  call void @putch(i32 10)
  %6 = load i32, i32* %var_23, align 4
  %7 = load i32, i32* %var_23, align 4
  %8 = sub i32 %7, 1
  store i32 %8, i32* %var_23, align 4
  br label %w_c0
w_n0:
  ret i32 0
}

declare i32 @getint()

declare void @putint(i32)

