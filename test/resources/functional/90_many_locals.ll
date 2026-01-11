; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @foo() {
entry:
  %arr = alloca [16 x i32], align 4
  %0 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 0
  store i32 0, i32* %0, align 4
  %1 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 1
  store i32 1, i32* %1, align 4
  %2 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 2
  store i32 2, i32* %2, align 4
  %3 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 3
  store i32 3, i32* %3, align 4
  %4 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 4
  store i32 0, i32* %4, align 4
  %5 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 5
  store i32 1, i32* %5, align 4
  %6 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 6
  store i32 2, i32* %6, align 4
  %7 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 7
  store i32 3, i32* %7, align 4
  %8 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 8
  store i32 0, i32* %8, align 4
  %9 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 9
  store i32 1, i32* %9, align 4
  %10 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 10
  store i32 2, i32* %10, align 4
  %11 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 11
  store i32 3, i32* %11, align 4
  %12 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 12
  store i32 0, i32* %12, align 4
  %13 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 13
  store i32 1, i32* %13, align 4
  %14 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 14
  store i32 2, i32* %14, align 4
  %15 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 15
  store i32 3, i32* %15, align 4
  %a = alloca i32, align 4
  store i32 3, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 7, i32* %b, align 4
  %c = alloca i32, align 4
  store i32 5, i32* %c, align 4
  %d = alloca i32, align 4
  store i32 6, i32* %d, align 4
  %e = alloca i32, align 4
  store i32 1, i32* %e, align 4
  %f = alloca i32, align 4
  store i32 0, i32* %f, align 4
  %g = alloca i32, align 4
  store i32 3, i32* %g, align 4
  %h = alloca i32, align 4
  store i32 5, i32* %h, align 4
  %i = alloca i32, align 4
  store i32 4, i32* %i, align 4
  %j = alloca i32, align 4
  store i32 2, i32* %j, align 4
  %k = alloca i32, align 4
  store i32 7, i32* %k, align 4
  %l = alloca i32, align 4
  store i32 9, i32* %l, align 4
  %m = alloca i32, align 4
  store i32 8, i32* %m, align 4
  %n = alloca i32, align 4
  store i32 1, i32* %n, align 4
  %o = alloca i32, align 4
  store i32 4, i32* %o, align 4
  %p = alloca i32, align 4
  store i32 6, i32* %p, align 4
  %sum1 = alloca i32, align 4
  %16 = load i32, i32* %a, align 4
  %17 = load i32, i32* %b, align 4
  %18 = add i32 %16, %17
  %19 = load i32, i32* %c, align 4
  %20 = add i32 %18, %19
  %21 = load i32, i32* %d, align 4
  %22 = add i32 %20, %21
  %23 = load i32, i32* %e, align 4
  %24 = add i32 %22, %23
  %25 = load i32, i32* %f, align 4
  %26 = add i32 %24, %25
  %27 = load i32, i32* %g, align 4
  %28 = add i32 %26, %27
  %29 = load i32, i32* %h, align 4
  %30 = add i32 %28, %29
  store i32 %30, i32* %sum1, align 4
  %sum2 = alloca i32, align 4
  %31 = load i32, i32* %i, align 4
  %32 = load i32, i32* %j, align 4
  %33 = add i32 %31, %32
  %34 = load i32, i32* %k, align 4
  %35 = add i32 %33, %34
  %36 = load i32, i32* %l, align 4
  %37 = add i32 %35, %36
  %38 = load i32, i32* %m, align 4
  %39 = add i32 %37, %38
  %40 = load i32, i32* %n, align 4
  %41 = add i32 %39, %40
  %42 = load i32, i32* %o, align 4
  %43 = add i32 %41, %42
  %44 = load i32, i32* %p, align 4
  %45 = add i32 %43, %44
  store i32 %45, i32* %sum2, align 4
  %46 = load i32, i32* %sum1, align 4
  %47 = load i32, i32* %sum2, align 4
  %48 = add i32 %46, %47
  %49 = load i32, i32* %a, align 4
  %50 = getelementptr [16 x i32], [16 x i32]* %arr, i32 0, i32 %49
  %51 = load i32, i32* %50, align 4
  %52 = add i32 %48, %51
  ret i32 %52
}

define i32 @main() {
entry:
  %a = alloca i32, align 4
  store i32 3, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 7, i32* %b, align 4
  %c = alloca i32, align 4
  store i32 5, i32* %c, align 4
  %d = alloca i32, align 4
  store i32 6, i32* %d, align 4
  %e = alloca i32, align 4
  store i32 1, i32* %e, align 4
  %f = alloca i32, align 4
  store i32 0, i32* %f, align 4
  %g = alloca i32, align 4
  store i32 3, i32* %g, align 4
  %h = alloca i32, align 4
  store i32 5, i32* %h, align 4
  %i = alloca i32, align 4
  store i32 4, i32* %i, align 4
  %j = alloca i32, align 4
  store i32 2, i32* %j, align 4
  %k = alloca i32, align 4
  store i32 7, i32* %k, align 4
  %l = alloca i32, align 4
  store i32 9, i32* %l, align 4
  %m = alloca i32, align 4
  store i32 8, i32* %m, align 4
  %n = alloca i32, align 4
  store i32 1, i32* %n, align 4
  %o = alloca i32, align 4
  store i32 4, i32* %o, align 4
  %p = alloca i32, align 4
  store i32 6, i32* %p, align 4
  %sum1 = alloca i32, align 4
  %0 = load i32, i32* %a, align 4
  %1 = load i32, i32* %b, align 4
  %2 = add i32 %0, %1
  %3 = load i32, i32* %c, align 4
  %4 = add i32 %2, %3
  %5 = load i32, i32* %d, align 4
  %6 = add i32 %4, %5
  %7 = load i32, i32* %e, align 4
  %8 = add i32 %6, %7
  %9 = load i32, i32* %f, align 4
  %10 = add i32 %8, %9
  %11 = load i32, i32* %g, align 4
  %12 = add i32 %10, %11
  %13 = load i32, i32* %h, align 4
  %14 = add i32 %12, %13
  store i32 %14, i32* %sum1, align 4
  %sum2 = alloca i32, align 4
  %15 = load i32, i32* %i, align 4
  %16 = load i32, i32* %j, align 4
  %17 = add i32 %15, %16
  %18 = load i32, i32* %k, align 4
  %19 = add i32 %17, %18
  %20 = load i32, i32* %l, align 4
  %21 = add i32 %19, %20
  %22 = load i32, i32* %m, align 4
  %23 = add i32 %21, %22
  %24 = load i32, i32* %n, align 4
  %25 = add i32 %23, %24
  %26 = load i32, i32* %o, align 4
  %27 = add i32 %25, %26
  %28 = load i32, i32* %p, align 4
  %29 = add i32 %27, %28
  store i32 %29, i32* %sum2, align 4
  %30 = load i32, i32* %sum1, align 4
  %31 = call i32 @foo()
  %32 = add i32 %30, %31
  store i32 %32, i32* %sum1, align 4
  %q = alloca i32, align 4
  store i32 4, i32* %q, align 4
  %r = alloca i32, align 4
  store i32 7, i32* %r, align 4
  %s = alloca i32, align 4
  store i32 2, i32* %s, align 4
  %t = alloca i32, align 4
  store i32 5, i32* %t, align 4
  %u = alloca i32, align 4
  store i32 8, i32* %u, align 4
  %v = alloca i32, align 4
  store i32 0, i32* %v, align 4
  %w = alloca i32, align 4
  store i32 6, i32* %w, align 4
  %x = alloca i32, align 4
  store i32 3, i32* %x, align 4
  %33 = load i32, i32* %sum2, align 4
  %34 = call i32 @foo()
  %35 = add i32 %33, %34
  store i32 %35, i32* %sum2, align 4
  %36 = load i32, i32* %i, align 4
  store i32 %36, i32* %a, align 4
  %37 = load i32, i32* %j, align 4
  store i32 %37, i32* %b, align 4
  %38 = load i32, i32* %k, align 4
  store i32 %38, i32* %c, align 4
  %39 = load i32, i32* %l, align 4
  store i32 %39, i32* %d, align 4
  %40 = load i32, i32* %m, align 4
  store i32 %40, i32* %e, align 4
  %41 = load i32, i32* %n, align 4
  store i32 %41, i32* %f, align 4
  %42 = load i32, i32* %o, align 4
  store i32 %42, i32* %g, align 4
  %43 = load i32, i32* %p, align 4
  store i32 %43, i32* %h, align 4
  %sum3 = alloca i32, align 4
  %44 = load i32, i32* %q, align 4
  %45 = load i32, i32* %r, align 4
  %46 = add i32 %44, %45
  %47 = load i32, i32* %s, align 4
  %48 = add i32 %46, %47
  %49 = load i32, i32* %t, align 4
  %50 = add i32 %48, %49
  %51 = load i32, i32* %u, align 4
  %52 = add i32 %50, %51
  %53 = load i32, i32* %v, align 4
  %54 = add i32 %52, %53
  %55 = load i32, i32* %w, align 4
  %56 = add i32 %54, %55
  %57 = load i32, i32* %x, align 4
  %58 = add i32 %56, %57
  store i32 %58, i32* %sum3, align 4
  %sum = alloca i32, align 4
  %59 = load i32, i32* %sum1, align 4
  %60 = load i32, i32* %sum2, align 4
  %61 = add i32 %59, %60
  %62 = load i32, i32* %sum3, align 4
  %63 = add i32 %61, %62
  store i32 %63, i32* %sum, align 4
  %64 = load i32, i32* %sum, align 4
  call void @putint(i32 %64)
  call void @putch(i32 10)
  ret i32 0
}

declare void @putint(i32)

declare void @putch(i32)

