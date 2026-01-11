; ModuleID = 'moudle'
source_filename = "moudle"

@arr1 = global [10 x [2 x [3 x [4 x [5 x [6 x [2 x i32]]]]]]] zeroinitializer, align 4
@arr2 = global [10 x [2 x [3 x [2 x [4 x [8 x [7 x i32]]]]]]] zeroinitializer, align 4

define void @loop1(i32 %arg0, i32 %arg1) {
entry:
  %x = alloca i32, align 4
  store i32 %arg0, i32* %x, align 4
  %y = alloca i32, align 4
  store i32 %arg1, i32* %y, align 4
  %a = alloca i32, align 4
  %b = alloca i32, align 4
  %c = alloca i32, align 4
  %d = alloca i32, align 4
  %e = alloca i32, align 4
  %f = alloca i32, align 4
  %g = alloca i32, align 4
  store i32 0, i32* %a, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %a, align 4
  %1 = load i32, i32* %x, align 4
  %2 = icmp slt i32 %0, %1
  %3 = load i32, i32* %a, align 4
  %4 = load i32, i32* %y, align 4
  %5 = icmp slt i32 %3, %4
  %6 = and i1 %2, %5
  br i1 %6, label %w_b0, label %w_n0
w_b0:
  store i32 0, i32* %b, align 4
  br label %w_c1
w_c1:
  %7 = load i32, i32* %b, align 4
  %8 = icmp slt i32 %7, 2
  br i1 %8, label %w_b1, label %w_n1
w_b1:
  store i32 0, i32* %c, align 4
  br label %w_c2
w_c2:
  %9 = load i32, i32* %c, align 4
  %10 = icmp slt i32 %9, 3
  br i1 %10, label %w_b2, label %w_n2
w_b2:
  store i32 0, i32* %d, align 4
  br label %w_c3
w_c3:
  %11 = load i32, i32* %d, align 4
  %12 = icmp slt i32 %11, 4
  br i1 %12, label %w_b3, label %w_n3
w_b3:
  store i32 0, i32* %e, align 4
  br label %w_c4
w_c4:
  %13 = load i32, i32* %e, align 4
  %14 = icmp slt i32 %13, 5
  br i1 %14, label %w_b4, label %w_n4
w_b4:
  store i32 0, i32* %f, align 4
  br label %w_c5
w_c5:
  %15 = load i32, i32* %f, align 4
  %16 = icmp slt i32 %15, 6
  br i1 %16, label %w_b5, label %w_n5
w_b5:
  store i32 0, i32* %g, align 4
  br label %w_c6
w_c6:
  %17 = load i32, i32* %g, align 4
  %18 = icmp slt i32 %17, 2
  br i1 %18, label %w_b6, label %w_n6
w_b6:
  %19 = load i32, i32* %a, align 4
  %20 = load i32, i32* %b, align 4
  %21 = load i32, i32* %c, align 4
  %22 = load i32, i32* %d, align 4
  %23 = load i32, i32* %e, align 4
  %24 = load i32, i32* %f, align 4
  %25 = load i32, i32* %g, align 4
  %26 = getelementptr [10 x [2 x [3 x [4 x [5 x [6 x [2 x i32]]]]]]], [10 x [2 x [3 x [4 x [5 x [6 x [2 x i32]]]]]]]* @arr1, i32 0, i32 %19, i32 %20, i32 %21, i32 %22, i32 %23, i32 %24, i32 %25
  %27 = load i32, i32* %a, align 4
  %28 = load i32, i32* %b, align 4
  %29 = add i32 %27, %28
  %30 = load i32, i32* %c, align 4
  %31 = add i32 %29, %30
  %32 = load i32, i32* %d, align 4
  %33 = add i32 %31, %32
  %34 = load i32, i32* %e, align 4
  %35 = add i32 %33, %34
  %36 = load i32, i32* %f, align 4
  %37 = add i32 %35, %36
  %38 = load i32, i32* %g, align 4
  %39 = add i32 %37, %38
  %40 = load i32, i32* %x, align 4
  %41 = add i32 %39, %40
  %42 = load i32, i32* %y, align 4
  %43 = add i32 %41, %42
  store i32 %43, i32* %26, align 4
  %44 = load i32, i32* %g, align 4
  %45 = add i32 %44, 1
  store i32 %45, i32* %g, align 4
  br label %w_c6
w_n6:
  %46 = load i32, i32* %f, align 4
  %47 = add i32 %46, 1
  store i32 %47, i32* %f, align 4
  br label %w_c5
w_n5:
  %48 = load i32, i32* %e, align 4
  %49 = add i32 %48, 1
  store i32 %49, i32* %e, align 4
  br label %w_c4
w_n4:
  %50 = load i32, i32* %d, align 4
  %51 = add i32 %50, 1
  store i32 %51, i32* %d, align 4
  br label %w_c3
w_n3:
  %52 = load i32, i32* %c, align 4
  %53 = add i32 %52, 1
  store i32 %53, i32* %c, align 4
  br label %w_c2
w_n2:
  %54 = load i32, i32* %b, align 4
  %55 = add i32 %54, 1
  store i32 %55, i32* %b, align 4
  br label %w_c1
w_n1:
  %56 = load i32, i32* %a, align 4
  %57 = add i32 %56, 1
  store i32 %57, i32* %a, align 4
  br label %w_c0
w_n0:
  ret void
}

define void @loop2() {
entry:
  %a = alloca i32, align 4
  %b = alloca i32, align 4
  %c = alloca i32, align 4
  %d = alloca i32, align 4
  %e = alloca i32, align 4
  %f = alloca i32, align 4
  %g = alloca i32, align 4
  store i32 0, i32* %a, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %a, align 4
  %1 = icmp slt i32 %0, 10
  br i1 %1, label %w_b0, label %w_n0
w_b0:
  store i32 0, i32* %b, align 4
  br label %w_c1
w_c1:
  %2 = load i32, i32* %b, align 4
  %3 = icmp slt i32 %2, 2
  br i1 %3, label %w_b1, label %w_n1
w_b1:
  store i32 0, i32* %c, align 4
  br label %w_c2
w_c2:
  %4 = load i32, i32* %c, align 4
  %5 = icmp slt i32 %4, 3
  br i1 %5, label %w_b2, label %w_n2
w_b2:
  store i32 0, i32* %d, align 4
  br label %w_c3
w_c3:
  %6 = load i32, i32* %d, align 4
  %7 = icmp slt i32 %6, 2
  br i1 %7, label %w_b3, label %w_n3
w_b3:
  store i32 0, i32* %e, align 4
  br label %w_c4
w_c4:
  %8 = load i32, i32* %e, align 4
  %9 = icmp slt i32 %8, 4
  br i1 %9, label %w_b4, label %w_n4
w_b4:
  store i32 0, i32* %f, align 4
  br label %w_c5
w_c5:
  %10 = load i32, i32* %f, align 4
  %11 = icmp slt i32 %10, 8
  br i1 %11, label %w_b5, label %w_n5
w_b5:
  store i32 0, i32* %g, align 4
  br label %w_c6
w_c6:
  %12 = load i32, i32* %g, align 4
  %13 = icmp slt i32 %12, 7
  br i1 %13, label %w_b6, label %w_n6
w_b6:
  %14 = load i32, i32* %a, align 4
  %15 = load i32, i32* %b, align 4
  %16 = load i32, i32* %c, align 4
  %17 = load i32, i32* %d, align 4
  %18 = load i32, i32* %e, align 4
  %19 = load i32, i32* %f, align 4
  %20 = load i32, i32* %g, align 4
  %21 = getelementptr [10 x [2 x [3 x [2 x [4 x [8 x [7 x i32]]]]]]], [10 x [2 x [3 x [2 x [4 x [8 x [7 x i32]]]]]]]* @arr2, i32 0, i32 %14, i32 %15, i32 %16, i32 %17, i32 %18, i32 %19, i32 %20
  %22 = load i32, i32* %a, align 4
  %23 = load i32, i32* %b, align 4
  %24 = add i32 %22, %23
  %25 = load i32, i32* %d, align 4
  %26 = add i32 %24, %25
  %27 = load i32, i32* %g, align 4
  %28 = add i32 %26, %27
  store i32 %28, i32* %21, align 4
  %29 = load i32, i32* %g, align 4
  %30 = add i32 %29, 1
  store i32 %30, i32* %g, align 4
  br label %w_c6
w_n6:
  %31 = load i32, i32* %f, align 4
  %32 = add i32 %31, 1
  store i32 %32, i32* %f, align 4
  br label %w_c5
w_n5:
  %33 = load i32, i32* %e, align 4
  %34 = add i32 %33, 1
  store i32 %34, i32* %e, align 4
  br label %w_c4
w_n4:
  %35 = load i32, i32* %d, align 4
  %36 = add i32 %35, 1
  store i32 %36, i32* %d, align 4
  br label %w_c3
w_n3:
  %37 = load i32, i32* %c, align 4
  %38 = add i32 %37, 1
  store i32 %38, i32* %c, align 4
  br label %w_c2
w_n2:
  %39 = load i32, i32* %b, align 4
  %40 = add i32 %39, 1
  store i32 %40, i32* %b, align 4
  br label %w_c1
w_n1:
  %41 = load i32, i32* %a, align 4
  %42 = add i32 %41, 1
  store i32 %42, i32* %a, align 4
  br label %w_c0
w_n0:
  ret void
}

define i32 @loop3(i32 %arg0, i32 %arg1, i32 %arg2, i32 %arg3, i32 %arg4, i32 %arg5, i32 %arg6) {
entry:
  %h = alloca i32, align 4
  store i32 %arg0, i32* %h, align 4
  %i = alloca i32, align 4
  store i32 %arg1, i32* %i, align 4
  %j = alloca i32, align 4
  store i32 %arg2, i32* %j, align 4
  %k = alloca i32, align 4
  store i32 %arg3, i32* %k, align 4
  %l = alloca i32, align 4
  store i32 %arg4, i32* %l, align 4
  %m = alloca i32, align 4
  store i32 %arg5, i32* %m, align 4
  %n = alloca i32, align 4
  store i32 %arg6, i32* %n, align 4
  %a = alloca i32, align 4
  %b = alloca i32, align 4
  %c = alloca i32, align 4
  %d = alloca i32, align 4
  %e = alloca i32, align 4
  %f = alloca i32, align 4
  %g = alloca i32, align 4
  %ans = alloca i32, align 4
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %a, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %a, align 4
  %1 = icmp slt i32 %0, 10
  br i1 %1, label %w_b0, label %w_n0
w_b0:
  store i32 0, i32* %b, align 4
  br label %w_c1
w_c1:
  %2 = load i32, i32* %b, align 4
  %3 = icmp slt i32 %2, 100
  br i1 %3, label %w_b1, label %w_n1
w_b1:
  store i32 0, i32* %c, align 4
  br label %w_c2
w_c2:
  %4 = load i32, i32* %c, align 4
  %5 = icmp slt i32 %4, 1000
  br i1 %5, label %w_b2, label %w_n2
w_b2:
  store i32 0, i32* %d, align 4
  br label %w_c3
w_c3:
  %6 = load i32, i32* %d, align 4
  %7 = icmp slt i32 %6, 10000
  br i1 %7, label %w_b3, label %w_n3
w_b3:
  store i32 0, i32* %e, align 4
  br label %w_c4
w_c4:
  %8 = load i32, i32* %e, align 4
  %9 = icmp slt i32 %8, 100000
  br i1 %9, label %w_b4, label %w_n4
w_b4:
  store i32 0, i32* %f, align 4
  br label %w_c5
w_c5:
  %10 = load i32, i32* %f, align 4
  %11 = icmp slt i32 %10, 1000000
  br i1 %11, label %w_b5, label %w_n5
w_b5:
  store i32 0, i32* %g, align 4
  br label %w_c6
w_c6:
  %12 = load i32, i32* %g, align 4
  %13 = icmp slt i32 %12, 10000000
  br i1 %13, label %w_b6, label %w_n6
w_b6:
  %14 = load i32, i32* %ans, align 4
  %15 = srem i32 %14, 817
  %16 = load i32, i32* %a, align 4
  %17 = load i32, i32* %b, align 4
  %18 = load i32, i32* %c, align 4
  %19 = load i32, i32* %d, align 4
  %20 = load i32, i32* %e, align 4
  %21 = load i32, i32* %f, align 4
  %22 = load i32, i32* %g, align 4
  %23 = getelementptr [10 x [2 x [3 x [4 x [5 x [6 x [2 x i32]]]]]]], [10 x [2 x [3 x [4 x [5 x [6 x [2 x i32]]]]]]]* @arr1, i32 0, i32 %16, i32 %17, i32 %18, i32 %19, i32 %20, i32 %21, i32 %22
  %24 = load i32, i32* %23, align 4
  %25 = add i32 %15, %24
  %26 = load i32, i32* %a, align 4
  %27 = load i32, i32* %b, align 4
  %28 = load i32, i32* %c, align 4
  %29 = load i32, i32* %d, align 4
  %30 = load i32, i32* %e, align 4
  %31 = load i32, i32* %f, align 4
  %32 = load i32, i32* %g, align 4
  %33 = getelementptr [10 x [2 x [3 x [2 x [4 x [8 x [7 x i32]]]]]]], [10 x [2 x [3 x [2 x [4 x [8 x [7 x i32]]]]]]]* @arr2, i32 0, i32 %26, i32 %27, i32 %28, i32 %29, i32 %30, i32 %31, i32 %32
  %34 = load i32, i32* %33, align 4
  %35 = add i32 %25, %34
  store i32 %35, i32* %ans, align 4
  %36 = load i32, i32* %g, align 4
  %37 = add i32 %36, 1
  store i32 %37, i32* %g, align 4
  %38 = load i32, i32* %g, align 4
  %39 = load i32, i32* %n, align 4
  %40 = icmp sge i32 %38, %39
  br i1 %40, label %if_t7, label %if_n7
if_t7:
  br label %w_n6
if_n7:
  br label %w_c6
w_n6:
  %41 = load i32, i32* %f, align 4
  %42 = add i32 %41, 1
  store i32 %42, i32* %f, align 4
  %43 = load i32, i32* %f, align 4
  %44 = load i32, i32* %m, align 4
  %45 = icmp sge i32 %43, %44
  br i1 %45, label %if_t8, label %if_n8
if_t8:
  br label %w_n5
if_n8:
  br label %w_c5
w_n5:
  %46 = load i32, i32* %e, align 4
  %47 = add i32 %46, 1
  store i32 %47, i32* %e, align 4
  %48 = load i32, i32* %e, align 4
  %49 = load i32, i32* %l, align 4
  %50 = icmp sge i32 %48, %49
  br i1 %50, label %if_t9, label %if_n9
if_t9:
  br label %w_n4
if_n9:
  br label %w_c4
w_n4:
  %51 = load i32, i32* %d, align 4
  %52 = add i32 %51, 1
  store i32 %52, i32* %d, align 4
  %53 = load i32, i32* %d, align 4
  %54 = load i32, i32* %k, align 4
  %55 = icmp sge i32 %53, %54
  br i1 %55, label %if_t10, label %if_n10
if_t10:
  br label %w_n3
if_n10:
  br label %w_c3
w_n3:
  %56 = load i32, i32* %c, align 4
  %57 = add i32 %56, 1
  store i32 %57, i32* %c, align 4
  %58 = load i32, i32* %c, align 4
  %59 = load i32, i32* %j, align 4
  %60 = icmp sge i32 %58, %59
  br i1 %60, label %if_t11, label %if_n11
if_t11:
  br label %w_n2
if_n11:
  br label %w_c2
w_n2:
  %61 = load i32, i32* %b, align 4
  %62 = add i32 %61, 1
  store i32 %62, i32* %b, align 4
  %63 = load i32, i32* %b, align 4
  %64 = load i32, i32* %i, align 4
  %65 = icmp sge i32 %63, %64
  br i1 %65, label %if_t12, label %if_n12
if_t12:
  br label %w_n1
if_n12:
  br label %w_c1
w_n1:
  %66 = load i32, i32* %a, align 4
  %67 = add i32 %66, 1
  store i32 %67, i32* %a, align 4
  %68 = load i32, i32* %a, align 4
  %69 = load i32, i32* %h, align 4
  %70 = icmp sge i32 %68, %69
  br i1 %70, label %if_t13, label %if_n13
if_t13:
  br label %w_n0
if_n13:
  br label %w_c0
w_n0:
  %71 = load i32, i32* %ans, align 4
  ret i32 %71
}

define i32 @main() {
entry:
  %x = alloca i32, align 4
  %0 = call i32 @getint()
  store i32 %0, i32* %x, align 4
  %y = alloca i32, align 4
  %1 = call i32 @getint()
  store i32 %1, i32* %y, align 4
  %h = alloca i32, align 4
  %2 = call i32 @getint()
  store i32 %2, i32* %h, align 4
  %i = alloca i32, align 4
  %3 = call i32 @getint()
  store i32 %3, i32* %i, align 4
  %j = alloca i32, align 4
  %4 = call i32 @getint()
  store i32 %4, i32* %j, align 4
  %k = alloca i32, align 4
  %5 = call i32 @getint()
  store i32 %5, i32* %k, align 4
  %l = alloca i32, align 4
  %6 = call i32 @getint()
  store i32 %6, i32* %l, align 4
  %m = alloca i32, align 4
  %7 = call i32 @getint()
  store i32 %7, i32* %m, align 4
  %n = alloca i32, align 4
  %8 = call i32 @getint()
  store i32 %8, i32* %n, align 4
  %9 = load i32, i32* %x, align 4
  %10 = load i32, i32* %y, align 4
  call void @loop1(i32 %9, i32 %10)
  call void @loop2()
  %13 = load i32, i32* %h, align 4
  %14 = load i32, i32* %i, align 4
  %15 = load i32, i32* %j, align 4
  %16 = load i32, i32* %k, align 4
  %17 = load i32, i32* %l, align 4
  %18 = load i32, i32* %m, align 4
  %19 = load i32, i32* %n, align 4
  %20 = call i32 @loop3(i32 %13, i32 %14, i32 %15, i32 %16, i32 %17, i32 %18, i32 %19)
  ret i32 %20
}

declare i32 @getint()

