; ModuleID = 'moudle'
source_filename = "moudle"

@a = global i32 zeroinitializer, align 4
@b = global i32 zeroinitializer, align 4
@d = global i32 zeroinitializer, align 4

define i32 @set_a(i32 %arg0) {
entry:
  %val = alloca i32, align 4
  store i32 %arg0, i32* %val, align 4
  %0 = load i32, i32* %val, align 4
  store i32 %0, i32* @a, align 4
  %1 = load i32, i32* @a, align 4
  ret i32 %1
}

define i32 @set_b(i32 %arg0) {
entry:
  %val = alloca i32, align 4
  store i32 %arg0, i32* %val, align 4
  %0 = load i32, i32* %val, align 4
  store i32 %0, i32* @b, align 4
  %1 = load i32, i32* @b, align 4
  ret i32 %1
}

define i32 @set_d(i32 %arg0) {
entry:
  %val = alloca i32, align 4
  store i32 %arg0, i32* %val, align 4
  %0 = load i32, i32* %val, align 4
  store i32 %0, i32* @d, align 4
  %1 = load i32, i32* @d, align 4
  ret i32 %1
}

define i32 @main() {
entry:
  store i32 2, i32* @a, align 4
  store i32 3, i32* @b, align 4
  %0 = call i32 @set_a(i32 0)
  %1 = call i32 @set_b(i32 1)
  %2 = icmp ne i32 %0, 0
  %3 = icmp ne i32 %1, 0
  %4 = and i1 %2, %3
  br i1 %4, label %if_true_0, label %if_next_1
if_true_0:
  br label %if_next_1
if_next_1:
  %5 = load i32, i32* @a, align 4
  call void @putint(i32 %5)
  call void @putch(i32 32)
  %8 = load i32, i32* @b, align 4
  call void @putint(i32 %8)
  call void @putch(i32 32)
  store i32 2, i32* @a, align 4
  store i32 3, i32* @b, align 4
  %11 = call i32 @set_a(i32 0)
  %12 = call i32 @set_b(i32 1)
  %13 = icmp ne i32 %11, 0
  %14 = icmp ne i32 %12, 0
  %15 = and i1 %13, %14
  br i1 %15, label %if_true_2, label %if_next_3
if_true_2:
  br label %if_next_3
if_next_3:
  %16 = load i32, i32* @a, align 4
  call void @putint(i32 %16)
  call void @putch(i32 32)
  %19 = load i32, i32* @b, align 4
  call void @putint(i32 %19)
  call void @putch(i32 10)
  %c = alloca i32, align 4
  store i32 1, i32* %c, align 4
  store i32 2, i32* @d, align 4
  %22 = load i32, i32* %c, align 4
  %23 = icmp sge i32 %22, 1
  %24 = call i32 @set_d(i32 3)
  %25 = icmp ne i32 %24, 0
  %26 = and i1 %23, %25
  br i1 %26, label %if_true_4, label %if_next_5
if_true_4:
  br label %if_next_5
if_next_5:
  %27 = load i32, i32* @d, align 4
  call void @putint(i32 %27)
  call void @putch(i32 32)
  %30 = load i32, i32* %c, align 4
  %31 = icmp sle i32 %30, 1
  %32 = call i32 @set_d(i32 4)
  %33 = icmp ne i32 %32, 0
  %34 = or i1 %31, %33
  br i1 %34, label %if_true_6, label %if_next_7
if_true_6:
  br label %if_next_7
if_next_7:
  %35 = load i32, i32* @d, align 4
  call void @putint(i32 %35)
  call void @putch(i32 10)
  %38 = add i32 2, 1
  %39 = sub i32 3, %38
  %40 = icmp sge i32 16, %39
  br i1 %40, label %if_true_8, label %if_next_9
if_true_8:
  call void @putch(i32 65)
  br label %if_next_9
if_next_9:
  %42 = sub i32 25, 7
  %43 = mul i32 6, 3
  %44 = sub i32 36, %43
  %45 = icmp ne i32 %42, %44
  br i1 %45, label %if_true_10, label %if_next_11
if_true_10:
  call void @putch(i32 66)
  br label %if_next_11
if_next_11:
  %47 = icmp slt i32 1, 8
  %48 = srem i32 7, 2
  %49 = icmp ne i1 %47, %48
  br i1 %49, label %if_true_12, label %if_next_13
if_true_12:
  call void @putch(i32 67)
  br label %if_next_13
if_next_13:
  %51 = icmp sgt i32 3, 4
  %52 = icmp eq i1 %51, 0
  br i1 %52, label %if_true_14, label %if_next_15
if_true_14:
  call void @putch(i32 68)
  br label %if_next_15
if_next_15:
  %54 = icmp sle i32 0, 77
  %55 = icmp eq i32 1, %54
  br i1 %55, label %if_true_16, label %if_next_17
if_true_16:
  call void @putch(i32 69)
  br label %if_next_17
if_next_17:
  %57 = sub i32 5, 6
  %58 = icmp eq i32 0, 0
  %59 = sub i32 0, %58
  %60 = icmp eq i32 %57, %59
  br i1 %60, label %if_true_18, label %if_next_19
if_true_18:
  call void @putch(i32 70)
  br label %if_next_19
if_next_19:
  call void @putch(i32 10)
  %i0 = alloca i32, align 4
  store i32 0, i32* %i0, align 4
  %i1 = alloca i32, align 4
  store i32 1, i32* %i1, align 4
  %i2 = alloca i32, align 4
  store i32 2, i32* %i2, align 4
  %i3 = alloca i32, align 4
  store i32 3, i32* %i3, align 4
  %i4 = alloca i32, align 4
  store i32 4, i32* %i4, align 4
  br label %while_cond_20
while_cond_20:
  %63 = load i32, i32* %i0, align 4
  %64 = load i32, i32* %i1, align 4
  %65 = icmp ne i32 %63, 0
  %66 = icmp ne i32 %64, 0
  %67 = and i1 %65, %66
  br i1 %67, label %while_body_21, label %while_next_22
while_body_21:
  call void @putch(i32 32)
  br label %while_cond_20
while_next_22:
  %69 = load i32, i32* %i0, align 4
  %70 = load i32, i32* %i1, align 4
  %71 = icmp ne i32 %69, 0
  %72 = icmp ne i32 %70, 0
  %73 = or i1 %71, %72
  br i1 %73, label %if_true_23, label %if_next_24
if_true_23:
  call void @putch(i32 67)
  br label %if_next_24
if_next_24:
  %75 = load i32, i32* %i0, align 4
  %76 = load i32, i32* %i1, align 4
  %77 = icmp sge i32 %75, %76
  %78 = load i32, i32* %i1, align 4
  %79 = load i32, i32* %i0, align 4
  %80 = icmp sle i32 %78, %79
  %81 = or i1 %77, %80
  br i1 %81, label %if_true_25, label %if_next_26
if_true_25:
  call void @putch(i32 72)
  br label %if_next_26
if_next_26:
  %83 = load i32, i32* %i2, align 4
  %84 = load i32, i32* %i1, align 4
  %85 = icmp sge i32 %83, %84
  %86 = load i32, i32* %i4, align 4
  %87 = load i32, i32* %i3, align 4
  %88 = icmp ne i32 %86, %87
  %89 = and i1 %85, %88
  br i1 %89, label %if_true_27, label %if_next_28
if_true_27:
  call void @putch(i32 73)
  br label %if_next_28
if_next_28:
  %91 = load i32, i32* %i0, align 4
  %92 = load i32, i32* %i1, align 4
  %93 = icmp eq i32 %92, 0
  %94 = icmp eq i32 %91, %93
  %95 = load i32, i32* %i3, align 4
  %96 = load i32, i32* %i3, align 4
  %97 = icmp slt i32 %95, %96
  %98 = and i1 %94, %97
  %99 = load i32, i32* %i4, align 4
  %100 = load i32, i32* %i4, align 4
  %101 = icmp sge i32 %99, %100
  %102 = or i1 %98, %101
  br i1 %102, label %if_true_29, label %if_next_30
if_true_29:
  call void @putch(i32 74)
  br label %if_next_30
if_next_30:
  %104 = load i32, i32* %i0, align 4
  %105 = load i32, i32* %i1, align 4
  %106 = icmp eq i32 %105, 0
  %107 = icmp eq i32 %104, %106
  %108 = load i32, i32* %i3, align 4
  %109 = load i32, i32* %i3, align 4
  %110 = icmp slt i32 %108, %109
  %111 = load i32, i32* %i4, align 4
  %112 = load i32, i32* %i4, align 4
  %113 = icmp sge i32 %111, %112
  %114 = and i1 %110, %113
  %115 = or i1 %107, %114
  br i1 %115, label %if_true_31, label %if_next_32
if_true_31:
  call void @putch(i32 75)
  br label %if_next_32
if_next_32:
  call void @putch(i32 10)
  ret i32 0
}

declare void @putint(i32)

declare void @putch(i32)

