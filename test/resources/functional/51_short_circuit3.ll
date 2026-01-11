; ModuleID = 'moudle'
source_filename = "moudle"

@a = global i32 zeroinitializer, align 4
@b = global i32 zeroinitializer, align 4
@d = global i32 zeroinitializer, align 4

define i32 @set_a(i32 %arg0) {
entry:
  %val_0 = alloca i32, align 4
  store i32 %arg0, i32* %val_0, align 4
  %0 = load i32, i32* %val_0, align 4
  store i32 %0, i32* @a, align 4
  %1 = load i32, i32* @a, align 4
  ret i32 %1
}

define i32 @set_b(i32 %arg0) {
entry:
  %val_1 = alloca i32, align 4
  store i32 %arg0, i32* %val_1, align 4
  %0 = load i32, i32* %val_1, align 4
  store i32 %0, i32* @b, align 4
  %1 = load i32, i32* @b, align 4
  ret i32 %1
}

define i32 @set_d(i32 %arg0) {
entry:
  %val_2 = alloca i32, align 4
  store i32 %arg0, i32* %val_2, align 4
  %0 = load i32, i32* %val_2, align 4
  store i32 %0, i32* @d, align 4
  %1 = load i32, i32* @d, align 4
  ret i32 %1
}

define i32 @main() {
entry:
  store i32 2, i32* @a, align 4
  store i32 3, i32* @b, align 4
  %0 = call i32 @set_a(i32 0)
  %1 = icmp ne i32 %0, 0
  br i1 %1, label %and_next_1, label %if_n0
and_next_1:
  %2 = call i32 @set_b(i32 1)
  %3 = icmp ne i32 %2, 0
  br i1 %3, label %if_t0, label %if_n0
if_t0:
  br label %if_n0
if_n0:
  %4 = load i32, i32* @a, align 4
  call void @putint(i32 %4)
  call void @putch(i32 32)
  %5 = load i32, i32* @b, align 4
  call void @putint(i32 %5)
  call void @putch(i32 32)
  store i32 2, i32* @a, align 4
  store i32 3, i32* @b, align 4
  %6 = call i32 @set_a(i32 0)
  %7 = icmp ne i32 %6, 0
  br i1 %7, label %and_next_3, label %if_n2
and_next_3:
  %8 = call i32 @set_b(i32 1)
  %9 = icmp ne i32 %8, 0
  br i1 %9, label %if_t2, label %if_n2
if_t2:
  br label %if_n2
if_n2:
  %10 = load i32, i32* @a, align 4
  call void @putint(i32 %10)
  call void @putch(i32 32)
  %11 = load i32, i32* @b, align 4
  call void @putint(i32 %11)
  call void @putch(i32 10)
  %c_3 = alloca i32, align 4
  store i32 1, i32* %c_3, align 4
  store i32 2, i32* @d, align 4
  %12 = load i32, i32* %c_3, align 4
  %13 = icmp sge i32 %12, 1
  br i1 %13, label %and_next_5, label %if_n4
and_next_5:
  %14 = call i32 @set_d(i32 3)
  %15 = icmp ne i32 %14, 0
  br i1 %15, label %if_t4, label %if_n4
if_t4:
  br label %if_n4
if_n4:
  %16 = load i32, i32* @d, align 4
  call void @putint(i32 %16)
  call void @putch(i32 32)
  %17 = load i32, i32* %c_3, align 4
  %18 = icmp sle i32 %17, 1
  br i1 %18, label %if_t6, label %or_next_7
or_next_7:
  %19 = call i32 @set_d(i32 4)
  %20 = icmp ne i32 %19, 0
  br i1 %20, label %if_t6, label %if_n6
if_t6:
  br label %if_n6
if_n6:
  %21 = load i32, i32* @d, align 4
  call void @putint(i32 %21)
  call void @putch(i32 10)
  %22 = add i32 2, 1
  %23 = sub i32 3, %22
  %24 = icmp sge i32 16, %23
  br i1 %24, label %if_t8, label %if_n8
if_t8:
  call void @putch(i32 65)
  br label %if_n8
if_n8:
  %25 = sub i32 25, 7
  %26 = mul i32 6, 3
  %27 = sub i32 36, %26
  %28 = icmp ne i32 %25, %27
  br i1 %28, label %if_t9, label %if_n9
if_t9:
  call void @putch(i32 66)
  br label %if_n9
if_n9:
  %29 = icmp slt i32 1, 8
  %30 = srem i32 7, 2
  %31 = zext i1 %29 to i32
  %32 = icmp ne i32 %31, %30
  br i1 %32, label %if_t10, label %if_n10
if_t10:
  call void @putch(i32 67)
  br label %if_n10
if_n10:
  %33 = icmp sgt i32 3, 4
  %34 = zext i1 %33 to i32
  %35 = icmp eq i32 %34, 0
  br i1 %35, label %if_t11, label %if_n11
if_t11:
  call void @putch(i32 68)
  br label %if_n11
if_n11:
  %36 = icmp sle i32 102, 63
  %37 = zext i1 %36 to i32
  %38 = icmp eq i32 1, %37
  br i1 %38, label %if_t12, label %if_n12
if_t12:
  call void @putch(i32 69)
  br label %if_n12
if_n12:
  %39 = sub i32 5, 6
  %40 = icmp eq i32 0, 0
  %41 = zext i1 %40 to i32
  %42 = sub i32 0, %41
  %43 = icmp eq i32 %39, %42
  br i1 %43, label %if_t13, label %if_n13
if_t13:
  call void @putch(i32 70)
  br label %if_n13
if_n13:
  call void @putch(i32 10)
  %i0_4 = alloca i32, align 4
  store i32 0, i32* %i0_4, align 4
  %i1_5 = alloca i32, align 4
  store i32 1, i32* %i1_5, align 4
  %i2_6 = alloca i32, align 4
  store i32 2, i32* %i2_6, align 4
  %i3_7 = alloca i32, align 4
  store i32 3, i32* %i3_7, align 4
  %i4_8 = alloca i32, align 4
  store i32 4, i32* %i4_8, align 4
  br label %w_c14
w_c14:
  %44 = load i32, i32* %i0_4, align 4
  %45 = icmp ne i32 %44, 0
  br i1 %45, label %and_next_15, label %w_n14
and_next_15:
  %46 = load i32, i32* %i1_5, align 4
  %47 = icmp ne i32 %46, 0
  br i1 %47, label %w_b14, label %w_n14
w_b14:
  call void @putch(i32 32)
  br label %w_c14
w_n14:
  %48 = load i32, i32* %i0_4, align 4
  %49 = icmp ne i32 %48, 0
  br i1 %49, label %if_t16, label %or_next_17
or_next_17:
  %50 = load i32, i32* %i1_5, align 4
  %51 = icmp ne i32 %50, 0
  br i1 %51, label %if_t16, label %if_n16
if_t16:
  call void @putch(i32 67)
  br label %if_n16
if_n16:
  %52 = load i32, i32* %i0_4, align 4
  %53 = load i32, i32* %i1_5, align 4
  %54 = icmp sge i32 %52, %53
  br i1 %54, label %if_t18, label %or_next_19
or_next_19:
  %55 = load i32, i32* %i1_5, align 4
  %56 = load i32, i32* %i0_4, align 4
  %57 = icmp sle i32 %55, %56
  br i1 %57, label %if_t18, label %if_n18
if_t18:
  call void @putch(i32 72)
  br label %if_n18
if_n18:
  %58 = load i32, i32* %i2_6, align 4
  %59 = load i32, i32* %i1_5, align 4
  %60 = icmp sge i32 %58, %59
  br i1 %60, label %and_next_21, label %if_n20
and_next_21:
  %61 = load i32, i32* %i4_8, align 4
  %62 = load i32, i32* %i3_7, align 4
  %63 = icmp ne i32 %61, %62
  br i1 %63, label %if_t20, label %if_n20
if_t20:
  call void @putch(i32 73)
  br label %if_n20
if_n20:
  %64 = load i32, i32* %i0_4, align 4
  %65 = load i32, i32* %i1_5, align 4
  %66 = icmp eq i32 %65, 0
  %67 = zext i1 %66 to i32
  %68 = icmp eq i32 %64, %67
  br i1 %68, label %and_next_24, label %or_next_23
and_next_24:
  %69 = load i32, i32* %i3_7, align 4
  %70 = load i32, i32* %i3_7, align 4
  %71 = icmp slt i32 %69, %70
  br i1 %71, label %if_t22, label %or_next_23
or_next_23:
  %72 = load i32, i32* %i4_8, align 4
  %73 = load i32, i32* %i4_8, align 4
  %74 = icmp sge i32 %72, %73
  br i1 %74, label %if_t22, label %if_n22
if_t22:
  call void @putch(i32 74)
  br label %if_n22
if_n22:
  %75 = load i32, i32* %i0_4, align 4
  %76 = load i32, i32* %i1_5, align 4
  %77 = icmp eq i32 %76, 0
  %78 = zext i1 %77 to i32
  %79 = icmp eq i32 %75, %78
  br i1 %79, label %if_t25, label %or_next_26
or_next_26:
  %80 = load i32, i32* %i3_7, align 4
  %81 = load i32, i32* %i3_7, align 4
  %82 = icmp slt i32 %80, %81
  br i1 %82, label %and_next_27, label %if_n25
and_next_27:
  %83 = load i32, i32* %i4_8, align 4
  %84 = load i32, i32* %i4_8, align 4
  %85 = icmp sge i32 %83, %84
  br i1 %85, label %if_t25, label %if_n25
if_t25:
  call void @putch(i32 75)
  br label %if_n25
if_n25:
  call void @putch(i32 10)
  ret i32 0
}

declare void @putint(i32)

declare void @putch(i32)

