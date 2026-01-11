; ModuleID = 'moudle'
source_filename = "moudle"

@TAPE_LEN = global i32 65536, align 4
@BUFFER_LEN = global i32 32768, align 4
@tape = global [0 x i32] zeroinitializer, align 4
@program = global [0 x i32] zeroinitializer, align 4
@ptr = global i32 0, align 4

define void @read_program() {
entry:
  %i_0 = alloca i32, align 4
  store i32 0, i32* %i_0, align 4
  %len_1 = alloca i32, align 4
  %0 = call i32 @getint()
  store i32 %0, i32* %len_1, align 4
  br label %w_c0
w_c0:
  %1 = load i32, i32* %i_0, align 4
  %2 = load i32, i32* %len_1, align 4
  %3 = icmp slt i32 %1, %2
  br i1 %3, label %w_b0, label %w_n0
w_b0:
  %4 = load i32, i32* %i_0, align 4
  %5 = getelementptr [0 x i32], [0 x i32]* @program, i32 0, i32 %4
  %6 = call i32 @getch()
  store i32 %6, i32* %5, align 4
  %7 = load i32, i32* %i_0, align 4
  %8 = add i32 %7, 1
  store i32 %8, i32* %i_0, align 4
  br label %w_c0
w_n0:
  %9 = load i32, i32* %i_0, align 4
  %10 = getelementptr [0 x i32], [0 x i32]* @program, i32 0, i32 %9
  store i32 0, i32* %10, align 4
  ret void
}

declare i32 @getint()

declare i32 @getch()

define void @interpret(i32* %arg0) {
entry:
  %input_2 = alloca i32*, align 4
  store i32* %arg0, i32** %input_2, align 4
  %cur_char_3 = alloca i32, align 4
  %loop_4 = alloca i32, align 4
  %i_5 = alloca i32, align 4
  store i32 0, i32* %i_5, align 4
  br label %w_c0
w_c0:
  %0 = load i32*, i32** %input_2, align 4
  %1 = load i32, i32* %i_5, align 4
  %2 = getelementptr i32, i32* %0, i32 %1
  %3 = load i32, i32* %2, align 4
  %4 = icmp ne i32 %3, 0
  br i1 %4, label %w_b0, label %w_n0
w_b0:
  %5 = load i32*, i32** %input_2, align 4
  %6 = load i32, i32* %i_5, align 4
  %7 = getelementptr i32, i32* %5, i32 %6
  %8 = load i32, i32* %7, align 4
  store i32 %8, i32* %cur_char_3, align 4
  %9 = load i32, i32* %cur_char_3, align 4
  %10 = icmp eq i32 %9, 62
  br i1 %10, label %if_t1, label %if_f1
if_t1:
  %11 = load i32, i32* @ptr, align 4
  %12 = add i32 %11, 1
  store i32 %12, i32* @ptr, align 4
  br label %if_n1
if_f1:
  %13 = load i32, i32* %cur_char_3, align 4
  %14 = icmp eq i32 %13, 60
  br i1 %14, label %if_t2, label %if_f2
if_t2:
  %15 = load i32, i32* @ptr, align 4
  %16 = sub i32 %15, 1
  store i32 %16, i32* @ptr, align 4
  br label %if_n2
if_f2:
  %17 = load i32, i32* %cur_char_3, align 4
  %18 = icmp eq i32 %17, 43
  br i1 %18, label %if_t3, label %if_f3
if_t3:
  %19 = load i32, i32* @ptr, align 4
  %20 = getelementptr [0 x i32], [0 x i32]* @tape, i32 0, i32 %19
  %21 = load i32, i32* @ptr, align 4
  %22 = getelementptr [0 x i32], [0 x i32]* @tape, i32 0, i32 %21
  %23 = load i32, i32* %22, align 4
  %24 = add i32 %23, 1
  store i32 %24, i32* %20, align 4
  br label %if_n3
if_f3:
  %25 = load i32, i32* %cur_char_3, align 4
  %26 = icmp eq i32 %25, 45
  br i1 %26, label %if_t4, label %if_f4
if_t4:
  %27 = load i32, i32* @ptr, align 4
  %28 = getelementptr [0 x i32], [0 x i32]* @tape, i32 0, i32 %27
  %29 = load i32, i32* @ptr, align 4
  %30 = getelementptr [0 x i32], [0 x i32]* @tape, i32 0, i32 %29
  %31 = load i32, i32* %30, align 4
  %32 = sub i32 %31, 1
  store i32 %32, i32* %28, align 4
  br label %if_n4
if_f4:
  %33 = load i32, i32* %cur_char_3, align 4
  %34 = icmp eq i32 %33, 46
  br i1 %34, label %if_t5, label %if_f5
if_t5:
  %35 = load i32, i32* @ptr, align 4
  %36 = getelementptr [0 x i32], [0 x i32]* @tape, i32 0, i32 %35
  %37 = load i32, i32* %36, align 4
  call void @putch(i32 %37)
  br label %if_n5
if_f5:
  %38 = load i32, i32* %cur_char_3, align 4
  %39 = icmp eq i32 %38, 44
  br i1 %39, label %if_t6, label %if_f6
if_t6:
  %40 = load i32, i32* @ptr, align 4
  %41 = getelementptr [0 x i32], [0 x i32]* @tape, i32 0, i32 %40
  %42 = call i32 @getch()
  store i32 %42, i32* %41, align 4
  br label %if_n6
if_f6:
  %43 = load i32, i32* %cur_char_3, align 4
  %44 = icmp eq i32 %43, 93
  br i1 %44, label %and_next_8, label %if_n7
and_next_8:
  %45 = load i32, i32* @ptr, align 4
  %46 = getelementptr [0 x i32], [0 x i32]* @tape, i32 0, i32 %45
  %47 = load i32, i32* %46, align 4
  %48 = icmp ne i32 %47, 0
  br i1 %48, label %if_t7, label %if_n7
if_t7:
  store i32 1, i32* %loop_4, align 4
  br label %w_c9
w_c9:
  %49 = load i32, i32* %loop_4, align 4
  %50 = icmp sgt i32 %49, 0
  br i1 %50, label %w_b9, label %w_n9
w_b9:
  %51 = load i32, i32* %i_5, align 4
  %52 = sub i32 %51, 1
  store i32 %52, i32* %i_5, align 4
  %53 = load i32*, i32** %input_2, align 4
  %54 = load i32, i32* %i_5, align 4
  %55 = getelementptr i32, i32* %53, i32 %54
  %56 = load i32, i32* %55, align 4
  store i32 %56, i32* %cur_char_3, align 4
  %57 = load i32, i32* %cur_char_3, align 4
  %58 = icmp eq i32 %57, 91
  br i1 %58, label %if_t10, label %if_f10
if_t10:
  %59 = load i32, i32* %loop_4, align 4
  %60 = sub i32 %59, 1
  store i32 %60, i32* %loop_4, align 4
  br label %if_n10
if_f10:
  %61 = load i32, i32* %cur_char_3, align 4
  %62 = icmp eq i32 %61, 93
  br i1 %62, label %if_t11, label %if_n11
if_t11:
  %63 = load i32, i32* %loop_4, align 4
  %64 = add i32 %63, 1
  store i32 %64, i32* %loop_4, align 4
  br label %if_n11
if_n11:
  br label %if_n10
if_n10:
  br label %w_c9
w_n9:
  br label %if_n7
if_n7:
  br label %if_n6
if_n6:
  br label %if_n5
if_n5:
  br label %if_n4
if_n4:
  br label %if_n3
if_n3:
  br label %if_n2
if_n2:
  br label %if_n1
if_n1:
  %65 = load i32, i32* %i_5, align 4
  %66 = add i32 %65, 1
  store i32 %66, i32* %i_5, align 4
  br label %w_c0
w_n0:
  ret void
}

declare void @putch(i32)

define i32 @main() {
entry:
  call void @read_program()
  %0 = getelementptr [0 x i32], [0 x i32]* @program, i32 0, i32 0
  call void @interpret(i32* %0)
  ret i32 0
}

