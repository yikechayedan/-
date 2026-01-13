; ModuleID = 'module'
source_filename = "module"

@TAPE_LEN = global i32 65536, align 4
@BUFFER_LEN = global i32 32768, align 4
@tape = global [65536 x i32] zeroinitializer, align 4
@program = global [32768 x i32] zeroinitializer, align 4
@ptr = global i32 0, align 4

define void @read_program() {
entry:
  %var_0 = alloca i32, align 4
  store i32 0, i32* %var_0, align 4
  %var_1 = alloca i32, align 4
  %0 = call i32 @getint()
  store i32 %0, i32* %var_1, align 4
  br label %w_c0
w_c0:
  %1 = load i32, i32* %var_0, align 4
  %2 = load i32, i32* %var_1, align 4
  %3 = icmp slt i32 %1, %2
  br i1 %3, label %w_b0, label %w_n0
w_b0:
  %4 = load i32, i32* %var_0, align 4
  %5 = getelementptr [32768 x i32], [32768 x i32]* @program, i32 0, i32 %4
  %6 = load i32, i32* %5, align 4
  %7 = call i32 @getch()
  store i32 %7, i32* %5, align 4
  %8 = load i32, i32* %var_0, align 4
  %9 = load i32, i32* %var_0, align 4
  %10 = add i32 %9, 1
  store i32 %10, i32* %var_0, align 4
  br label %w_c0
w_n0:
  %11 = load i32, i32* %var_0, align 4
  %12 = getelementptr [32768 x i32], [32768 x i32]* @program, i32 0, i32 %11
  %13 = load i32, i32* %12, align 4
  store i32 0, i32* %12, align 4
  ret void
}

declare i32 @getint()

declare i32 @getch()

define void @interpret(i32* %arg0) {
entry:
  %input_2 = alloca i32*, align 4
  store i32* %arg0, i32** %input_2, align 4
  %var_3 = alloca i32, align 4
  %var_4 = alloca i32, align 4
  %var_5 = alloca i32, align 4
  store i32 0, i32* %var_5, align 4
  br label %w_c0
w_c0:
  %0 = load i32*, i32** %input_2, align 4
  %1 = load i32, i32* %var_5, align 4
  %2 = getelementptr i32, i32* %0, i32 %1
  %3 = load i32, i32* %2, align 4
  %4 = icmp ne i32 %3, 0
  br i1 %4, label %w_b0, label %w_n0
w_b0:
  %5 = load i32, i32* %var_3, align 4
  %6 = load i32*, i32** %input_2, align 4
  %7 = load i32, i32* %var_5, align 4
  %8 = getelementptr i32, i32* %6, i32 %7
  %9 = load i32, i32* %8, align 4
  store i32 %9, i32* %var_3, align 4
  %10 = load i32, i32* %var_3, align 4
  %11 = icmp eq i32 %10, 62
  br i1 %11, label %if_t1, label %if_f1
if_t1:
  %12 = load i32, i32* @ptr, align 4
  %13 = load i32, i32* @ptr, align 4
  %14 = add i32 %13, 1
  store i32 %14, i32* @ptr, align 4
  br label %if_n1
if_f1:
  %15 = load i32, i32* %var_3, align 4
  %16 = icmp eq i32 %15, 60
  br i1 %16, label %if_t2, label %if_f2
if_t2:
  %17 = load i32, i32* @ptr, align 4
  %18 = load i32, i32* @ptr, align 4
  %19 = sub i32 %18, 1
  store i32 %19, i32* @ptr, align 4
  br label %if_n2
if_f2:
  %20 = load i32, i32* %var_3, align 4
  %21 = icmp eq i32 %20, 43
  br i1 %21, label %if_t3, label %if_f3
if_t3:
  %22 = load i32, i32* @ptr, align 4
  %23 = getelementptr [65536 x i32], [65536 x i32]* @tape, i32 0, i32 %22
  %24 = load i32, i32* %23, align 4
  %25 = load i32, i32* @ptr, align 4
  %26 = getelementptr [65536 x i32], [65536 x i32]* @tape, i32 0, i32 %25
  %27 = load i32, i32* %26, align 4
  %28 = add i32 %27, 1
  store i32 %28, i32* %23, align 4
  br label %if_n3
if_f3:
  %29 = load i32, i32* %var_3, align 4
  %30 = icmp eq i32 %29, 45
  br i1 %30, label %if_t4, label %if_f4
if_t4:
  %31 = load i32, i32* @ptr, align 4
  %32 = getelementptr [65536 x i32], [65536 x i32]* @tape, i32 0, i32 %31
  %33 = load i32, i32* %32, align 4
  %34 = load i32, i32* @ptr, align 4
  %35 = getelementptr [65536 x i32], [65536 x i32]* @tape, i32 0, i32 %34
  %36 = load i32, i32* %35, align 4
  %37 = sub i32 %36, 1
  store i32 %37, i32* %32, align 4
  br label %if_n4
if_f4:
  %38 = load i32, i32* %var_3, align 4
  %39 = icmp eq i32 %38, 46
  br i1 %39, label %if_t5, label %if_f5
if_t5:
  %40 = load i32, i32* @ptr, align 4
  %41 = getelementptr [65536 x i32], [65536 x i32]* @tape, i32 0, i32 %40
  %42 = load i32, i32* %41, align 4
  call void @putch(i32 %42)
  br label %if_n5
if_f5:
  %43 = load i32, i32* %var_3, align 4
  %44 = icmp eq i32 %43, 44
  br i1 %44, label %if_t6, label %if_f6
if_t6:
  %45 = load i32, i32* @ptr, align 4
  %46 = getelementptr [65536 x i32], [65536 x i32]* @tape, i32 0, i32 %45
  %47 = load i32, i32* %46, align 4
  %48 = call i32 @getch()
  store i32 %48, i32* %46, align 4
  br label %if_n6
if_f6:
  %49 = load i32, i32* %var_3, align 4
  %50 = icmp eq i32 %49, 93
  br i1 %50, label %and_next_8, label %if_n7
and_next_8:
  %51 = load i32, i32* @ptr, align 4
  %52 = getelementptr [65536 x i32], [65536 x i32]* @tape, i32 0, i32 %51
  %53 = load i32, i32* %52, align 4
  %54 = icmp ne i32 %53, 0
  br i1 %54, label %if_t7, label %if_n7
if_t7:
  %55 = load i32, i32* %var_4, align 4
  store i32 1, i32* %var_4, align 4
  br label %w_c9
w_c9:
  %56 = load i32, i32* %var_4, align 4
  %57 = icmp sgt i32 %56, 0
  br i1 %57, label %w_b9, label %w_n9
w_b9:
  %58 = load i32, i32* %var_5, align 4
  %59 = load i32, i32* %var_5, align 4
  %60 = sub i32 %59, 1
  store i32 %60, i32* %var_5, align 4
  %61 = load i32, i32* %var_3, align 4
  %62 = load i32*, i32** %input_2, align 4
  %63 = load i32, i32* %var_5, align 4
  %64 = getelementptr i32, i32* %62, i32 %63
  %65 = load i32, i32* %64, align 4
  store i32 %65, i32* %var_3, align 4
  %66 = load i32, i32* %var_3, align 4
  %67 = icmp eq i32 %66, 91
  br i1 %67, label %if_t10, label %if_f10
if_t10:
  %68 = load i32, i32* %var_4, align 4
  %69 = load i32, i32* %var_4, align 4
  %70 = sub i32 %69, 1
  store i32 %70, i32* %var_4, align 4
  br label %if_n10
if_f10:
  %71 = load i32, i32* %var_3, align 4
  %72 = icmp eq i32 %71, 93
  br i1 %72, label %if_t11, label %if_n11
if_t11:
  %73 = load i32, i32* %var_4, align 4
  %74 = load i32, i32* %var_4, align 4
  %75 = add i32 %74, 1
  store i32 %75, i32* %var_4, align 4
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
  %76 = load i32, i32* %var_5, align 4
  %77 = load i32, i32* %var_5, align 4
  %78 = add i32 %77, 1
  store i32 %78, i32* %var_5, align 4
  br label %w_c0
w_n0:
  ret void
}

declare void @putch(i32)

define i32 @main() {
entry:
  call void @read_program()
  %0 = getelementptr [32768 x i32], [32768 x i32]* @program, i32 0, i32 0
  call void @interpret(i32* %0)
  ret i32 0
}

