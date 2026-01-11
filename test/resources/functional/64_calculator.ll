; ModuleID = 'moudle'
source_filename = "moudle"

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
  %result_3 = alloca i32, align 4
  store i32 1, i32* %result_3, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %a_2, align 4
  %1 = icmp ne i32 %0, 0
  br i1 %1, label %w_b0, label %w_n0
w_b0:
  %2 = load i32, i32* %result_3, align 4
  %3 = load i32, i32* %b_1, align 4
  %4 = mul i32 %2, %3
  store i32 %4, i32* %result_3, align 4
  %5 = load i32, i32* %a_2, align 4
  %6 = sub i32 %5, 1
  store i32 %6, i32* %a_2, align 4
  br label %w_c0
w_n0:
  %7 = load i32, i32* %result_3, align 4
  ret i32 %7
}

define i32 @getstr(i32* %arg0) {
entry:
  %get_4 = alloca i32*, align 4
  store i32* %arg0, i32** %get_4, align 4
  %x_5 = alloca i32, align 4
  %0 = call i32 @getch()
  store i32 %0, i32* %x_5, align 4
  %length_6 = alloca i32, align 4
  store i32 0, i32* %length_6, align 4
  br label %w_c0
w_c0:
  %1 = load i32, i32* %x_5, align 4
  %2 = icmp ne i32 %1, 13
  br i1 %2, label %and_next_1, label %w_n0
and_next_1:
  %3 = load i32, i32* %x_5, align 4
  %4 = icmp ne i32 %3, 10
  br i1 %4, label %w_b0, label %w_n0
w_b0:
  %5 = load i32*, i32** %get_4, align 4
  %6 = load i32, i32* %length_6, align 4
  %7 = getelementptr i32, i32* %5, i32 %6
  %8 = load i32, i32* %x_5, align 4
  store i32 %8, i32* %7, align 4
  %9 = load i32, i32* %length_6, align 4
  %10 = add i32 %9, 1
  store i32 %10, i32* %length_6, align 4
  %11 = call i32 @getch()
  store i32 %11, i32* %x_5, align 4
  br label %w_c0
w_n0:
  %12 = load i32, i32* %length_6, align 4
  ret i32 %12
}

declare i32 @getch()

define void @intpush(i32 %arg0) {
entry:
  %x_7 = alloca i32, align 4
  store i32 %arg0, i32* %x_7, align 4
  %0 = load i32, i32* @intt, align 4
  %1 = add i32 %0, 1
  store i32 %1, i32* @intt, align 4
  %2 = load i32, i32* @intt, align 4
  %3 = getelementptr [10000 x i32], [10000 x i32]* @ints, i32 0, i32 %2
  %4 = load i32, i32* %x_7, align 4
  store i32 %4, i32* %3, align 4
  ret void
}

define void @chapush(i32 %arg0) {
entry:
  %x_8 = alloca i32, align 4
  store i32 %arg0, i32* %x_8, align 4
  %0 = load i32, i32* @chat, align 4
  %1 = add i32 %0, 1
  store i32 %1, i32* @chat, align 4
  %2 = load i32, i32* @chat, align 4
  %3 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %2
  %4 = load i32, i32* %x_8, align 4
  store i32 %4, i32* %3, align 4
  ret void
}

define i32 @intpop() {
entry:
  %0 = load i32, i32* @intt, align 4
  %1 = sub i32 %0, 1
  store i32 %1, i32* @intt, align 4
  %2 = load i32, i32* @intt, align 4
  %3 = add i32 %2, 1
  %4 = getelementptr [10000 x i32], [10000 x i32]* @ints, i32 0, i32 %3
  %5 = load i32, i32* %4, align 4
  ret i32 %5
}

define i32 @chapop() {
entry:
  %0 = load i32, i32* @chat, align 4
  %1 = sub i32 %0, 1
  store i32 %1, i32* @chat, align 4
  %2 = load i32, i32* @chat, align 4
  %3 = add i32 %2, 1
  %4 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %3
  %5 = load i32, i32* %4, align 4
  ret i32 %5
}

define void @intadd(i32 %arg0) {
entry:
  %x_9 = alloca i32, align 4
  store i32 %arg0, i32* %x_9, align 4
  %0 = load i32, i32* @intt, align 4
  %1 = getelementptr [10000 x i32], [10000 x i32]* @ints, i32 0, i32 %0
  %2 = load i32, i32* @intt, align 4
  %3 = getelementptr [10000 x i32], [10000 x i32]* @ints, i32 0, i32 %2
  %4 = load i32, i32* %3, align 4
  %5 = mul i32 %4, 10
  store i32 %5, i32* %1, align 4
  %6 = load i32, i32* @intt, align 4
  %7 = getelementptr [10000 x i32], [10000 x i32]* @ints, i32 0, i32 %6
  %8 = load i32, i32* @intt, align 4
  %9 = getelementptr [10000 x i32], [10000 x i32]* @ints, i32 0, i32 %8
  %10 = load i32, i32* %9, align 4
  %11 = load i32, i32* %x_9, align 4
  %12 = add i32 %10, %11
  store i32 %12, i32* %7, align 4
  ret void
}

define i32 @find() {
entry:
  %0 = call i32 @chapop()
  store i32 %0, i32* @c, align 4
  %1 = load i32, i32* @ii, align 4
  %2 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %1
  store i32 32, i32* %2, align 4
  %3 = load i32, i32* @ii, align 4
  %4 = add i32 %3, 1
  %5 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %4
  %6 = load i32, i32* @c, align 4
  store i32 %6, i32* %5, align 4
  %7 = load i32, i32* @ii, align 4
  %8 = add i32 %7, 2
  store i32 %8, i32* @ii, align 4
  %9 = load i32, i32* @chat, align 4
  %10 = icmp eq i32 %9, 0
  br i1 %10, label %if_t0, label %if_n0
if_t0:
  ret i32 0
if_n0:
  ret i32 1
}

define i32 @main() {
entry:
  store i32 0, i32* @intt, align 4
  store i32 0, i32* @chat, align 4
  %lengets_10 = alloca i32, align 4
  %0 = getelementptr [10000 x i32], [10000 x i32]* @get, i32 0, i32 0
  %1 = call i32 @getstr(i32* %0)
  store i32 %1, i32* %lengets_10, align 4
  br label %w_c0
w_c0:
  %2 = load i32, i32* @i, align 4
  %3 = load i32, i32* %lengets_10, align 4
  %4 = icmp slt i32 %2, %3
  br i1 %4, label %w_b0, label %w_n0
w_b0:
  %5 = load i32, i32* @i, align 4
  %6 = getelementptr [10000 x i32], [10000 x i32]* @get, i32 0, i32 %5
  %7 = load i32, i32* %6, align 4
  %8 = call i32 @isdigit(i32 %7)
  %9 = icmp eq i32 %8, 1
  br i1 %9, label %if_t1, label %if_f1
if_t1:
  %10 = load i32, i32* @ii, align 4
  %11 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %10
  %12 = load i32, i32* @i, align 4
  %13 = getelementptr [10000 x i32], [10000 x i32]* @get, i32 0, i32 %12
  %14 = load i32, i32* %13, align 4
  store i32 %14, i32* %11, align 4
  %15 = load i32, i32* @ii, align 4
  %16 = add i32 %15, 1
  store i32 %16, i32* @ii, align 4
  br label %if_n1
if_f1:
  %17 = load i32, i32* @i, align 4
  %18 = getelementptr [10000 x i32], [10000 x i32]* @get, i32 0, i32 %17
  %19 = load i32, i32* %18, align 4
  %20 = icmp eq i32 %19, 40
  br i1 %20, label %if_t2, label %if_n2
if_t2:
  call void @chapush(i32 40)
  br label %if_n2
if_n2:
  %21 = load i32, i32* @i, align 4
  %22 = getelementptr [10000 x i32], [10000 x i32]* @get, i32 0, i32 %21
  %23 = load i32, i32* %22, align 4
  %24 = icmp eq i32 %23, 94
  br i1 %24, label %if_t3, label %if_n3
if_t3:
  call void @chapush(i32 94)
  br label %if_n3
if_n3:
  %25 = load i32, i32* @i, align 4
  %26 = getelementptr [10000 x i32], [10000 x i32]* @get, i32 0, i32 %25
  %27 = load i32, i32* %26, align 4
  %28 = icmp eq i32 %27, 41
  br i1 %28, label %if_t4, label %if_n4
if_t4:
  %29 = call i32 @chapop()
  store i32 %29, i32* @c, align 4
  br label %w_c5
w_c5:
  %30 = load i32, i32* @c, align 4
  %31 = icmp ne i32 %30, 40
  br i1 %31, label %w_b5, label %w_n5
w_b5:
  %32 = load i32, i32* @ii, align 4
  %33 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %32
  store i32 32, i32* %33, align 4
  %34 = load i32, i32* @ii, align 4
  %35 = add i32 %34, 1
  %36 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %35
  %37 = load i32, i32* @c, align 4
  store i32 %37, i32* %36, align 4
  %38 = load i32, i32* @ii, align 4
  %39 = add i32 %38, 2
  store i32 %39, i32* @ii, align 4
  %40 = call i32 @chapop()
  store i32 %40, i32* @c, align 4
  br label %w_c5
w_n5:
  br label %if_n4
if_n4:
  %41 = load i32, i32* @i, align 4
  %42 = getelementptr [10000 x i32], [10000 x i32]* @get, i32 0, i32 %41
  %43 = load i32, i32* %42, align 4
  %44 = icmp eq i32 %43, 43
  br i1 %44, label %if_t6, label %if_n6
if_t6:
  br label %w_c7
w_c7:
  %45 = load i32, i32* @chat, align 4
  %46 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %45
  %47 = load i32, i32* %46, align 4
  %48 = icmp eq i32 %47, 43
  br i1 %48, label %w_b7, label %or_next_12
or_next_12:
  %49 = load i32, i32* @chat, align 4
  %50 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %49
  %51 = load i32, i32* %50, align 4
  %52 = icmp eq i32 %51, 45
  br i1 %52, label %w_b7, label %or_next_11
or_next_11:
  %53 = load i32, i32* @chat, align 4
  %54 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %53
  %55 = load i32, i32* %54, align 4
  %56 = icmp eq i32 %55, 42
  br i1 %56, label %w_b7, label %or_next_10
or_next_10:
  %57 = load i32, i32* @chat, align 4
  %58 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %57
  %59 = load i32, i32* %58, align 4
  %60 = icmp eq i32 %59, 47
  br i1 %60, label %w_b7, label %or_next_9
or_next_9:
  %61 = load i32, i32* @chat, align 4
  %62 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %61
  %63 = load i32, i32* %62, align 4
  %64 = icmp eq i32 %63, 37
  br i1 %64, label %w_b7, label %or_next_8
or_next_8:
  %65 = load i32, i32* @chat, align 4
  %66 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %65
  %67 = load i32, i32* %66, align 4
  %68 = icmp eq i32 %67, 94
  br i1 %68, label %w_b7, label %w_n7
w_b7:
  %69 = call i32 @find()
  %70 = icmp eq i32 %69, 0
  br i1 %70, label %if_t13, label %if_n13
if_t13:
  br label %w_n7
if_n13:
  br label %w_c7
w_n7:
  call void @chapush(i32 43)
  br label %if_n6
if_n6:
  %71 = load i32, i32* @i, align 4
  %72 = getelementptr [10000 x i32], [10000 x i32]* @get, i32 0, i32 %71
  %73 = load i32, i32* %72, align 4
  %74 = icmp eq i32 %73, 45
  br i1 %74, label %if_t14, label %if_n14
if_t14:
  br label %w_c15
w_c15:
  %75 = load i32, i32* @chat, align 4
  %76 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %75
  %77 = load i32, i32* %76, align 4
  %78 = icmp eq i32 %77, 43
  br i1 %78, label %w_b15, label %or_next_20
or_next_20:
  %79 = load i32, i32* @chat, align 4
  %80 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %79
  %81 = load i32, i32* %80, align 4
  %82 = icmp eq i32 %81, 45
  br i1 %82, label %w_b15, label %or_next_19
or_next_19:
  %83 = load i32, i32* @chat, align 4
  %84 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %83
  %85 = load i32, i32* %84, align 4
  %86 = icmp eq i32 %85, 42
  br i1 %86, label %w_b15, label %or_next_18
or_next_18:
  %87 = load i32, i32* @chat, align 4
  %88 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %87
  %89 = load i32, i32* %88, align 4
  %90 = icmp eq i32 %89, 47
  br i1 %90, label %w_b15, label %or_next_17
or_next_17:
  %91 = load i32, i32* @chat, align 4
  %92 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %91
  %93 = load i32, i32* %92, align 4
  %94 = icmp eq i32 %93, 37
  br i1 %94, label %w_b15, label %or_next_16
or_next_16:
  %95 = load i32, i32* @chat, align 4
  %96 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %95
  %97 = load i32, i32* %96, align 4
  %98 = icmp eq i32 %97, 94
  br i1 %98, label %w_b15, label %w_n15
w_b15:
  %99 = call i32 @find()
  %100 = icmp eq i32 %99, 0
  br i1 %100, label %if_t21, label %if_n21
if_t21:
  br label %w_n15
if_n21:
  br label %w_c15
w_n15:
  call void @chapush(i32 45)
  br label %if_n14
if_n14:
  %101 = load i32, i32* @i, align 4
  %102 = getelementptr [10000 x i32], [10000 x i32]* @get, i32 0, i32 %101
  %103 = load i32, i32* %102, align 4
  %104 = icmp eq i32 %103, 42
  br i1 %104, label %if_t22, label %if_n22
if_t22:
  br label %w_c23
w_c23:
  %105 = load i32, i32* @chat, align 4
  %106 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %105
  %107 = load i32, i32* %106, align 4
  %108 = icmp eq i32 %107, 42
  br i1 %108, label %w_b23, label %or_next_26
or_next_26:
  %109 = load i32, i32* @chat, align 4
  %110 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %109
  %111 = load i32, i32* %110, align 4
  %112 = icmp eq i32 %111, 47
  br i1 %112, label %w_b23, label %or_next_25
or_next_25:
  %113 = load i32, i32* @chat, align 4
  %114 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %113
  %115 = load i32, i32* %114, align 4
  %116 = icmp eq i32 %115, 37
  br i1 %116, label %w_b23, label %or_next_24
or_next_24:
  %117 = load i32, i32* @chat, align 4
  %118 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %117
  %119 = load i32, i32* %118, align 4
  %120 = icmp eq i32 %119, 94
  br i1 %120, label %w_b23, label %w_n23
w_b23:
  %121 = call i32 @find()
  %122 = icmp eq i32 %121, 0
  br i1 %122, label %if_t27, label %if_n27
if_t27:
  br label %w_n23
if_n27:
  br label %w_c23
w_n23:
  call void @chapush(i32 42)
  br label %if_n22
if_n22:
  %123 = load i32, i32* @i, align 4
  %124 = getelementptr [10000 x i32], [10000 x i32]* @get, i32 0, i32 %123
  %125 = load i32, i32* %124, align 4
  %126 = icmp eq i32 %125, 47
  br i1 %126, label %if_t28, label %if_n28
if_t28:
  br label %w_c29
w_c29:
  %127 = load i32, i32* @chat, align 4
  %128 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %127
  %129 = load i32, i32* %128, align 4
  %130 = icmp eq i32 %129, 42
  br i1 %130, label %w_b29, label %or_next_32
or_next_32:
  %131 = load i32, i32* @chat, align 4
  %132 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %131
  %133 = load i32, i32* %132, align 4
  %134 = icmp eq i32 %133, 47
  br i1 %134, label %w_b29, label %or_next_31
or_next_31:
  %135 = load i32, i32* @chat, align 4
  %136 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %135
  %137 = load i32, i32* %136, align 4
  %138 = icmp eq i32 %137, 37
  br i1 %138, label %w_b29, label %or_next_30
or_next_30:
  %139 = load i32, i32* @chat, align 4
  %140 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %139
  %141 = load i32, i32* %140, align 4
  %142 = icmp eq i32 %141, 94
  br i1 %142, label %w_b29, label %w_n29
w_b29:
  %143 = call i32 @find()
  %144 = icmp eq i32 %143, 0
  br i1 %144, label %if_t33, label %if_n33
if_t33:
  br label %w_n29
if_n33:
  br label %w_c29
w_n29:
  call void @chapush(i32 47)
  br label %if_n28
if_n28:
  %145 = load i32, i32* @i, align 4
  %146 = getelementptr [10000 x i32], [10000 x i32]* @get, i32 0, i32 %145
  %147 = load i32, i32* %146, align 4
  %148 = icmp eq i32 %147, 37
  br i1 %148, label %if_t34, label %if_n34
if_t34:
  br label %w_c35
w_c35:
  %149 = load i32, i32* @chat, align 4
  %150 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %149
  %151 = load i32, i32* %150, align 4
  %152 = icmp eq i32 %151, 42
  br i1 %152, label %w_b35, label %or_next_38
or_next_38:
  %153 = load i32, i32* @chat, align 4
  %154 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %153
  %155 = load i32, i32* %154, align 4
  %156 = icmp eq i32 %155, 47
  br i1 %156, label %w_b35, label %or_next_37
or_next_37:
  %157 = load i32, i32* @chat, align 4
  %158 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %157
  %159 = load i32, i32* %158, align 4
  %160 = icmp eq i32 %159, 37
  br i1 %160, label %w_b35, label %or_next_36
or_next_36:
  %161 = load i32, i32* @chat, align 4
  %162 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %161
  %163 = load i32, i32* %162, align 4
  %164 = icmp eq i32 %163, 94
  br i1 %164, label %w_b35, label %w_n35
w_b35:
  %165 = call i32 @find()
  %166 = icmp eq i32 %165, 0
  br i1 %166, label %if_t39, label %if_n39
if_t39:
  br label %w_n35
if_n39:
  br label %w_c35
w_n35:
  call void @chapush(i32 37)
  br label %if_n34
if_n34:
  %167 = load i32, i32* @ii, align 4
  %168 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %167
  store i32 32, i32* %168, align 4
  %169 = load i32, i32* @ii, align 4
  %170 = add i32 %169, 1
  store i32 %170, i32* @ii, align 4
  br label %if_n1
if_n1:
  %171 = load i32, i32* @i, align 4
  %172 = add i32 %171, 1
  store i32 %172, i32* @i, align 4
  br label %w_c0
w_n0:
  br label %w_c40
w_c40:
  %173 = load i32, i32* @chat, align 4
  %174 = icmp sgt i32 %173, 0
  br i1 %174, label %w_b40, label %w_n40
w_b40:
  %c_11 = alloca i32, align 4
  %175 = call i32 @chapop()
  store i32 %175, i32* %c_11, align 4
  %176 = load i32, i32* @ii, align 4
  %177 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %176
  store i32 32, i32* %177, align 4
  %178 = load i32, i32* @ii, align 4
  %179 = add i32 %178, 1
  %180 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %179
  %181 = load i32, i32* %c_11, align 4
  store i32 %181, i32* %180, align 4
  %182 = load i32, i32* @ii, align 4
  %183 = add i32 %182, 2
  store i32 %183, i32* @ii, align 4
  br label %w_c40
w_n40:
  %184 = load i32, i32* @ii, align 4
  %185 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %184
  store i32 64, i32* %185, align 4
  store i32 1, i32* @i, align 4
  br label %w_c41
w_c41:
  %186 = load i32, i32* @i, align 4
  %187 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %186
  %188 = load i32, i32* %187, align 4
  %189 = icmp ne i32 %188, 64
  br i1 %189, label %w_b41, label %w_n41
w_b41:
  %190 = load i32, i32* @i, align 4
  %191 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %190
  %192 = load i32, i32* %191, align 4
  %193 = icmp eq i32 %192, 43
  br i1 %193, label %if_t42, label %or_next_47
or_next_47:
  %194 = load i32, i32* @i, align 4
  %195 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %194
  %196 = load i32, i32* %195, align 4
  %197 = icmp eq i32 %196, 45
  br i1 %197, label %if_t42, label %or_next_46
or_next_46:
  %198 = load i32, i32* @i, align 4
  %199 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %198
  %200 = load i32, i32* %199, align 4
  %201 = icmp eq i32 %200, 42
  br i1 %201, label %if_t42, label %or_next_45
or_next_45:
  %202 = load i32, i32* @i, align 4
  %203 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %202
  %204 = load i32, i32* %203, align 4
  %205 = icmp eq i32 %204, 47
  br i1 %205, label %if_t42, label %or_next_44
or_next_44:
  %206 = load i32, i32* @i, align 4
  %207 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %206
  %208 = load i32, i32* %207, align 4
  %209 = icmp eq i32 %208, 37
  br i1 %209, label %if_t42, label %or_next_43
or_next_43:
  %210 = load i32, i32* @i, align 4
  %211 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %210
  %212 = load i32, i32* %211, align 4
  %213 = icmp eq i32 %212, 94
  br i1 %213, label %if_t42, label %if_f42
if_t42:
  %a_12 = alloca i32, align 4
  %214 = call i32 @intpop()
  store i32 %214, i32* %a_12, align 4
  %b_13 = alloca i32, align 4
  %215 = call i32 @intpop()
  store i32 %215, i32* %b_13, align 4
  %c_14 = alloca i32, align 4
  %216 = load i32, i32* @i, align 4
  %217 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %216
  %218 = load i32, i32* %217, align 4
  %219 = icmp eq i32 %218, 43
  br i1 %219, label %if_t48, label %if_n48
if_t48:
  %220 = load i32, i32* %a_12, align 4
  %221 = load i32, i32* %b_13, align 4
  %222 = add i32 %220, %221
  store i32 %222, i32* %c_14, align 4
  br label %if_n48
if_n48:
  %223 = load i32, i32* @i, align 4
  %224 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %223
  %225 = load i32, i32* %224, align 4
  %226 = icmp eq i32 %225, 45
  br i1 %226, label %if_t49, label %if_n49
if_t49:
  %227 = load i32, i32* %b_13, align 4
  %228 = load i32, i32* %a_12, align 4
  %229 = sub i32 %227, %228
  store i32 %229, i32* %c_14, align 4
  br label %if_n49
if_n49:
  %230 = load i32, i32* @i, align 4
  %231 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %230
  %232 = load i32, i32* %231, align 4
  %233 = icmp eq i32 %232, 42
  br i1 %233, label %if_t50, label %if_n50
if_t50:
  %234 = load i32, i32* %a_12, align 4
  %235 = load i32, i32* %b_13, align 4
  %236 = mul i32 %234, %235
  store i32 %236, i32* %c_14, align 4
  br label %if_n50
if_n50:
  %237 = load i32, i32* @i, align 4
  %238 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %237
  %239 = load i32, i32* %238, align 4
  %240 = icmp eq i32 %239, 47
  br i1 %240, label %if_t51, label %if_n51
if_t51:
  %241 = load i32, i32* %b_13, align 4
  %242 = load i32, i32* %a_12, align 4
  %243 = sdiv i32 %241, %242
  store i32 %243, i32* %c_14, align 4
  br label %if_n51
if_n51:
  %244 = load i32, i32* @i, align 4
  %245 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %244
  %246 = load i32, i32* %245, align 4
  %247 = icmp eq i32 %246, 37
  br i1 %247, label %if_t52, label %if_n52
if_t52:
  %248 = load i32, i32* %b_13, align 4
  %249 = load i32, i32* %a_12, align 4
  %250 = srem i32 %248, %249
  store i32 %250, i32* %c_14, align 4
  br label %if_n52
if_n52:
  %251 = load i32, i32* @i, align 4
  %252 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %251
  %253 = load i32, i32* %252, align 4
  %254 = icmp eq i32 %253, 94
  br i1 %254, label %if_t53, label %if_n53
if_t53:
  %255 = load i32, i32* %b_13, align 4
  %256 = load i32, i32* %a_12, align 4
  %257 = call i32 @power(i32 %255, i32 %256)
  store i32 %257, i32* %c_14, align 4
  br label %if_n53
if_n53:
  %258 = load i32, i32* %c_14, align 4
  call void @intpush(i32 %258)
  br label %if_n42
if_f42:
  %259 = load i32, i32* @i, align 4
  %260 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %259
  %261 = load i32, i32* %260, align 4
  %262 = icmp ne i32 %261, 32
  br i1 %262, label %if_t54, label %if_n54
if_t54:
  %263 = load i32, i32* @i, align 4
  %264 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %263
  %265 = load i32, i32* %264, align 4
  %266 = sub i32 %265, 48
  call void @intpush(i32 %266)
  store i32 1, i32* @ii, align 4
  br label %w_c55
w_c55:
  %267 = load i32, i32* @i, align 4
  %268 = load i32, i32* @ii, align 4
  %269 = add i32 %267, %268
  %270 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %269
  %271 = load i32, i32* %270, align 4
  %272 = icmp ne i32 %271, 32
  br i1 %272, label %w_b55, label %w_n55
w_b55:
  %273 = load i32, i32* @i, align 4
  %274 = load i32, i32* @ii, align 4
  %275 = add i32 %273, %274
  %276 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %275
  %277 = load i32, i32* %276, align 4
  %278 = sub i32 %277, 48
  call void @intadd(i32 %278)
  %279 = load i32, i32* @ii, align 4
  %280 = add i32 %279, 1
  store i32 %280, i32* @ii, align 4
  br label %w_c55
w_n55:
  %281 = load i32, i32* @i, align 4
  %282 = load i32, i32* @ii, align 4
  %283 = add i32 %281, %282
  %284 = sub i32 %283, 1
  store i32 %284, i32* @i, align 4
  br label %if_n54
if_n54:
  br label %if_n42
if_n42:
  %285 = load i32, i32* @i, align 4
  %286 = add i32 %285, 1
  store i32 %286, i32* @i, align 4
  br label %w_c41
w_n41:
  %287 = getelementptr [10000 x i32], [10000 x i32]* @ints, i32 0, i32 1
  %288 = load i32, i32* %287, align 4
  call void @putint(i32 %288)
  ret i32 0
}

declare void @putint(i32)

