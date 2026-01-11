; ModuleID = 'moudle'
source_filename = "moudle"

@TAPE_LEN = global i32 65536, align 4
@BUFFER_LEN = global i32 32768, align 4
@tape = global [0 x i32] zeroinitializer, align 4
@program = global [0 x i32] zeroinitializer, align 4
@ptr = global i32 0, align 4

define void @read_program() {
entry:
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  %len = alloca i32, align 4
  %0 = call i32 @getint()
  store i32 %0, i32* %len, align 4
  br label %w_c0
w_c0:
  %1 = load i32, i32* %i, align 4
  %2 = load i32, i32* %len, align 4
  %3 = icmp slt i32 %1, %2
  br i1 %3, label %w_b0, label %w_n0
w_b0:
  %4 = load i32, i32* %i, align 4
  %5 = getelementptr [0 x i32], [0 x i32]* @program, i32 0, i32 %4
  %6 = call i32 @getch()
  store i32 %6, i32* %5, align 4
  %7 = load i32, i32* %i, align 4
  %8 = add i32 %7, 1
  store i32 %8, i32* %i, align 4
  br label %w_c0
w_n0:
  %9 = load i32, i32* %i, align 4
  %10 = getelementptr [0 x i32], [0 x i32]* @program, i32 0, i32 %9
  store i32 0, i32* %10, align 4
  ret void
}

declare i32 @getint()

declare i32 @getch()

define void @interpret(i32* %arg0) {
entry:
  %input = alloca i32*, align 4
  store i32* %arg0, i32** %input, align 4
  %cur_char = alloca i32, align 4
  %loop = alloca i32, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %i, align 4
  %1 = getelementptr i32*, i32** %input, i32 %0
  %2 = load i32*, i32** %1, align 4
  br i1 %2, label %w_b0, label %w_n0
w_b0:
  %3 = load i32, i32* %i, align 4
  %4 = getelementptr i32*, i32** %input, i32 %3
  %5 = load i32*, i32** %4, align 4
  store i32* %5, i32* %cur_char, align 4
  %6 = load i32, i32* %cur_char, align 4
  %7 = icmp eq i32 %6, 62
  br i1 %7, label %if_t1, label %if_f1
if_t1:
  %8 = load i32, i32* @ptr, align 4
  %9 = add i32 %8, 1
  store i32 %9, i32* @ptr, align 4
  br label %if_n1
if_f1:
  %10 = load i32, i32* %cur_char, align 4
  %11 = icmp eq i32 %10, 60
  br i1 %11, label %if_t2, label %if_f2
if_t2:
  %12 = load i32, i32* @ptr, align 4
  %13 = sub i32 %12, 1
  store i32 %13, i32* @ptr, align 4
  br label %if_n2
if_f2:
  %14 = load i32, i32* %cur_char, align 4
  %15 = icmp eq i32 %14, 43
  br i1 %15, label %if_t3, label %if_f3
if_t3:
  %16 = load i32, i32* @ptr, align 4
  %17 = getelementptr [0 x i32], [0 x i32]* @tape, i32 0, i32 %16
  %18 = load i32, i32* @ptr, align 4
  %19 = getelementptr [0 x i32], [0 x i32]* @tape, i32 0, i32 %18
  %20 = load i32, i32* %19, align 4
  %21 = add i32 %20, 1
  store i32 %21, i32* %17, align 4
  br label %if_n3
if_f3:
  %22 = load i32, i32* %cur_char, align 4
  %23 = icmp eq i32 %22, 45
  br i1 %23, label %if_t4, label %if_f4
if_t4:
  %24 = load i32, i32* @ptr, align 4
  %25 = getelementptr [0 x i32], [0 x i32]* @tape, i32 0, i32 %24
  %26 = load i32, i32* @ptr, align 4
  %27 = getelementptr [0 x i32], [0 x i32]* @tape, i32 0, i32 %26
  %28 = load i32, i32* %27, align 4
  %29 = sub i32 %28, 1
  store i32 %29, i32* %25, align 4
  br label %if_n4
if_f4:
  %30 = load i32, i32* %cur_char, align 4
  %31 = icmp eq i32 %30, 46
  br i1 %31, label %if_t5, label %if_f5
if_t5:
  %32 = load i32, i32* @ptr, align 4
  %33 = getelementptr [0 x i32], [0 x i32]* @tape, i32 0, i32 %32
  %34 = load i32, i32* %33, align 4
  call void @putch(i32 %34)
  br label %if_n5
if_f5:
  %36 = load i32, i32* %cur_char, align 4
  %37 = icmp eq i32 %36, 44
  br i1 %37, label %if_t6, label %if_f6
if_t6:
  %38 = load i32, i32* @ptr, align 4
  %39 = getelementptr [0 x i32], [0 x i32]* @tape, i32 0, i32 %38
  %40 = call i32 @getch()
  store i32 %40, i32* %39, align 4
  br label %if_n6
if_f6:
  %41 = load i32, i32* %cur_char, align 4
  %42 = icmp eq i32 %41, 93
  %43 = load i32, i32* @ptr, align 4
  %44 = getelementptr [0 x i32], [0 x i32]* @tape, i32 0, i32 %43
  %45 = load i32, i32* %44, align 4
  %46 = icmp ne i32 %45, 0
  %47 = and i1 %42, %46
  br i1 %47, label %if_t7, label %if_n7
if_t7:
  store i32 1, i32* %loop, align 4
  br label %w_c8
w_c8:
  %48 = load i32, i32* %loop, align 4
  %49 = icmp sgt i32 %48, 0
  br i1 %49, label %w_b8, label %w_n8
w_b8:
  %50 = load i32, i32* %i, align 4
  %51 = sub i32 %50, 1
  store i32 %51, i32* %i, align 4
  %52 = load i32, i32* %i, align 4
  %53 = getelementptr i32*, i32** %input, i32 %52
  %54 = load i32*, i32** %53, align 4
  store i32* %54, i32* %cur_char, align 4
  %55 = load i32, i32* %cur_char, align 4
  %56 = icmp eq i32 %55, 91
  br i1 %56, label %if_t9, label %if_f9
if_t9:
  %57 = load i32, i32* %loop, align 4
  %58 = sub i32 %57, 1
  store i32 %58, i32* %loop, align 4
  br label %if_n9
if_f9:
  %59 = load i32, i32* %cur_char, align 4
  %60 = icmp eq i32 %59, 93
  br i1 %60, label %if_t10, label %if_n10
if_t10:
  %61 = load i32, i32* %loop, align 4
  %62 = add i32 %61, 1
  store i32 %62, i32* %loop, align 4
  br label %if_n10
if_n10:
  br label %if_n9
if_n9:
  br label %w_c8
w_n8:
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
  %63 = load i32, i32* %i, align 4
  %64 = add i32 %63, 1
  store i32 %64, i32* %i, align 4
  br label %w_c0
w_n0:
  ret void
}

declare void @putch(i32)

define i32 @main() {
entry:
  call void @read_program()
  %1 = getelementptr [0 x i32], [0 x i32]* @program, i32 0, i32 0
  call void @interpret(i32* %1)
  ret i32 0
}

