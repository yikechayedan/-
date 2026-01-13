; ModuleID = 'module'
source_filename = "module"

@a = global i32 zeroinitializer, align 4
@b = global i32 zeroinitializer, align 4
@d = global i32 zeroinitializer, align 4

define i32 @set_a(i32 %arg0) {
entry:
  %val_0 = alloca i32, align 4
  store i32 %arg0, i32* %val_0, align 4
  %0 = load i32, i32* @a, align 4
  %1 = load i32, i32* %val_0, align 4
  store i32 %1, i32* @a, align 4
  %2 = load i32, i32* @a, align 4
  ret i32 %2
}

define i32 @set_b(i32 %arg0) {
entry:
  %val_1 = alloca i32, align 4
  store i32 %arg0, i32* %val_1, align 4
  %0 = load i32, i32* @b, align 4
  %1 = load i32, i32* %val_1, align 4
  store i32 %1, i32* @b, align 4
  %2 = load i32, i32* @b, align 4
  ret i32 %2
}

define i32 @set_d(i32 %arg0) {
entry:
  %val_2 = alloca i32, align 4
  store i32 %arg0, i32* %val_2, align 4
  %0 = load i32, i32* @d, align 4
  %1 = load i32, i32* %val_2, align 4
  store i32 %1, i32* @d, align 4
  %2 = load i32, i32* @d, align 4
  ret i32 %2
}

define i32 @main() {
entry:
  %0 = load i32, i32* @a, align 4
  store i32 2, i32* @a, align 4
  %1 = load i32, i32* @b, align 4
  store i32 3, i32* @b, align 4
  %2 = call i32 @set_a(i32 0)
  %3 = icmp ne i32 %2, 0
  br i1 %3, label %and_next_1, label %if_n0
and_next_1:
  %4 = call i32 @set_b(i32 1)
  %5 = icmp ne i32 %4, 0
  br i1 %5, label %if_t0, label %if_n0
if_t0:
  br label %if_n0
if_n0:
  %6 = load i32, i32* @a, align 4
  call void @putint(i32 %6)
  call void @putch(i32 32)
  %7 = load i32, i32* @b, align 4
  call void @putint(i32 %7)
  call void @putch(i32 32)
  %8 = load i32, i32* @a, align 4
  store i32 2, i32* @a, align 4
  %9 = load i32, i32* @b, align 4
  store i32 3, i32* @b, align 4
  %10 = call i32 @set_a(i32 0)
  %11 = icmp ne i32 %10, 0
  br i1 %11, label %and_next_3, label %if_n2
and_next_3:
  %12 = call i32 @set_b(i32 1)
  %13 = icmp ne i32 %12, 0
  br i1 %13, label %if_t2, label %if_n2
if_t2:
  br label %if_n2
if_n2:
  %14 = load i32, i32* @a, align 4
  call void @putint(i32 %14)
  call void @putch(i32 32)
  %15 = load i32, i32* @b, align 4
  call void @putint(i32 %15)
  call void @putch(i32 10)
  %const_3 = alloca i32, align 4
  store i32 1, i32* %const_3, align 4
  %16 = load i32, i32* @d, align 4
  store i32 2, i32* @d, align 4
  %17 = load i32, i32* %const_3, align 4
  %18 = icmp sge i32 %17, 1
  br i1 %18, label %and_next_5, label %if_n4
and_next_5:
  %19 = call i32 @set_d(i32 3)
  %20 = icmp ne i32 %19, 0
  br i1 %20, label %if_t4, label %if_n4
if_t4:
  br label %if_n4
if_n4:
  %21 = load i32, i32* @d, align 4
  call void @putint(i32 %21)
  call void @putch(i32 32)
  %22 = load i32, i32* %const_3, align 4
  %23 = icmp sle i32 %22, 1
  br i1 %23, label %if_t6, label %or_next_7
or_next_7:
  %24 = call i32 @set_d(i32 4)
  %25 = icmp ne i32 %24, 0
  br i1 %25, label %if_t6, label %if_n6
if_t6:
  br label %if_n6
if_n6:
  %26 = load i32, i32* @d, align 4
  call void @putint(i32 %26)
  call void @putch(i32 10)
  %27 = add i32 2, 1
  %28 = sub i32 3, %27
  %29 = icmp sge i32 16, %28
  br i1 %29, label %if_t8, label %if_n8
if_t8:
  call void @putch(i32 65)
  br label %if_n8
if_n8:
  %30 = sub i32 25, 7
  %31 = mul i32 6, 3
  %32 = sub i32 36, %31
  %33 = icmp ne i32 %30, %32
  br i1 %33, label %if_t9, label %if_n9
if_t9:
  call void @putch(i32 66)
  br label %if_n9
if_n9:
  %34 = icmp slt i32 1, 8
  %35 = srem i32 7, 2
  %36 = zext i1 %34 to i32
  %37 = icmp ne i32 %36, %35
  br i1 %37, label %if_t10, label %if_n10
if_t10:
  call void @putch(i32 67)
  br label %if_n10
if_n10:
  %38 = icmp sgt i32 3, 4
  %39 = zext i1 %38 to i32
  %40 = icmp eq i32 %39, 0
  br i1 %40, label %if_t11, label %if_n11
if_t11:
  call void @putch(i32 68)
  br label %if_n11
if_n11:
  %41 = icmp sle i32 102, 63
  %42 = zext i1 %41 to i32
  %43 = icmp eq i32 1, %42
  br i1 %43, label %if_t12, label %if_n12
if_t12:
  call void @putch(i32 69)
  br label %if_n12
if_n12:
  %44 = sub i32 5, 6
  %45 = icmp eq i32 0, 0
  %46 = zext i1 %45 to i32
  %47 = sub i32 0, %46
  %48 = icmp eq i32 %44, %47
  br i1 %48, label %if_t13, label %if_n13
if_t13:
  call void @putch(i32 70)
  br label %if_n13
if_n13:
  call void @putch(i32 10)
  %var_4 = alloca i32, align 4
  store i32 0, i32* %var_4, align 4
  %var_5 = alloca i32, align 4
  store i32 1, i32* %var_5, align 4
  %var_6 = alloca i32, align 4
  store i32 2, i32* %var_6, align 4
  %var_7 = alloca i32, align 4
  store i32 3, i32* %var_7, align 4
  %var_8 = alloca i32, align 4
  store i32 4, i32* %var_8, align 4
  br label %w_c14
w_c14:
  %49 = load i32, i32* %var_4, align 4
  %50 = icmp ne i32 %49, 0
  br i1 %50, label %and_next_15, label %w_n14
and_next_15:
  %51 = load i32, i32* %var_5, align 4
  %52 = icmp ne i32 %51, 0
  br i1 %52, label %w_b14, label %w_n14
w_b14:
  call void @putch(i32 32)
  br label %w_c14
w_n14:
  %53 = load i32, i32* %var_4, align 4
  %54 = icmp ne i32 %53, 0
  br i1 %54, label %if_t16, label %or_next_17
or_next_17:
  %55 = load i32, i32* %var_5, align 4
  %56 = icmp ne i32 %55, 0
  br i1 %56, label %if_t16, label %if_n16
if_t16:
  call void @putch(i32 67)
  br label %if_n16
if_n16:
  %57 = load i32, i32* %var_4, align 4
  %58 = load i32, i32* %var_5, align 4
  %59 = icmp sge i32 %57, %58
  br i1 %59, label %if_t18, label %or_next_19
or_next_19:
  %60 = load i32, i32* %var_5, align 4
  %61 = load i32, i32* %var_4, align 4
  %62 = icmp sle i32 %60, %61
  br i1 %62, label %if_t18, label %if_n18
if_t18:
  call void @putch(i32 72)
  br label %if_n18
if_n18:
  %63 = load i32, i32* %var_6, align 4
  %64 = load i32, i32* %var_5, align 4
  %65 = icmp sge i32 %63, %64
  br i1 %65, label %and_next_21, label %if_n20
and_next_21:
  %66 = load i32, i32* %var_8, align 4
  %67 = load i32, i32* %var_7, align 4
  %68 = icmp ne i32 %66, %67
  br i1 %68, label %if_t20, label %if_n20
if_t20:
  call void @putch(i32 73)
  br label %if_n20
if_n20:
  %69 = load i32, i32* %var_4, align 4
  %70 = load i32, i32* %var_5, align 4
  %71 = icmp eq i32 %70, 0
  %72 = zext i1 %71 to i32
  %73 = icmp eq i32 %69, %72
  br i1 %73, label %and_next_24, label %or_next_23
and_next_24:
  %74 = load i32, i32* %var_7, align 4
  %75 = load i32, i32* %var_7, align 4
  %76 = icmp slt i32 %74, %75
  br i1 %76, label %if_t22, label %or_next_23
or_next_23:
  %77 = load i32, i32* %var_8, align 4
  %78 = load i32, i32* %var_8, align 4
  %79 = icmp sge i32 %77, %78
  br i1 %79, label %if_t22, label %if_n22
if_t22:
  call void @putch(i32 74)
  br label %if_n22
if_n22:
  %80 = load i32, i32* %var_4, align 4
  %81 = load i32, i32* %var_5, align 4
  %82 = icmp eq i32 %81, 0
  %83 = zext i1 %82 to i32
  %84 = icmp eq i32 %80, %83
  br i1 %84, label %if_t25, label %or_next_26
or_next_26:
  %85 = load i32, i32* %var_7, align 4
  %86 = load i32, i32* %var_7, align 4
  %87 = icmp slt i32 %85, %86
  br i1 %87, label %and_next_27, label %if_n25
and_next_27:
  %88 = load i32, i32* %var_8, align 4
  %89 = load i32, i32* %var_8, align 4
  %90 = icmp sge i32 %88, %89
  br i1 %90, label %if_t25, label %if_n25
if_t25:
  call void @putch(i32 75)
  br label %if_n25
if_n25:
  call void @putch(i32 10)
  ret i32 0
}

declare void @putint(i32)

declare void @putch(i32)

