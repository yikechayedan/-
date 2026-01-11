; ModuleID = 'moudle'
source_filename = "moudle"

@n = global i32 zeroinitializer, align 4

define i32 @main() {
entry:
  %a0 = alloca i32, align 4
  %a1 = alloca i32, align 4
  %a2 = alloca i32, align 4
  %a3 = alloca i32, align 4
  %a4 = alloca i32, align 4
  %a5 = alloca i32, align 4
  %a6 = alloca i32, align 4
  %a7 = alloca i32, align 4
  %a8 = alloca i32, align 4
  %a9 = alloca i32, align 4
  %a10 = alloca i32, align 4
  %a11 = alloca i32, align 4
  %a12 = alloca i32, align 4
  %a13 = alloca i32, align 4
  %a14 = alloca i32, align 4
  %a15 = alloca i32, align 4
  %a16 = alloca i32, align 4
  %a17 = alloca i32, align 4
  %a18 = alloca i32, align 4
  %a19 = alloca i32, align 4
  %a20 = alloca i32, align 4
  %a21 = alloca i32, align 4
  %a22 = alloca i32, align 4
  %a23 = alloca i32, align 4
  %a24 = alloca i32, align 4
  %a25 = alloca i32, align 4
  %a26 = alloca i32, align 4
  %a27 = alloca i32, align 4
  %a28 = alloca i32, align 4
  %a29 = alloca i32, align 4
  %b = alloca i32, align 4
  %0 = call i32 @getint()
  store i32 %0, i32* %b, align 4
  br label %w_c0
w_c0:
  %1 = load i32, i32* %b, align 4
  %2 = icmp eq i32 %1, 5
  br i1 %2, label %w_b0, label %w_n0
w_b0:
  %3 = load i32, i32* %b, align 4
  %4 = add i32 %3, 1
  store i32 %4, i32* %b, align 4
  br label %w_c0
w_n0:
  store i32 0, i32* %a0, align 4
  %5 = load i32, i32* %a0, align 4
  %6 = add i32 %5, 1
  store i32 %6, i32* %a1, align 4
  %7 = load i32, i32* %a1, align 4
  %8 = add i32 %7, 1
  store i32 %8, i32* %a2, align 4
  %9 = load i32, i32* %a2, align 4
  %10 = add i32 %9, 1
  store i32 %10, i32* %a3, align 4
  %11 = load i32, i32* %a3, align 4
  %12 = add i32 %11, 1
  store i32 %12, i32* %a4, align 4
  %13 = load i32, i32* %a4, align 4
  %14 = add i32 %13, 1
  store i32 %14, i32* %a5, align 4
  %15 = load i32, i32* %a5, align 4
  %16 = add i32 %15, 1
  store i32 %16, i32* %a6, align 4
  %17 = load i32, i32* %a6, align 4
  %18 = add i32 %17, 1
  store i32 %18, i32* %a7, align 4
  %19 = load i32, i32* %a7, align 4
  %20 = add i32 %19, 1
  store i32 %20, i32* %a8, align 4
  %21 = load i32, i32* %a8, align 4
  %22 = add i32 %21, 1
  store i32 %22, i32* %a9, align 4
  %23 = load i32, i32* %a9, align 4
  %24 = add i32 %23, 1
  store i32 %24, i32* %a10, align 4
  %25 = load i32, i32* %a10, align 4
  %26 = add i32 %25, 1
  store i32 %26, i32* %a11, align 4
  %27 = load i32, i32* %a11, align 4
  %28 = add i32 %27, 1
  store i32 %28, i32* %a12, align 4
  %29 = load i32, i32* %a12, align 4
  %30 = add i32 %29, 1
  store i32 %30, i32* %a13, align 4
  %31 = load i32, i32* %a13, align 4
  %32 = add i32 %31, 1
  store i32 %32, i32* %a14, align 4
  %33 = load i32, i32* %a14, align 4
  %34 = add i32 %33, 1
  store i32 %34, i32* %a15, align 4
  %35 = load i32, i32* %a15, align 4
  %36 = add i32 %35, 1
  store i32 %36, i32* %a16, align 4
  %37 = load i32, i32* %a16, align 4
  %38 = add i32 %37, 1
  store i32 %38, i32* %a17, align 4
  %39 = load i32, i32* %a17, align 4
  %40 = add i32 %39, 1
  store i32 %40, i32* %a18, align 4
  %41 = load i32, i32* %a18, align 4
  %42 = add i32 %41, 1
  store i32 %42, i32* %a19, align 4
  %43 = load i32, i32* %a19, align 4
  %44 = add i32 %43, 1
  store i32 %44, i32* %a20, align 4
  %45 = load i32, i32* %a20, align 4
  %46 = add i32 %45, 1
  store i32 %46, i32* %a21, align 4
  %47 = load i32, i32* %a21, align 4
  %48 = add i32 %47, 1
  store i32 %48, i32* %a22, align 4
  %49 = load i32, i32* %a22, align 4
  %50 = add i32 %49, 1
  store i32 %50, i32* %a23, align 4
  %51 = load i32, i32* %a23, align 4
  %52 = add i32 %51, 1
  store i32 %52, i32* %a24, align 4
  %53 = load i32, i32* %a24, align 4
  %54 = add i32 %53, 1
  store i32 %54, i32* %a25, align 4
  %55 = load i32, i32* %a25, align 4
  %56 = add i32 %55, 1
  store i32 %56, i32* %a26, align 4
  %57 = load i32, i32* %a26, align 4
  %58 = add i32 %57, 1
  store i32 %58, i32* %a27, align 4
  %59 = load i32, i32* %a27, align 4
  %60 = add i32 %59, 1
  store i32 %60, i32* %a28, align 4
  %61 = load i32, i32* %a28, align 4
  %62 = add i32 %61, 1
  store i32 %62, i32* %a29, align 4
  %t = alloca i32, align 4
  %63 = load i32, i32* %a0, align 4
  call void @putint(i32 %63)
  %65 = load i32, i32* %a1, align 4
  call void @putint(i32 %65)
  %67 = load i32, i32* %a2, align 4
  call void @putint(i32 %67)
  %69 = load i32, i32* %a3, align 4
  call void @putint(i32 %69)
  %71 = load i32, i32* %a4, align 4
  call void @putint(i32 %71)
  %73 = load i32, i32* %a5, align 4
  call void @putint(i32 %73)
  %75 = load i32, i32* %a6, align 4
  call void @putint(i32 %75)
  %77 = load i32, i32* %a7, align 4
  call void @putint(i32 %77)
  %79 = load i32, i32* %a8, align 4
  call void @putint(i32 %79)
  %81 = load i32, i32* %a9, align 4
  call void @putint(i32 %81)
  %83 = load i32, i32* %a10, align 4
  call void @putint(i32 %83)
  %85 = load i32, i32* %a11, align 4
  call void @putint(i32 %85)
  %87 = load i32, i32* %a12, align 4
  call void @putint(i32 %87)
  %89 = load i32, i32* %a13, align 4
  call void @putint(i32 %89)
  %91 = load i32, i32* %a14, align 4
  call void @putint(i32 %91)
  %93 = load i32, i32* %a15, align 4
  call void @putint(i32 %93)
  %95 = load i32, i32* %a16, align 4
  call void @putint(i32 %95)
  %97 = load i32, i32* %a17, align 4
  call void @putint(i32 %97)
  %99 = load i32, i32* %a18, align 4
  call void @putint(i32 %99)
  %101 = load i32, i32* %a19, align 4
  call void @putint(i32 %101)
  %103 = load i32, i32* %a20, align 4
  call void @putint(i32 %103)
  %105 = load i32, i32* %a21, align 4
  call void @putint(i32 %105)
  %107 = load i32, i32* %a22, align 4
  call void @putint(i32 %107)
  %109 = load i32, i32* %a23, align 4
  call void @putint(i32 %109)
  %111 = load i32, i32* %a24, align 4
  call void @putint(i32 %111)
  %113 = load i32, i32* %a25, align 4
  call void @putint(i32 %113)
  %115 = load i32, i32* %a26, align 4
  call void @putint(i32 %115)
  %117 = load i32, i32* %a27, align 4
  call void @putint(i32 %117)
  %119 = load i32, i32* %a28, align 4
  call void @putint(i32 %119)
  %121 = load i32, i32* %a29, align 4
  call void @putint(i32 %121)
  %newline = alloca i32, align 4
  store i32 10, i32* %newline, align 4
  %123 = load i32, i32* %newline, align 4
  call void @putch(i32 %123)
  %125 = load i32, i32* %b, align 4
  call void @putint(i32 %125)
  %127 = load i32, i32* %newline, align 4
  call void @putch(i32 %127)
  %129 = load i32, i32* %a25, align 4
  ret i32 %129
}

declare i32 @getint()

declare void @putint(i32)

declare void @putch(i32)

