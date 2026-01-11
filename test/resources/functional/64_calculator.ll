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
  %x = alloca i32, align 4
  store i32 %arg0, i32* %x, align 4
  %0 = load i32, i32* %x, align 4
  %1 = icmp sge i32 %0, 48
  %2 = load i32, i32* %x, align 4
  %3 = icmp sle i32 %2, 57
  %4 = and i1 %1, %3
  br i1 %4, label %if_t0, label %if_n0
if_t0:
  ret i32 1
if_n0:
  ret i32 0
}

define i32 @power(i32 %arg0, i32 %arg1) {
entry:
  %b = alloca i32, align 4
  store i32 %arg0, i32* %b, align 4
  %a = alloca i32, align 4
  store i32 %arg1, i32* %a, align 4
  %result = alloca i32, align 4
  store i32 1, i32* %result, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %a, align 4
  %1 = icmp ne i32 %0, 0
  br i1 %1, label %w_b0, label %w_n0
w_b0:
  %2 = load i32, i32* %result, align 4
  %3 = load i32, i32* %b, align 4
  %4 = mul i32 %2, %3
  store i32 %4, i32* %result, align 4
  %5 = load i32, i32* %a, align 4
  %6 = sub i32 %5, 1
  store i32 %6, i32* %a, align 4
  br label %w_c0
w_n0:
  %7 = load i32, i32* %result, align 4
  ret i32 %7
}

define i32 @getstr(i32* %arg0) {
entry:
  %get = alloca i32*, align 4
  store i32* %arg0, i32** %get, align 4
  %x = alloca i32, align 4
  %0 = call i32 @getch()
  store i32 %0, i32* %x, align 4
  %length = alloca i32, align 4
  store i32 0, i32* %length, align 4
  br label %w_c0
w_c0:
  %1 = load i32, i32* %x, align 4
  %2 = icmp ne i32 %1, 13
  %3 = load i32, i32* %x, align 4
  %4 = icmp ne i32 %3, 10
  %5 = and i1 %2, %4
  br i1 %5, label %w_b0, label %w_n0
w_b0:
  %6 = load i32, i32* %length, align 4
  %7 = getelementptr i32*, i32** %get, i32 %6
  %8 = load i32, i32* %x, align 4
  store i32 %8, i32** %7, align 4
  %9 = load i32, i32* %length, align 4
  %10 = add i32 %9, 1
  store i32 %10, i32* %length, align 4
  %11 = call i32 @getch()
  store i32 %11, i32* %x, align 4
  br label %w_c0
w_n0:
  %12 = load i32, i32* %length, align 4
  ret i32 %12
}

declare i32 @getch()

define void @intpush(i32 %arg0) {
entry:
  %x = alloca i32, align 4
  store i32 %arg0, i32* %x, align 4
  %0 = load i32, i32* @intt, align 4
  %1 = add i32 %0, 1
  store i32 %1, i32* @intt, align 4
  %2 = load i32, i32* @intt, align 4
  %3 = getelementptr [10000 x i32], [10000 x i32]* @ints, i32 0, i32 %2
  %4 = load i32, i32* %x, align 4
  store i32 %4, i32* %3, align 4
  ret void
}

define void @chapush(i32 %arg0) {
entry:
  %x = alloca i32, align 4
  store i32 %arg0, i32* %x, align 4
  %0 = load i32, i32* @chat, align 4
  %1 = add i32 %0, 1
  store i32 %1, i32* @chat, align 4
  %2 = load i32, i32* @chat, align 4
  %3 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %2
  %4 = load i32, i32* %x, align 4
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
  %x = alloca i32, align 4
  store i32 %arg0, i32* %x, align 4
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
  %11 = load i32, i32* %x, align 4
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
  %lengets = alloca i32, align 4
  %0 = getelementptr [10000 x i32], [10000 x i32]* @get, i32 0, i32 0
  %1 = call i32 @getstr(i32* %0)
  store i32 %1, i32* %lengets, align 4
  br label %w_c0
w_c0:
  %2 = load i32, i32* @i, align 4
  %3 = load i32, i32* %lengets, align 4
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
  %22 = load i32, i32* @i, align 4
  %23 = getelementptr [10000 x i32], [10000 x i32]* @get, i32 0, i32 %22
  %24 = load i32, i32* %23, align 4
  %25 = icmp eq i32 %24, 94
  br i1 %25, label %if_t3, label %if_n3
if_t3:
  call void @chapush(i32 94)
  br label %if_n3
if_n3:
  %27 = load i32, i32* @i, align 4
  %28 = getelementptr [10000 x i32], [10000 x i32]* @get, i32 0, i32 %27
  %29 = load i32, i32* %28, align 4
  %30 = icmp eq i32 %29, 41
  br i1 %30, label %if_t4, label %if_n4
if_t4:
  %31 = call i32 @chapop()
  store i32 %31, i32* @c, align 4
  br label %w_c5
w_c5:
  %32 = load i32, i32* @c, align 4
  %33 = icmp ne i32 %32, 40
  br i1 %33, label %w_b5, label %w_n5
w_b5:
  %34 = load i32, i32* @ii, align 4
  %35 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %34
  store i32 32, i32* %35, align 4
  %36 = load i32, i32* @ii, align 4
  %37 = add i32 %36, 1
  %38 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %37
  %39 = load i32, i32* @c, align 4
  store i32 %39, i32* %38, align 4
  %40 = load i32, i32* @ii, align 4
  %41 = add i32 %40, 2
  store i32 %41, i32* @ii, align 4
  %42 = call i32 @chapop()
  store i32 %42, i32* @c, align 4
  br label %w_c5
w_n5:
  br label %if_n4
if_n4:
  %43 = load i32, i32* @i, align 4
  %44 = getelementptr [10000 x i32], [10000 x i32]* @get, i32 0, i32 %43
  %45 = load i32, i32* %44, align 4
  %46 = icmp eq i32 %45, 43
  br i1 %46, label %if_t6, label %if_n6
if_t6:
  br label %w_c7
w_c7:
  %47 = load i32, i32* @chat, align 4
  %48 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %47
  %49 = load i32, i32* %48, align 4
  %50 = icmp eq i32 %49, 43
  %51 = load i32, i32* @chat, align 4
  %52 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %51
  %53 = load i32, i32* %52, align 4
  %54 = icmp eq i32 %53, 45
  %55 = or i1 %50, %54
  %56 = load i32, i32* @chat, align 4
  %57 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %56
  %58 = load i32, i32* %57, align 4
  %59 = icmp eq i32 %58, 42
  %60 = or i1 %55, %59
  %61 = load i32, i32* @chat, align 4
  %62 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %61
  %63 = load i32, i32* %62, align 4
  %64 = icmp eq i32 %63, 47
  %65 = or i1 %60, %64
  %66 = load i32, i32* @chat, align 4
  %67 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %66
  %68 = load i32, i32* %67, align 4
  %69 = icmp eq i32 %68, 37
  %70 = or i1 %65, %69
  %71 = load i32, i32* @chat, align 4
  %72 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %71
  %73 = load i32, i32* %72, align 4
  %74 = icmp eq i32 %73, 94
  %75 = or i1 %70, %74
  br i1 %75, label %w_b7, label %w_n7
w_b7:
  %76 = call i32 @find()
  %77 = icmp eq i32 %76, 0
  br i1 %77, label %if_t8, label %if_n8
if_t8:
  br label %w_n7
if_n8:
  br label %w_c7
w_n7:
  call void @chapush(i32 43)
  br label %if_n6
if_n6:
  %79 = load i32, i32* @i, align 4
  %80 = getelementptr [10000 x i32], [10000 x i32]* @get, i32 0, i32 %79
  %81 = load i32, i32* %80, align 4
  %82 = icmp eq i32 %81, 45
  br i1 %82, label %if_t9, label %if_n9
if_t9:
  br label %w_c10
w_c10:
  %83 = load i32, i32* @chat, align 4
  %84 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %83
  %85 = load i32, i32* %84, align 4
  %86 = icmp eq i32 %85, 43
  %87 = load i32, i32* @chat, align 4
  %88 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %87
  %89 = load i32, i32* %88, align 4
  %90 = icmp eq i32 %89, 45
  %91 = or i1 %86, %90
  %92 = load i32, i32* @chat, align 4
  %93 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %92
  %94 = load i32, i32* %93, align 4
  %95 = icmp eq i32 %94, 42
  %96 = or i1 %91, %95
  %97 = load i32, i32* @chat, align 4
  %98 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %97
  %99 = load i32, i32* %98, align 4
  %100 = icmp eq i32 %99, 47
  %101 = or i1 %96, %100
  %102 = load i32, i32* @chat, align 4
  %103 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %102
  %104 = load i32, i32* %103, align 4
  %105 = icmp eq i32 %104, 37
  %106 = or i1 %101, %105
  %107 = load i32, i32* @chat, align 4
  %108 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %107
  %109 = load i32, i32* %108, align 4
  %110 = icmp eq i32 %109, 94
  %111 = or i1 %106, %110
  br i1 %111, label %w_b10, label %w_n10
w_b10:
  %112 = call i32 @find()
  %113 = icmp eq i32 %112, 0
  br i1 %113, label %if_t11, label %if_n11
if_t11:
  br label %w_n10
if_n11:
  br label %w_c10
w_n10:
  call void @chapush(i32 45)
  br label %if_n9
if_n9:
  %115 = load i32, i32* @i, align 4
  %116 = getelementptr [10000 x i32], [10000 x i32]* @get, i32 0, i32 %115
  %117 = load i32, i32* %116, align 4
  %118 = icmp eq i32 %117, 42
  br i1 %118, label %if_t12, label %if_n12
if_t12:
  br label %w_c13
w_c13:
  %119 = load i32, i32* @chat, align 4
  %120 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %119
  %121 = load i32, i32* %120, align 4
  %122 = icmp eq i32 %121, 42
  %123 = load i32, i32* @chat, align 4
  %124 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %123
  %125 = load i32, i32* %124, align 4
  %126 = icmp eq i32 %125, 47
  %127 = or i1 %122, %126
  %128 = load i32, i32* @chat, align 4
  %129 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %128
  %130 = load i32, i32* %129, align 4
  %131 = icmp eq i32 %130, 37
  %132 = or i1 %127, %131
  %133 = load i32, i32* @chat, align 4
  %134 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %133
  %135 = load i32, i32* %134, align 4
  %136 = icmp eq i32 %135, 94
  %137 = or i1 %132, %136
  br i1 %137, label %w_b13, label %w_n13
w_b13:
  %138 = call i32 @find()
  %139 = icmp eq i32 %138, 0
  br i1 %139, label %if_t14, label %if_n14
if_t14:
  br label %w_n13
if_n14:
  br label %w_c13
w_n13:
  call void @chapush(i32 42)
  br label %if_n12
if_n12:
  %141 = load i32, i32* @i, align 4
  %142 = getelementptr [10000 x i32], [10000 x i32]* @get, i32 0, i32 %141
  %143 = load i32, i32* %142, align 4
  %144 = icmp eq i32 %143, 47
  br i1 %144, label %if_t15, label %if_n15
if_t15:
  br label %w_c16
w_c16:
  %145 = load i32, i32* @chat, align 4
  %146 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %145
  %147 = load i32, i32* %146, align 4
  %148 = icmp eq i32 %147, 42
  %149 = load i32, i32* @chat, align 4
  %150 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %149
  %151 = load i32, i32* %150, align 4
  %152 = icmp eq i32 %151, 47
  %153 = or i1 %148, %152
  %154 = load i32, i32* @chat, align 4
  %155 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %154
  %156 = load i32, i32* %155, align 4
  %157 = icmp eq i32 %156, 37
  %158 = or i1 %153, %157
  %159 = load i32, i32* @chat, align 4
  %160 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %159
  %161 = load i32, i32* %160, align 4
  %162 = icmp eq i32 %161, 94
  %163 = or i1 %158, %162
  br i1 %163, label %w_b16, label %w_n16
w_b16:
  %164 = call i32 @find()
  %165 = icmp eq i32 %164, 0
  br i1 %165, label %if_t17, label %if_n17
if_t17:
  br label %w_n16
if_n17:
  br label %w_c16
w_n16:
  call void @chapush(i32 47)
  br label %if_n15
if_n15:
  %167 = load i32, i32* @i, align 4
  %168 = getelementptr [10000 x i32], [10000 x i32]* @get, i32 0, i32 %167
  %169 = load i32, i32* %168, align 4
  %170 = icmp eq i32 %169, 37
  br i1 %170, label %if_t18, label %if_n18
if_t18:
  br label %w_c19
w_c19:
  %171 = load i32, i32* @chat, align 4
  %172 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %171
  %173 = load i32, i32* %172, align 4
  %174 = icmp eq i32 %173, 42
  %175 = load i32, i32* @chat, align 4
  %176 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %175
  %177 = load i32, i32* %176, align 4
  %178 = icmp eq i32 %177, 47
  %179 = or i1 %174, %178
  %180 = load i32, i32* @chat, align 4
  %181 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %180
  %182 = load i32, i32* %181, align 4
  %183 = icmp eq i32 %182, 37
  %184 = or i1 %179, %183
  %185 = load i32, i32* @chat, align 4
  %186 = getelementptr [10000 x i32], [10000 x i32]* @chas, i32 0, i32 %185
  %187 = load i32, i32* %186, align 4
  %188 = icmp eq i32 %187, 94
  %189 = or i1 %184, %188
  br i1 %189, label %w_b19, label %w_n19
w_b19:
  %190 = call i32 @find()
  %191 = icmp eq i32 %190, 0
  br i1 %191, label %if_t20, label %if_n20
if_t20:
  br label %w_n19
if_n20:
  br label %w_c19
w_n19:
  call void @chapush(i32 37)
  br label %if_n18
if_n18:
  %193 = load i32, i32* @ii, align 4
  %194 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %193
  store i32 32, i32* %194, align 4
  %195 = load i32, i32* @ii, align 4
  %196 = add i32 %195, 1
  store i32 %196, i32* @ii, align 4
  br label %if_n1
if_n1:
  %197 = load i32, i32* @i, align 4
  %198 = add i32 %197, 1
  store i32 %198, i32* @i, align 4
  br label %w_c0
w_n0:
  br label %w_c21
w_c21:
  %199 = load i32, i32* @chat, align 4
  %200 = icmp sgt i32 %199, 0
  br i1 %200, label %w_b21, label %w_n21
w_b21:
  %c = alloca i32, align 4
  %201 = call i32 @chapop()
  store i32 %201, i32* %c, align 4
  %202 = load i32, i32* @ii, align 4
  %203 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %202
  store i32 32, i32* %203, align 4
  %204 = load i32, i32* @ii, align 4
  %205 = add i32 %204, 1
  %206 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %205
  %207 = load i32, i32* %c, align 4
  store i32 %207, i32* %206, align 4
  %208 = load i32, i32* @ii, align 4
  %209 = add i32 %208, 2
  store i32 %209, i32* @ii, align 4
  br label %w_c21
w_n21:
  %210 = load i32, i32* @ii, align 4
  %211 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %210
  store i32 64, i32* %211, align 4
  store i32 1, i32* @i, align 4
  br label %w_c22
w_c22:
  %212 = load i32, i32* @i, align 4
  %213 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %212
  %214 = load i32, i32* %213, align 4
  %215 = icmp ne i32 %214, 64
  br i1 %215, label %w_b22, label %w_n22
w_b22:
  %216 = load i32, i32* @i, align 4
  %217 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %216
  %218 = load i32, i32* %217, align 4
  %219 = icmp eq i32 %218, 43
  %220 = load i32, i32* @i, align 4
  %221 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %220
  %222 = load i32, i32* %221, align 4
  %223 = icmp eq i32 %222, 45
  %224 = or i1 %219, %223
  %225 = load i32, i32* @i, align 4
  %226 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %225
  %227 = load i32, i32* %226, align 4
  %228 = icmp eq i32 %227, 42
  %229 = or i1 %224, %228
  %230 = load i32, i32* @i, align 4
  %231 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %230
  %232 = load i32, i32* %231, align 4
  %233 = icmp eq i32 %232, 47
  %234 = or i1 %229, %233
  %235 = load i32, i32* @i, align 4
  %236 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %235
  %237 = load i32, i32* %236, align 4
  %238 = icmp eq i32 %237, 37
  %239 = or i1 %234, %238
  %240 = load i32, i32* @i, align 4
  %241 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %240
  %242 = load i32, i32* %241, align 4
  %243 = icmp eq i32 %242, 94
  %244 = or i1 %239, %243
  br i1 %244, label %if_t23, label %if_f23
if_t23:
  %a = alloca i32, align 4
  %245 = call i32 @intpop()
  store i32 %245, i32* %a, align 4
  %b = alloca i32, align 4
  %246 = call i32 @intpop()
  store i32 %246, i32* %b, align 4
  %c = alloca i32, align 4
  %247 = load i32, i32* @i, align 4
  %248 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %247
  %249 = load i32, i32* %248, align 4
  %250 = icmp eq i32 %249, 43
  br i1 %250, label %if_t24, label %if_n24
if_t24:
  %251 = load i32, i32* %a, align 4
  %252 = load i32, i32* %b, align 4
  %253 = add i32 %251, %252
  store i32 %253, i32* %c, align 4
  br label %if_n24
if_n24:
  %254 = load i32, i32* @i, align 4
  %255 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %254
  %256 = load i32, i32* %255, align 4
  %257 = icmp eq i32 %256, 45
  br i1 %257, label %if_t25, label %if_n25
if_t25:
  %258 = load i32, i32* %b, align 4
  %259 = load i32, i32* %a, align 4
  %260 = sub i32 %258, %259
  store i32 %260, i32* %c, align 4
  br label %if_n25
if_n25:
  %261 = load i32, i32* @i, align 4
  %262 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %261
  %263 = load i32, i32* %262, align 4
  %264 = icmp eq i32 %263, 42
  br i1 %264, label %if_t26, label %if_n26
if_t26:
  %265 = load i32, i32* %a, align 4
  %266 = load i32, i32* %b, align 4
  %267 = mul i32 %265, %266
  store i32 %267, i32* %c, align 4
  br label %if_n26
if_n26:
  %268 = load i32, i32* @i, align 4
  %269 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %268
  %270 = load i32, i32* %269, align 4
  %271 = icmp eq i32 %270, 47
  br i1 %271, label %if_t27, label %if_n27
if_t27:
  %272 = load i32, i32* %b, align 4
  %273 = load i32, i32* %a, align 4
  %274 = sdiv i32 %272, %273
  store i32 %274, i32* %c, align 4
  br label %if_n27
if_n27:
  %275 = load i32, i32* @i, align 4
  %276 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %275
  %277 = load i32, i32* %276, align 4
  %278 = icmp eq i32 %277, 37
  br i1 %278, label %if_t28, label %if_n28
if_t28:
  %279 = load i32, i32* %b, align 4
  %280 = load i32, i32* %a, align 4
  %281 = srem i32 %279, %280
  store i32 %281, i32* %c, align 4
  br label %if_n28
if_n28:
  %282 = load i32, i32* @i, align 4
  %283 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %282
  %284 = load i32, i32* %283, align 4
  %285 = icmp eq i32 %284, 94
  br i1 %285, label %if_t29, label %if_n29
if_t29:
  %286 = load i32, i32* %b, align 4
  %287 = load i32, i32* %a, align 4
  %288 = call i32 @power(i32 %286, i32 %287)
  store i32 %288, i32* %c, align 4
  br label %if_n29
if_n29:
  %289 = load i32, i32* %c, align 4
  call void @intpush(i32 %289)
  br label %if_n23
if_f23:
  %291 = load i32, i32* @i, align 4
  %292 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %291
  %293 = load i32, i32* %292, align 4
  %294 = icmp ne i32 %293, 32
  br i1 %294, label %if_t30, label %if_n30
if_t30:
  %295 = load i32, i32* @i, align 4
  %296 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %295
  %297 = load i32, i32* %296, align 4
  %298 = sub i32 %297, 48
  call void @intpush(i32 %298)
  store i32 1, i32* @ii, align 4
  br label %w_c31
w_c31:
  %300 = load i32, i32* @i, align 4
  %301 = load i32, i32* @ii, align 4
  %302 = add i32 %300, %301
  %303 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %302
  %304 = load i32, i32* %303, align 4
  %305 = icmp ne i32 %304, 32
  br i1 %305, label %w_b31, label %w_n31
w_b31:
  %306 = load i32, i32* @i, align 4
  %307 = load i32, i32* @ii, align 4
  %308 = add i32 %306, %307
  %309 = getelementptr [10000 x i32], [10000 x i32]* @get2, i32 0, i32 %308
  %310 = load i32, i32* %309, align 4
  %311 = sub i32 %310, 48
  call void @intadd(i32 %311)
  %313 = load i32, i32* @ii, align 4
  %314 = add i32 %313, 1
  store i32 %314, i32* @ii, align 4
  br label %w_c31
w_n31:
  %315 = load i32, i32* @i, align 4
  %316 = load i32, i32* @ii, align 4
  %317 = add i32 %315, %316
  %318 = sub i32 %317, 1
  store i32 %318, i32* @i, align 4
  br label %if_n30
if_n30:
  br label %if_n23
if_n23:
  %319 = load i32, i32* @i, align 4
  %320 = add i32 %319, 1
  store i32 %320, i32* @i, align 4
  br label %w_c22
w_n22:
  %321 = getelementptr [10000 x i32], [10000 x i32]* @ints, i32 0, i32 1
  %322 = load i32, i32* %321, align 4
  call void @putint(i32 %322)
  ret i32 0
}

declare void @putint(i32)

