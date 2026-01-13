; ModuleID = 'module'
source_filename = "module"

@ints = global [10000 x i32] zeroinitializer, align 4
@intt = global i32 zeroinitializer, align 4
@chas = global [10000 x i32] zeroinitializer, align 4
@chat = global i32 zeroinitializer, align 4
@i = global i32 0, align 4
@ii = global i32 1, align 4
@c = global i32 zeroinitializer, align 4
@get = global [10000 x i32] zeroinitializer, align 4
@get2 = global [10000 x i32] zeroinitializer, align 4

define i32 @isdigit(i32 %arg0) {
entry:
  %x_0 = alloca i32, align 4
  store i32 %arg0, i32* %x_0, align 4
  %0 = load i32, i32* %x_0, align 4
  %1 = icmp sge i32 %0, 48
  br i1 %1, label %and_next_1, label %if_n0
and_next_1:
  %2 = load i32, i32* %x_0, align 4
  %3 = icmp sle i32 %2, 57
  br i1 %3, label %if_t0, label %if_n0
if_t0:
  ret i32 1
if_n0:
  ret i32 0
}

define i32 @power(i32 %arg0, i32 %arg1) {
entry:
  %b_1 = alloca i32, align 4
  store i32 %arg0, i32* %b_1, align 4
  %a_2 = alloca i32, align 4
  store i32 %arg1, i32* %a_2, align 4
  %var_3 = alloca i32, align 4
  store i32 1, i32* %var_3, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %a_2, align 4
  %1 = icmp ne i32 %0, 0
  br i1 %1, label %w_b0, label %w_n0
w_b0:
  %2 = load i32, i32* %var_3, align 4
  %3 = load i32, i32* %var_3, align 4
  %4 = load i32, i32* %b_1, align 4
  %5 = mul i32 %3, %4
  store i32 %5, i32* %var_3, align 4
  %6 = load i32, i32* %a_2, align 4
  %7 = load i32, i32* %a_2, align 4
  %8 = sub i32 %7, 1
  store i32 %8, i32* %a_2, align 4
  br label %w_c0
w_n0:
  %9 = load i32, i32* %var_3, align 4
  ret i32 %9
}

define i32 @getstr(i32* %arg0) {
entry:
  %get_4 = alloca i32*, align 4
  store i32* %arg0, i32** %get_4, align 4
  %var_5 = alloca i32, align 4
  %0 = call i32 @getch()
  store i32 %0, i32* %var_5, align 4
  %var_6 = alloca i32, align 4
  store i32 0, i32* %var_6, align 4
  br label %w_c0
w_c0:
  %1 = load i32, i32* %var_5, align 4
  %2 = icmp ne i32 %1, 13
  br i1 %2, label %and_next_1, label %w_n0
and_next_1:
  %3 = load i32, i32* %var_5, align 4
  %4 = icmp ne i32 %3, 10
  br i1 %4, label %w_b0, label %w_n0
w_b0:
  %5 = load i32*, i32** %get_4, align 4
  %6 = load i32, i32* %var_6, align 4
  %7 = getelementptr i32, i32* %5, i32 %6
  %8 = load i32, i32* %7, align 4
  %9 = load i32, i32* %var_5, align 4
  store i32 %9, i32* %7, align 4
  %10 = load i32, i32* %var_6, align 4
  %11 = load i32, i32* %var_6, align 4
  %12 = add i32 %11, 1
  store i32 %12, i32* %var_6, align 4
  %13 = load i32, i32* %var_5, align 4
  %14 = call i32 @getch()
  store i32 %14, i32* %var_5, align 4
  br label %w_c0
w_n0:
  %15 = load i32, i32* %var_6, align 4
  ret i32 %15
}

declare i32 @getch()

define void @intpush(i32 %arg0) {
entry:
  %x_7 = alloca i32, align 4
  store i32 %arg0, i32* %x_7, align 4
  %0 = load i32, i32* @intt, align 4
  %1 = load i32, i32* @intt, align 4
  %2 = add i32 %1, 1
  store i32 %2, i32* @intt, align 4
  %3 = load i32, i32* @intt, align 4
  %4 = getelementptr [10000 x i32], [10000 x i32]* @ints, i32 0, i32 %3
  %5 = load i32, i32* %4, align 4
  %6 = load i32, i32* %x_7, align 4
  store i32 %6, i32* %4, align 4
  ret void
}

define void @chapush(i32 %arg0) {
entry:
  %x_8 = alloca i32, align 4
  store i32 %arg0, i32* %x_8, align 4
  %0 = load i32, i32* @chat, align 4
  %1 = load i32, i32* @chat, align 4
  %2 = add i32 %1, 1
  store i32 %2, i32* @chat, align 4
  %3 = load i32, i32* @chat, align 4
  %4 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %3
  %5 = load i32, i32* %4, align 4
  %6 = load i32, i32* %x_8, align 4
  store i32 %6, i32* %4, align 4
  ret void
}

define i32 @intpop() {
entry:
  %0 = load i32, i32* @intt, align 4
  %1 = load i32, i32* @intt, align 4
  %2 = sub i32 %1, 1
  store i32 %2, i32* @intt, align 4
  %3 = load i32, i32* @intt, align 4
  %4 = add i32 %3, 1
  %5 = getelementptr [10000 x i32], [10000 x i32]* @ints, i32 0, i32 %4
  %6 = load i32, i32* %5, align 4
  ret i32 %6
}

define i32 @chapop() {
entry:
  %0 = load i32, i32* @chat, align 4
  %1 = load i32, i32* @chat, align 4
  %2 = sub i32 %1, 1
  store i32 %2, i32* @chat, align 4
  %3 = load i32, i32* @chat, align 4
  %4 = add i32 %3, 1
  %5 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %4
  %6 = load i32, i32* %5, align 4
  ret i32 %6
}

define void @intadd(i32 %arg0) {
entry:
  %x_9 = alloca i32, align 4
  store i32 %arg0, i32* %x_9, align 4
  %0 = load i32, i32* @intt, align 4
  %1 = getelementptr [10000 x i32], [10000 x i32]* @ints, i32 0, i32 %0
  %2 = load i32, i32* %1, align 4
  %3 = load i32, i32* @intt, align 4
  %4 = getelementptr [10000 x i32], [10000 x i32]* @ints, i32 0, i32 %3
  %5 = load i32, i32* %4, align 4
  %6 = mul i32 %5, 10
  store i32 %6, i32* %1, align 4
  %7 = load i32, i32* @intt, align 4
  %8 = getelementptr [10000 x i32], [10000 x i32]* @ints, i32 0, i32 %7
  %9 = load i32, i32* %8, align 4
  %10 = load i32, i32* @intt, align 4
  %11 = getelementptr [10000 x i32], [10000 x i32]* @ints, i32 0, i32 %10
  %12 = load i32, i32* %11, align 4
  %13 = load i32, i32* %x_9, align 4
  %14 = add i32 %12, %13
  store i32 %14, i32* %8, align 4
  ret void
}

define i32 @find() {
entry:
  %0 = load i32, i32* @c, align 4
  %1 = call i32 @chapop()
  store i32 %1, i32* @c, align 4
  %2 = load i32, i32* @ii, align 4
  %3 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %2
  %4 = load i32, i32* %3, align 4
  store i32 32, i32* %3, align 4
  %5 = load i32, i32* @ii, align 4
  %6 = add i32 %5, 1
  %7 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %6
  %8 = load i32, i32* %7, align 4
  %9 = load i32, i32* @c, align 4
  store i32 %9, i32* %7, align 4
  %10 = load i32, i32* @ii, align 4
  %11 = load i32, i32* @ii, align 4
  %12 = add i32 %11, 2
  store i32 %12, i32* @ii, align 4
  %13 = load i32, i32* @chat, align 4
  %14 = icmp eq i32 %13, 0
  br i1 %14, label %if_t0, label %if_n0
if_t0:
  ret i32 0
if_n0:
  ret i32 1
}

define i32 @main() {
entry:
  %0 = load i32, i32* @intt, align 4
  store i32 0, i32* @intt, align 4
  %1 = load i32, i32* @chat, align 4
  store i32 0, i32* @chat, align 4
  %var_10 = alloca i32, align 4
  %2 = getelementptr [10000 x i32], [10000 x i32]* @get, i32 0, i32 0
  %3 = call i32 @getstr(i32* %2)
  store i32 %3, i32* %var_10, align 4
  br label %w_c0
w_c0:
  %4 = load i32, i32* @i, align 4
  %5 = load i32, i32* %var_10, align 4
  %6 = icmp slt i32 %4, %5
  br i1 %6, label %w_b0, label %w_n0
w_b0:
  %7 = load i32, i32* @i, align 4
  %8 = getelementptr [10000 x i32], [10000 x i32]* @get, i32 0, i32 %7
  %9 = load i32, i32* %8, align 4
  %10 = call i32 @isdigit(i32 %9)
  %11 = icmp eq i32 %10, 1
  br i1 %11, label %if_t1, label %if_f1
if_t1:
  %12 = load i32, i32* @ii, align 4
  %13 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %12
  %14 = load i32, i32* %13, align 4
  %15 = load i32, i32* @i, align 4
  %16 = getelementptr [10000 x i32], [10000 x i32]* @get, i32 0, i32 %15
  %17 = load i32, i32* %16, align 4
  store i32 %17, i32* %13, align 4
  %18 = load i32, i32* @ii, align 4
  %19 = load i32, i32* @ii, align 4
  %20 = add i32 %19, 1
  store i32 %20, i32* @ii, align 4
  br label %if_n1
if_f1:
  %21 = load i32, i32* @i, align 4
  %22 = getelementptr [10000 x i32], [10000 x i32]* @get, i32 0, i32 %21
  %23 = load i32, i32* %22, align 4
  %24 = icmp eq i32 %23, 40
  br i1 %24, label %if_t2, label %if_n2
if_t2:
  call void @chapush(i32 40)
  br label %if_n2
if_n2:
  %25 = load i32, i32* @i, align 4
  %26 = getelementptr [10000 x i32], [10000 x i32]* @get, i32 0, i32 %25
  %27 = load i32, i32* %26, align 4
  %28 = icmp eq i32 %27, 94
  br i1 %28, label %if_t3, label %if_n3
if_t3:
  call void @chapush(i32 94)
  br label %if_n3
if_n3:
  %29 = load i32, i32* @i, align 4
  %30 = getelementptr [10000 x i32], [10000 x i32]* @get, i32 0, i32 %29
  %31 = load i32, i32* %30, align 4
  %32 = icmp eq i32 %31, 41
  br i1 %32, label %if_t4, label %if_n4
if_t4:
  %33 = load i32, i32* @c, align 4
  %34 = call i32 @chapop()
  store i32 %34, i32* @c, align 4
  br label %w_c5
w_c5:
  %35 = load i32, i32* @c, align 4
  %36 = icmp ne i32 %35, 40
  br i1 %36, label %w_b5, label %w_n5
w_b5:
  %37 = load i32, i32* @ii, align 4
  %38 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %37
  %39 = load i32, i32* %38, align 4
  store i32 32, i32* %38, align 4
  %40 = load i32, i32* @ii, align 4
  %41 = add i32 %40, 1
  %42 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %41
  %43 = load i32, i32* %42, align 4
  %44 = load i32, i32* @c, align 4
  store i32 %44, i32* %42, align 4
  %45 = load i32, i32* @ii, align 4
  %46 = load i32, i32* @ii, align 4
  %47 = add i32 %46, 2
  store i32 %47, i32* @ii, align 4
  %48 = load i32, i32* @c, align 4
  %49 = call i32 @chapop()
  store i32 %49, i32* @c, align 4
  br label %w_c5
w_n5:
  br label %if_n4
if_n4:
  %50 = load i32, i32* @i, align 4
  %51 = getelementptr [10000 x i32], [10000 x i32]* @get, i32 0, i32 %50
  %52 = load i32, i32* %51, align 4
  %53 = icmp eq i32 %52, 43
  br i1 %53, label %if_t6, label %if_n6
if_t6:
  br label %w_c7
w_c7:
  %54 = load i32, i32* @chat, align 4
  %55 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %54
  %56 = load i32, i32* %55, align 4
  %57 = icmp eq i32 %56, 43
  br i1 %57, label %w_b7, label %or_next_12
or_next_12:
  %58 = load i32, i32* @chat, align 4
  %59 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %58
  %60 = load i32, i32* %59, align 4
  %61 = icmp eq i32 %60, 45
  br i1 %61, label %w_b7, label %or_next_11
or_next_11:
  %62 = load i32, i32* @chat, align 4
  %63 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %62
  %64 = load i32, i32* %63, align 4
  %65 = icmp eq i32 %64, 42
  br i1 %65, label %w_b7, label %or_next_10
or_next_10:
  %66 = load i32, i32* @chat, align 4
  %67 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %66
  %68 = load i32, i32* %67, align 4
  %69 = icmp eq i32 %68, 47
  br i1 %69, label %w_b7, label %or_next_9
or_next_9:
  %70 = load i32, i32* @chat, align 4
  %71 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %70
  %72 = load i32, i32* %71, align 4
  %73 = icmp eq i32 %72, 37
  br i1 %73, label %w_b7, label %or_next_8
or_next_8:
  %74 = load i32, i32* @chat, align 4
  %75 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %74
  %76 = load i32, i32* %75, align 4
  %77 = icmp eq i32 %76, 94
  br i1 %77, label %w_b7, label %w_n7
w_b7:
  %78 = call i32 @find()
  %79 = icmp eq i32 %78, 0
  br i1 %79, label %if_t13, label %if_n13
if_t13:
  br label %w_n7
if_n13:
  br label %w_c7
w_n7:
  call void @chapush(i32 43)
  br label %if_n6
if_n6:
  %80 = load i32, i32* @i, align 4
  %81 = getelementptr [10000 x i32], [10000 x i32]* @get, i32 0, i32 %80
  %82 = load i32, i32* %81, align 4
  %83 = icmp eq i32 %82, 45
  br i1 %83, label %if_t14, label %if_n14
if_t14:
  br label %w_c15
w_c15:
  %84 = load i32, i32* @chat, align 4
  %85 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %84
  %86 = load i32, i32* %85, align 4
  %87 = icmp eq i32 %86, 43
  br i1 %87, label %w_b15, label %or_next_20
or_next_20:
  %88 = load i32, i32* @chat, align 4
  %89 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %88
  %90 = load i32, i32* %89, align 4
  %91 = icmp eq i32 %90, 45
  br i1 %91, label %w_b15, label %or_next_19
or_next_19:
  %92 = load i32, i32* @chat, align 4
  %93 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %92
  %94 = load i32, i32* %93, align 4
  %95 = icmp eq i32 %94, 42
  br i1 %95, label %w_b15, label %or_next_18
or_next_18:
  %96 = load i32, i32* @chat, align 4
  %97 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %96
  %98 = load i32, i32* %97, align 4
  %99 = icmp eq i32 %98, 47
  br i1 %99, label %w_b15, label %or_next_17
or_next_17:
  %100 = load i32, i32* @chat, align 4
  %101 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %100
  %102 = load i32, i32* %101, align 4
  %103 = icmp eq i32 %102, 37
  br i1 %103, label %w_b15, label %or_next_16
or_next_16:
  %104 = load i32, i32* @chat, align 4
  %105 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %104
  %106 = load i32, i32* %105, align 4
  %107 = icmp eq i32 %106, 94
  br i1 %107, label %w_b15, label %w_n15
w_b15:
  %108 = call i32 @find()
  %109 = icmp eq i32 %108, 0
  br i1 %109, label %if_t21, label %if_n21
if_t21:
  br label %w_n15
if_n21:
  br label %w_c15
w_n15:
  call void @chapush(i32 45)
  br label %if_n14
if_n14:
  %110 = load i32, i32* @i, align 4
  %111 = getelementptr [10000 x i32], [10000 x i32]* @get, i32 0, i32 %110
  %112 = load i32, i32* %111, align 4
  %113 = icmp eq i32 %112, 42
  br i1 %113, label %if_t22, label %if_n22
if_t22:
  br label %w_c23
w_c23:
  %114 = load i32, i32* @chat, align 4
  %115 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %114
  %116 = load i32, i32* %115, align 4
  %117 = icmp eq i32 %116, 42
  br i1 %117, label %w_b23, label %or_next_26
or_next_26:
  %118 = load i32, i32* @chat, align 4
  %119 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %118
  %120 = load i32, i32* %119, align 4
  %121 = icmp eq i32 %120, 47
  br i1 %121, label %w_b23, label %or_next_25
or_next_25:
  %122 = load i32, i32* @chat, align 4
  %123 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %122
  %124 = load i32, i32* %123, align 4
  %125 = icmp eq i32 %124, 37
  br i1 %125, label %w_b23, label %or_next_24
or_next_24:
  %126 = load i32, i32* @chat, align 4
  %127 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %126
  %128 = load i32, i32* %127, align 4
  %129 = icmp eq i32 %128, 94
  br i1 %129, label %w_b23, label %w_n23
w_b23:
  %130 = call i32 @find()
  %131 = icmp eq i32 %130, 0
  br i1 %131, label %if_t27, label %if_n27
if_t27:
  br label %w_n23
if_n27:
  br label %w_c23
w_n23:
  call void @chapush(i32 42)
  br label %if_n22
if_n22:
  %132 = load i32, i32* @i, align 4
  %133 = getelementptr [10000 x i32], [10000 x i32]* @get, i32 0, i32 %132
  %134 = load i32, i32* %133, align 4
  %135 = icmp eq i32 %134, 47
  br i1 %135, label %if_t28, label %if_n28
if_t28:
  br label %w_c29
w_c29:
  %136 = load i32, i32* @chat, align 4
  %137 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %136
  %138 = load i32, i32* %137, align 4
  %139 = icmp eq i32 %138, 42
  br i1 %139, label %w_b29, label %or_next_32
or_next_32:
  %140 = load i32, i32* @chat, align 4
  %141 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %140
  %142 = load i32, i32* %141, align 4
  %143 = icmp eq i32 %142, 47
  br i1 %143, label %w_b29, label %or_next_31
or_next_31:
  %144 = load i32, i32* @chat, align 4
  %145 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %144
  %146 = load i32, i32* %145, align 4
  %147 = icmp eq i32 %146, 37
  br i1 %147, label %w_b29, label %or_next_30
or_next_30:
  %148 = load i32, i32* @chat, align 4
  %149 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %148
  %150 = load i32, i32* %149, align 4
  %151 = icmp eq i32 %150, 94
  br i1 %151, label %w_b29, label %w_n29
w_b29:
  %152 = call i32 @find()
  %153 = icmp eq i32 %152, 0
  br i1 %153, label %if_t33, label %if_n33
if_t33:
  br label %w_n29
if_n33:
  br label %w_c29
w_n29:
  call void @chapush(i32 47)
  br label %if_n28
if_n28:
  %154 = load i32, i32* @i, align 4
  %155 = getelementptr [10000 x i32], [10000 x i32]* @get, i32 0, i32 %154
  %156 = load i32, i32* %155, align 4
  %157 = icmp eq i32 %156, 37
  br i1 %157, label %if_t34, label %if_n34
if_t34:
  br label %w_c35
w_c35:
  %158 = load i32, i32* @chat, align 4
  %159 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %158
  %160 = load i32, i32* %159, align 4
  %161 = icmp eq i32 %160, 42
  br i1 %161, label %w_b35, label %or_next_38
or_next_38:
  %162 = load i32, i32* @chat, align 4
  %163 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %162
  %164 = load i32, i32* %163, align 4
  %165 = icmp eq i32 %164, 47
  br i1 %165, label %w_b35, label %or_next_37
or_next_37:
  %166 = load i32, i32* @chat, align 4
  %167 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %166
  %168 = load i32, i32* %167, align 4
  %169 = icmp eq i32 %168, 37
  br i1 %169, label %w_b35, label %or_next_36
or_next_36:
  %170 = load i32, i32* @chat, align 4
  %171 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %170
  %172 = load i32, i32* %171, align 4
  %173 = icmp eq i32 %172, 94
  br i1 %173, label %w_b35, label %w_n35
w_b35:
  %174 = call i32 @find()
  %175 = icmp eq i32 %174, 0
  br i1 %175, label %if_t39, label %if_n39
if_t39:
  br label %w_n35
if_n39:
  br label %w_c35
w_n35:
  call void @chapush(i32 37)
  br label %if_n34
if_n34:
  %176 = load i32, i32* @ii, align 4
  %177 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %176
  %178 = load i32, i32* %177, align 4
  store i32 32, i32* %177, align 4
  %179 = load i32, i32* @ii, align 4
  %180 = load i32, i32* @ii, align 4
  %181 = add i32 %180, 1
  store i32 %181, i32* @ii, align 4
  br label %if_n1
if_n1:
  %182 = load i32, i32* @i, align 4
  %183 = load i32, i32* @i, align 4
  %184 = add i32 %183, 1
  store i32 %184, i32* @i, align 4
  br label %w_c0
w_n0:
  br label %w_c40
w_c40:
  %185 = load i32, i32* @chat, align 4
  %186 = icmp sgt i32 %185, 0
  br i1 %186, label %w_b40, label %w_n40
w_b40:
  %var_11 = alloca i32, align 4
  %187 = call i32 @chapop()
  store i32 %187, i32* %var_11, align 4
  %188 = load i32, i32* @ii, align 4
  %189 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %188
  %190 = load i32, i32* %189, align 4
  store i32 32, i32* %189, align 4
  %191 = load i32, i32* @ii, align 4
  %192 = add i32 %191, 1
  %193 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %192
  %194 = load i32, i32* %193, align 4
  %195 = load i32, i32* %var_11, align 4
  store i32 %195, i32* %193, align 4
  %196 = load i32, i32* @ii, align 4
  %197 = load i32, i32* @ii, align 4
  %198 = add i32 %197, 2
  store i32 %198, i32* @ii, align 4
  br label %w_c40
w_n40:
  %199 = load i32, i32* @ii, align 4
  %200 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %199
  %201 = load i32, i32* %200, align 4
  store i32 64, i32* %200, align 4
  %202 = load i32, i32* @i, align 4
  store i32 1, i32* @i, align 4
  br label %w_c41
w_c41:
  %203 = load i32, i32* @i, align 4
  %204 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %203
  %205 = load i32, i32* %204, align 4
  %206 = icmp ne i32 %205, 64
  br i1 %206, label %w_b41, label %w_n41
w_b41:
  %207 = load i32, i32* @i, align 4
  %208 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %207
  %209 = load i32, i32* %208, align 4
  %210 = icmp eq i32 %209, 43
  br i1 %210, label %if_t42, label %or_next_47
or_next_47:
  %211 = load i32, i32* @i, align 4
  %212 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %211
  %213 = load i32, i32* %212, align 4
  %214 = icmp eq i32 %213, 45
  br i1 %214, label %if_t42, label %or_next_46
or_next_46:
  %215 = load i32, i32* @i, align 4
  %216 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %215
  %217 = load i32, i32* %216, align 4
  %218 = icmp eq i32 %217, 42
  br i1 %218, label %if_t42, label %or_next_45
or_next_45:
  %219 = load i32, i32* @i, align 4
  %220 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %219
  %221 = load i32, i32* %220, align 4
  %222 = icmp eq i32 %221, 47
  br i1 %222, label %if_t42, label %or_next_44
or_next_44:
  %223 = load i32, i32* @i, align 4
  %224 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %223
  %225 = load i32, i32* %224, align 4
  %226 = icmp eq i32 %225, 37
  br i1 %226, label %if_t42, label %or_next_43
or_next_43:
  %227 = load i32, i32* @i, align 4
  %228 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %227
  %229 = load i32, i32* %228, align 4
  %230 = icmp eq i32 %229, 94
  br i1 %230, label %if_t42, label %if_f42
if_t42:
  %var_12 = alloca i32, align 4
  %231 = call i32 @intpop()
  store i32 %231, i32* %var_12, align 4
  %var_13 = alloca i32, align 4
  %232 = call i32 @intpop()
  store i32 %232, i32* %var_13, align 4
  %var_14 = alloca i32, align 4
  %233 = load i32, i32* @i, align 4
  %234 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %233
  %235 = load i32, i32* %234, align 4
  %236 = icmp eq i32 %235, 43
  br i1 %236, label %if_t48, label %if_n48
if_t48:
  %237 = load i32, i32* %var_14, align 4
  %238 = load i32, i32* %var_12, align 4
  %239 = load i32, i32* %var_13, align 4
  %240 = add i32 %238, %239
  store i32 %240, i32* %var_14, align 4
  br label %if_n48
if_n48:
  %241 = load i32, i32* @i, align 4
  %242 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %241
  %243 = load i32, i32* %242, align 4
  %244 = icmp eq i32 %243, 45
  br i1 %244, label %if_t49, label %if_n49
if_t49:
  %245 = load i32, i32* %var_14, align 4
  %246 = load i32, i32* %var_13, align 4
  %247 = load i32, i32* %var_12, align 4
  %248 = sub i32 %246, %247
  store i32 %248, i32* %var_14, align 4
  br label %if_n49
if_n49:
  %249 = load i32, i32* @i, align 4
  %250 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %249
  %251 = load i32, i32* %250, align 4
  %252 = icmp eq i32 %251, 42
  br i1 %252, label %if_t50, label %if_n50
if_t50:
  %253 = load i32, i32* %var_14, align 4
  %254 = load i32, i32* %var_12, align 4
  %255 = load i32, i32* %var_13, align 4
  %256 = mul i32 %254, %255
  store i32 %256, i32* %var_14, align 4
  br label %if_n50
if_n50:
  %257 = load i32, i32* @i, align 4
  %258 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %257
  %259 = load i32, i32* %258, align 4
  %260 = icmp eq i32 %259, 47
  br i1 %260, label %if_t51, label %if_n51
if_t51:
  %261 = load i32, i32* %var_14, align 4
  %262 = load i32, i32* %var_13, align 4
  %263 = load i32, i32* %var_12, align 4
  %264 = sdiv i32 %262, %263
  store i32 %264, i32* %var_14, align 4
  br label %if_n51
if_n51:
  %265 = load i32, i32* @i, align 4
  %266 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %265
  %267 = load i32, i32* %266, align 4
  %268 = icmp eq i32 %267, 37
  br i1 %268, label %if_t52, label %if_n52
if_t52:
  %269 = load i32, i32* %var_14, align 4
  %270 = load i32, i32* %var_13, align 4
  %271 = load i32, i32* %var_12, align 4
  %272 = srem i32 %270, %271
  store i32 %272, i32* %var_14, align 4
  br label %if_n52
if_n52:
  %273 = load i32, i32* @i, align 4
  %274 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %273
  %275 = load i32, i32* %274, align 4
  %276 = icmp eq i32 %275, 94
  br i1 %276, label %if_t53, label %if_n53
if_t53:
  %277 = load i32, i32* %var_14, align 4
  %278 = load i32, i32* %var_13, align 4
  %279 = load i32, i32* %var_12, align 4
  %280 = call i32 @power(i32 %278, i32 %279)
  store i32 %280, i32* %var_14, align 4
  br label %if_n53
if_n53:
  %281 = load i32, i32* %var_14, align 4
  call void @intpush(i32 %281)
  br label %if_n42
if_f42:
  %282 = load i32, i32* @i, align 4
  %283 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %282
  %284 = load i32, i32* %283, align 4
  %285 = icmp ne i32 %284, 32
  br i1 %285, label %if_t54, label %if_n54
if_t54:
  %286 = load i32, i32* @i, align 4
  %287 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %286
  %288 = load i32, i32* %287, align 4
  %289 = sub i32 %288, 48
  call void @intpush(i32 %289)
  %290 = load i32, i32* @ii, align 4
  store i32 1, i32* @ii, align 4
  br label %w_c55
w_c55:
  %291 = load i32, i32* @i, align 4
  %292 = load i32, i32* @ii, align 4
  %293 = add i32 %291, %292
  %294 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %293
  %295 = load i32, i32* %294, align 4
  %296 = icmp ne i32 %295, 32
  br i1 %296, label %w_b55, label %w_n55
w_b55:
  %297 = load i32, i32* @i, align 4
  %298 = load i32, i32* @ii, align 4
  %299 = add i32 %297, %298
  %300 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %299
  %301 = load i32, i32* %300, align 4
  %302 = sub i32 %301, 48
  call void @intadd(i32 %302)
  %303 = load i32, i32* @ii, align 4
  %304 = load i32, i32* @ii, align 4
  %305 = add i32 %304, 1
  store i32 %305, i32* @ii, align 4
  br label %w_c55
w_n55:
  %306 = load i32, i32* @i, align 4
  %307 = load i32, i32* @i, align 4
  %308 = load i32, i32* @ii, align 4
  %309 = add i32 %307, %308
  %310 = sub i32 %309, 1
  store i32 %310, i32* @i, align 4
  br label %if_n54
if_n54:
  br label %if_n42
if_n42:
  %311 = load i32, i32* @i, align 4
  %312 = load i32, i32* @i, align 4
  %313 = add i32 %312, 1
  store i32 %313, i32* @i, align 4
  br label %w_c41
w_n41:
  %314 = getelementptr [10000 x i32], [10000 x i32]* @ints, i32 0, i32 1
  %315 = load i32, i32* %314, align 4
  call void @putint(i32 %315)
  ret i32 0
}

declare void @putint(i32)

