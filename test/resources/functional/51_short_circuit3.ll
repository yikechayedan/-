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
  br i1 %4, label %if_t0, label %if_n0
if_t0:
  br label %if_n0
if_n0:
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
  br i1 %15, label %if_t1, label %if_n1
if_t1:
  br label %if_n1
if_n1:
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
  br i1 %26, label %if_t2, label %if_n2
if_t2:
  br label %if_n2
if_n2:
  %27 = load i32, i32* @d, align 4
  call void @putint(i32 %27)
  call void @putch(i32 32)
  %30 = load i32, i32* %c, align 4
  %31 = icmp sle i32 %30, 1
  %32 = call i32 @set_d(i32 4)
  %33 = icmp ne i32 %32, 0
  %34 = or i1 %31, %33
  br i1 %34, label %if_t3, label %if_n3
if_t3:
  br label %if_n3
if_n3:
  %35 = load i32, i32* @d, align 4
  call void @putint(i32 %35)
  call void @putch(i32 10)
  %38 = add i32 2, 1
  %39 = sub i32 3, %38
  %40 = icmp sge i32 16, %39
  br i1 %40, label %if_t4, label %if_n4
if_t4:
  call void @putch(i32 65)
  br label %if_n4
if_n4:
  %42 = sub i32 25, 7
  %43 = mul i32 6, 3
  %44 = sub i32 36, %43
  %45 = icmp ne i32 %42, %44
  br i1 %45, label %if_t5, label %if_n5
if_t5:
  call void @putch(i32 66)
  br label %if_n5
if_n5:
  %47 = icmp slt i32 1, 8
  %48 = srem i32 7, 2
  %49 = icmp ne i1 %47, %48
  br i1 %49, label %if_t6, label %if_n6
if_t6:
  call void @putch(i32 67)
  br label %if_n6
if_n6:
  %51 = icmp sgt i32 3, 4
  %52 = icmp eq i1 %51, 0
  br i1 %52, label %if_t7, label %if_n7
if_t7:
  call void @putch(i32 68)
  br label %if_n7
if_n7:
  %54 = icmp sle i32 102, 63
  %55 = icmp eq i32 1, %54
  br i1 %55, label %if_t8, label %if_n8
if_t8:
  call void @putch(i32 69)
  br label %if_n8
if_n8:
  %57 = sub i32 5, 6
  %58 = icmp eq i32 0, 0
  %59 = zext i1 %58 to i32
  %60 = sub i32 0, %59
  %61 = icmp eq i32 %57, %60
  br i1 %61, label %if_t9, label %if_n9
if_t9:
  call void @putch(i32 70)
  br label %if_n9
if_n9:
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
  br label %w_c10
w_c10:
  %64 = load i32, i32* %i0, align 4
  %65 = load i32, i32* %i1, align 4
  %66 = icmp ne i32 %64, 0
  %67 = icmp ne i32 %65, 0
  %68 = and i1 %66, %67
  br i1 %68, label %w_b10, label %w_n10
w_b10:
  call void @putch(i32 32)
  br label %w_c10
w_n10:
  %70 = load i32, i32* %i0, align 4
  %71 = load i32, i32* %i1, align 4
  %72 = icmp ne i32 %70, 0
  %73 = icmp ne i32 %71, 0
  %74 = or i1 %72, %73
  br i1 %74, label %if_t11, label %if_n11
if_t11:
  call void @putch(i32 67)
  br label %if_n11
if_n11:
  %76 = load i32, i32* %i0, align 4
  %77 = load i32, i32* %i1, align 4
  %78 = icmp sge i32 %76, %77
  %79 = load i32, i32* %i1, align 4
  %80 = load i32, i32* %i0, align 4
  %81 = icmp sle i32 %79, %80
  %82 = or i1 %78, %81
  br i1 %82, label %if_t12, label %if_n12
if_t12:
  call void @putch(i32 72)
  br label %if_n12
if_n12:
  %84 = load i32, i32* %i2, align 4
  %85 = load i32, i32* %i1, align 4
  %86 = icmp sge i32 %84, %85
  %87 = load i32, i32* %i4, align 4
  %88 = load i32, i32* %i3, align 4
  %89 = icmp ne i32 %87, %88
  %90 = and i1 %86, %89
  br i1 %90, label %if_t13, label %if_n13
if_t13:
  call void @putch(i32 73)
  br label %if_n13
if_n13:
  %92 = load i32, i32* %i0, align 4
  %93 = load i32, i32* %i1, align 4
  %94 = icmp eq i32 %93, 0
  %95 = zext i1 %94 to i32
  %96 = icmp eq i32 %92, %95
  %97 = load i32, i32* %i3, align 4
  %98 = load i32, i32* %i3, align 4
  %99 = icmp slt i32 %97, %98
  %100 = and i1 %96, %99
  %101 = load i32, i32* %i4, align 4
  %102 = load i32, i32* %i4, align 4
  %103 = icmp sge i32 %101, %102
  %104 = or i1 %100, %103
  br i1 %104, label %if_t14, label %if_n14
if_t14:
  call void @putch(i32 74)
  br label %if_n14
if_n14:
  %106 = load i32, i32* %i0, align 4
  %107 = load i32, i32* %i1, align 4
  %108 = icmp eq i32 %107, 0
  %109 = zext i1 %108 to i32
  %110 = icmp eq i32 %106, %109
  %111 = load i32, i32* %i3, align 4
  %112 = load i32, i32* %i3, align 4
  %113 = icmp slt i32 %111, %112
  %114 = load i32, i32* %i4, align 4
  %115 = load i32, i32* %i4, align 4
  %116 = icmp sge i32 %114, %115
  %117 = and i1 %113, %116
  %118 = or i1 %110, %117
  br i1 %118, label %if_t15, label %if_n15
if_t15:
  call void @putch(i32 75)
  br label %if_n15
if_n15:
  call void @putch(i32 10)
  ret i32 0
}

declare void @putint(i32)

declare void @putch(i32)

