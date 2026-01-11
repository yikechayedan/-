; ModuleID = 'moudle'
source_filename = "moudle"

@array = global [110 x i32] zeroinitializer, align 4
@n = global i32 zeroinitializer, align 4

define void @init(i32 %arg0) {
entry:
  %n = alloca i32, align 4
  store i32 %arg0, i32* %n, align 4
  %i = alloca i32, align 4
  store i32 1, i32* %i, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %i, align 4
  %1 = load i32, i32* %n, align 4
  %2 = load i32, i32* %n, align 4
  %3 = mul i32 %1, %2
  %4 = add i32 %3, 1
  %5 = icmp sle i32 %0, %4
  br i1 %5, label %w_b0, label %w_n0
w_b0:
  %6 = load i32, i32* %i, align 4
  %7 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %6
  %8 = sub i32 0, 1
  store i32 %8, i32* %7, align 4
  %9 = load i32, i32* %i, align 4
  %10 = add i32 %9, 1
  store i32 %10, i32* %i, align 4
  br label %w_c0
w_n0:
  ret void
}

define i32 @findfa(i32 %arg0) {
entry:
  %a = alloca i32, align 4
  store i32 %arg0, i32* %a, align 4
  %0 = load i32, i32* %a, align 4
  %1 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %0
  %2 = load i32, i32* %1, align 4
  %3 = load i32, i32* %a, align 4
  %4 = icmp eq i32 %2, %3
  br i1 %4, label %if_t0, label %if_f0
if_t0:
  %5 = load i32, i32* %a, align 4
  ret i32 %5
if_f0:
  %6 = load i32, i32* %a, align 4
  %7 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %6
  %8 = load i32, i32* %a, align 4
  %9 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %8
  %10 = load i32, i32* %9, align 4
  %11 = call i32 @findfa(i32 %10)
  store i32 %11, i32* %7, align 4
  %12 = load i32, i32* %a, align 4
  %13 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %12
  %14 = load i32, i32* %13, align 4
  ret i32 %14
if_n0:
  ret i32 0
}

define void @mmerge(i32 %arg0, i32 %arg1) {
entry:
  %a = alloca i32, align 4
  store i32 %arg0, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 %arg1, i32* %b, align 4
  %m = alloca i32, align 4
  %0 = load i32, i32* %a, align 4
  %1 = call i32 @findfa(i32 %0)
  store i32 %1, i32* %m, align 4
  %n = alloca i32, align 4
  %2 = load i32, i32* %b, align 4
  %3 = call i32 @findfa(i32 %2)
  store i32 %3, i32* %n, align 4
  %4 = load i32, i32* %m, align 4
  %5 = load i32, i32* %n, align 4
  %6 = icmp ne i32 %4, %5
  br i1 %6, label %if_t0, label %if_n0
if_t0:
  %7 = load i32, i32* %m, align 4
  %8 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %7
  %9 = load i32, i32* %n, align 4
  store i32 %9, i32* %8, align 4
  br label %if_n0
if_n0:
  ret void
}

define i32 @main() {
entry:
  %t = alloca i32, align 4
  %m = alloca i32, align 4
  %a = alloca i32, align 4
  %b = alloca i32, align 4
  store i32 1, i32* %t, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %t, align 4
  %1 = icmp ne i32 %0, 0
  br i1 %1, label %w_b0, label %w_n0
w_b0:
  %2 = load i32, i32* %t, align 4
  %3 = sub i32 %2, 1
  store i32 %3, i32* %t, align 4
  store i32 4, i32* @n, align 4
  store i32 10, i32* %m, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  %flag = alloca i32, align 4
  store i32 0, i32* %flag, align 4
  %4 = load i32, i32* @n, align 4
  call void @init(i32 %4)
  %k = alloca i32, align 4
  %6 = load i32, i32* @n, align 4
  %7 = load i32, i32* @n, align 4
  %8 = mul i32 %6, %7
  %9 = add i32 %8, 1
  store i32 %9, i32* %k, align 4
  br label %w_c1
w_c1:
  %10 = load i32, i32* %i, align 4
  %11 = load i32, i32* %m, align 4
  %12 = icmp slt i32 %10, %11
  br i1 %12, label %w_b1, label %w_n1
w_b1:
  %13 = call i32 @getint()
  store i32 %13, i32* %a, align 4
  %14 = call i32 @getint()
  store i32 %14, i32* %b, align 4
  %15 = load i32, i32* %flag, align 4
  %16 = icmp eq i32 %15, 0
  %17 = zext i1 %16 to i32
  %18 = icmp ne i32 %17, 0
  br i1 %18, label %if_t2, label %if_n2
if_t2:
  %loc = alloca i32, align 4
  %19 = load i32, i32* @n, align 4
  %20 = load i32, i32* %a, align 4
  %21 = sub i32 %20, 1
  %22 = mul i32 %19, %21
  %23 = load i32, i32* %b, align 4
  %24 = add i32 %22, %23
  store i32 %24, i32* %loc, align 4
  %25 = load i32, i32* %loc, align 4
  %26 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %25
  %27 = load i32, i32* %loc, align 4
  store i32 %27, i32* %26, align 4
  %28 = load i32, i32* %a, align 4
  %29 = icmp eq i32 %28, 1
  br i1 %29, label %if_t3, label %if_n3
if_t3:
  %30 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 0
  store i32 0, i32* %30, align 4
  %31 = load i32, i32* %loc, align 4
  call void @mmerge(i32 %31, i32 0)
  br label %if_n3
if_n3:
  %33 = load i32, i32* %a, align 4
  %34 = load i32, i32* @n, align 4
  %35 = icmp eq i32 %33, %34
  br i1 %35, label %if_t4, label %if_n4
if_t4:
  %36 = load i32, i32* %k, align 4
  %37 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %36
  %38 = load i32, i32* %k, align 4
  store i32 %38, i32* %37, align 4
  %39 = load i32, i32* %loc, align 4
  %40 = load i32, i32* %k, align 4
  call void @mmerge(i32 %39, i32 %40)
  br label %if_n4
if_n4:
  %42 = load i32, i32* %b, align 4
  %43 = load i32, i32* @n, align 4
  %44 = icmp slt i32 %42, %43
  %45 = load i32, i32* %loc, align 4
  %46 = add i32 %45, 1
  %47 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %46
  %48 = load i32, i32* %47, align 4
  %49 = sub i32 0, 1
  %50 = icmp ne i32 %48, %49
  %51 = and i1 %44, %50
  br i1 %51, label %if_t5, label %if_n5
if_t5:
  %52 = load i32, i32* %loc, align 4
  %53 = load i32, i32* %loc, align 4
  %54 = add i32 %53, 1
  call void @mmerge(i32 %52, i32 %54)
  br label %if_n5
if_n5:
  %56 = load i32, i32* %b, align 4
  %57 = icmp sgt i32 %56, 1
  %58 = load i32, i32* %loc, align 4
  %59 = sub i32 %58, 1
  %60 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %59
  %61 = load i32, i32* %60, align 4
  %62 = sub i32 0, 1
  %63 = icmp ne i32 %61, %62
  %64 = and i1 %57, %63
  br i1 %64, label %if_t6, label %if_n6
if_t6:
  %65 = load i32, i32* %loc, align 4
  %66 = load i32, i32* %loc, align 4
  %67 = sub i32 %66, 1
  call void @mmerge(i32 %65, i32 %67)
  br label %if_n6
if_n6:
  %69 = load i32, i32* %a, align 4
  %70 = load i32, i32* @n, align 4
  %71 = icmp slt i32 %69, %70
  %72 = load i32, i32* %loc, align 4
  %73 = load i32, i32* @n, align 4
  %74 = add i32 %72, %73
  %75 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %74
  %76 = load i32, i32* %75, align 4
  %77 = sub i32 0, 1
  %78 = icmp ne i32 %76, %77
  %79 = and i1 %71, %78
  br i1 %79, label %if_t7, label %if_n7
if_t7:
  %80 = load i32, i32* %loc, align 4
  %81 = load i32, i32* %loc, align 4
  %82 = load i32, i32* @n, align 4
  %83 = add i32 %81, %82
  call void @mmerge(i32 %80, i32 %83)
  br label %if_n7
if_n7:
  %85 = load i32, i32* %a, align 4
  %86 = icmp sgt i32 %85, 1
  %87 = load i32, i32* %loc, align 4
  %88 = load i32, i32* @n, align 4
  %89 = sub i32 %87, %88
  %90 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %89
  %91 = load i32, i32* %90, align 4
  %92 = sub i32 0, 1
  %93 = icmp ne i32 %91, %92
  %94 = and i1 %86, %93
  br i1 %94, label %if_t8, label %if_n8
if_t8:
  %95 = load i32, i32* %loc, align 4
  %96 = load i32, i32* %loc, align 4
  %97 = load i32, i32* @n, align 4
  %98 = sub i32 %96, %97
  call void @mmerge(i32 %95, i32 %98)
  br label %if_n8
if_n8:
  %100 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 0
  %101 = load i32, i32* %100, align 4
  %102 = sub i32 0, 1
  %103 = icmp ne i32 %101, %102
  %104 = load i32, i32* %k, align 4
  %105 = getelementptr [110 x i32], [110 x i32]* @array, i32 0, i32 %104
  %106 = load i32, i32* %105, align 4
  %107 = sub i32 0, 1
  %108 = icmp ne i32 %106, %107
  %109 = and i1 %103, %108
  %110 = call i32 @findfa(i32 0)
  %111 = load i32, i32* %k, align 4
  %112 = call i32 @findfa(i32 %111)
  %113 = icmp eq i32 %110, %112
  %114 = and i1 %109, %113
  br i1 %114, label %if_t9, label %if_n9
if_t9:
  store i32 1, i32* %flag, align 4
  %tmp = alloca i32, align 4
  %115 = load i32, i32* %i, align 4
  %116 = add i32 %115, 1
  store i32 %116, i32* %tmp, align 4
  %117 = load i32, i32* %tmp, align 4
  call void @putint(i32 %117)
  call void @putch(i32 10)
  br label %if_n9
if_n9:
  br label %if_n2
if_n2:
  %120 = load i32, i32* %i, align 4
  %121 = add i32 %120, 1
  store i32 %121, i32* %i, align 4
  br label %w_c1
w_n1:
  %122 = load i32, i32* %flag, align 4
  %123 = icmp eq i32 %122, 0
  %124 = zext i1 %123 to i32
  %125 = icmp ne i32 %124, 0
  br i1 %125, label %if_t10, label %if_n10
if_t10:
  %126 = sub i32 0, 1
  call void @putint(i32 %126)
  call void @putch(i32 10)
  br label %if_n10
if_n10:
  br label %w_c0
w_n0:
  ret i32 0
}

declare i32 @getint()

declare void @putint(i32)

declare void @putch(i32)

