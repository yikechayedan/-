; ModuleID = 'moudle'
source_filename = "moudle"

@N = global i32 10000, align 4

define i32 @long_array(i32 %arg0) {
entry:
  %k = alloca i32, align 4
  store i32 %arg0, i32* %k, align 4
  %a1 = alloca [0 x i32], align 4
  %a2 = alloca [0 x i32], align 4
  %a3 = alloca [0 x i32], align 4
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %i, align 4
  %1 = load i32, i32* @N, align 4
  %2 = icmp slt i32 %0, %1
  br i1 %2, label %w_b0, label %w_n0
w_b0:
  %3 = load i32, i32* %i, align 4
  %4 = getelementptr [0 x i32], [0 x i32]* %a1, i32 0, i32 %3
  %5 = load i32, i32* %i, align 4
  %6 = load i32, i32* %i, align 4
  %7 = mul i32 %5, %6
  %8 = srem i32 %7, 10
  store i32 %8, i32* %4, align 4
  %9 = load i32, i32* %i, align 4
  %10 = add i32 %9, 1
  store i32 %10, i32* %i, align 4
  br label %w_c0
w_n0:
  store i32 0, i32* %i, align 4
  br label %w_c1
w_c1:
  %11 = load i32, i32* %i, align 4
  %12 = load i32, i32* @N, align 4
  %13 = icmp slt i32 %11, %12
  br i1 %13, label %w_b1, label %w_n1
w_b1:
  %14 = load i32, i32* %i, align 4
  %15 = getelementptr [0 x i32], [0 x i32]* %a2, i32 0, i32 %14
  %16 = load i32, i32* %i, align 4
  %17 = getelementptr [0 x i32], [0 x i32]* %a1, i32 0, i32 %16
  %18 = load i32, i32* %17, align 4
  %19 = load i32, i32* %i, align 4
  %20 = getelementptr [0 x i32], [0 x i32]* %a1, i32 0, i32 %19
  %21 = load i32, i32* %20, align 4
  %22 = mul i32 %18, %21
  %23 = srem i32 %22, 10
  store i32 %23, i32* %15, align 4
  %24 = load i32, i32* %i, align 4
  %25 = add i32 %24, 1
  store i32 %25, i32* %i, align 4
  br label %w_c1
w_n1:
  store i32 0, i32* %i, align 4
  br label %w_c2
w_c2:
  %26 = load i32, i32* %i, align 4
  %27 = load i32, i32* @N, align 4
  %28 = icmp slt i32 %26, %27
  br i1 %28, label %w_b2, label %w_n2
w_b2:
  %29 = load i32, i32* %i, align 4
  %30 = getelementptr [0 x i32], [0 x i32]* %a3, i32 0, i32 %29
  %31 = load i32, i32* %i, align 4
  %32 = getelementptr [0 x i32], [0 x i32]* %a2, i32 0, i32 %31
  %33 = load i32, i32* %32, align 4
  %34 = load i32, i32* %i, align 4
  %35 = getelementptr [0 x i32], [0 x i32]* %a2, i32 0, i32 %34
  %36 = load i32, i32* %35, align 4
  %37 = mul i32 %33, %36
  %38 = srem i32 %37, 100
  %39 = load i32, i32* %i, align 4
  %40 = getelementptr [0 x i32], [0 x i32]* %a1, i32 0, i32 %39
  %41 = load i32, i32* %40, align 4
  %42 = add i32 %38, %41
  store i32 %42, i32* %30, align 4
  %43 = load i32, i32* %i, align 4
  %44 = add i32 %43, 1
  store i32 %44, i32* %i, align 4
  br label %w_c2
w_n2:
  %ans = alloca i32, align 4
  store i32 0, i32* %ans, align 4
  store i32 0, i32* %i, align 4
  br label %w_c3
w_c3:
  %45 = load i32, i32* %i, align 4
  %46 = load i32, i32* @N, align 4
  %47 = icmp slt i32 %45, %46
  br i1 %47, label %w_b3, label %w_n3
w_b3:
  %48 = load i32, i32* %i, align 4
  %49 = icmp slt i32 %48, 10
  br i1 %49, label %if_t4, label %if_f4
if_t4:
  %50 = load i32, i32* %ans, align 4
  %51 = load i32, i32* %i, align 4
  %52 = getelementptr [0 x i32], [0 x i32]* %a3, i32 0, i32 %51
  %53 = load i32, i32* %52, align 4
  %54 = add i32 %50, %53
  %55 = srem i32 %54, 1333
  store i32 %55, i32* %ans, align 4
  %56 = load i32, i32* %ans, align 4
  call void @putint(i32 %56)
  br label %if_n4
if_f4:
  %58 = load i32, i32* %i, align 4
  %59 = icmp slt i32 %58, 20
  br i1 %59, label %if_t5, label %if_f5
if_t5:
  %j = alloca i32, align 4
  %60 = load i32, i32* @N, align 4
  %61 = sdiv i32 %60, 2
  store i32 %61, i32* %j, align 4
  br label %w_c6
w_c6:
  %62 = load i32, i32* %j, align 4
  %63 = load i32, i32* @N, align 4
  %64 = icmp slt i32 %62, %63
  br i1 %64, label %w_b6, label %w_n6
w_b6:
  %65 = load i32, i32* %ans, align 4
  %66 = load i32, i32* %i, align 4
  %67 = getelementptr [0 x i32], [0 x i32]* %a3, i32 0, i32 %66
  %68 = load i32, i32* %67, align 4
  %69 = add i32 %65, %68
  %70 = load i32, i32* %j, align 4
  %71 = getelementptr [0 x i32], [0 x i32]* %a1, i32 0, i32 %70
  %72 = load i32, i32* %71, align 4
  %73 = sub i32 %69, %72
  store i32 %73, i32* %ans, align 4
  %74 = load i32, i32* %j, align 4
  %75 = add i32 %74, 1
  store i32 %75, i32* %j, align 4
  br label %w_c6
w_n6:
  %76 = load i32, i32* %ans, align 4
  call void @putint(i32 %76)
  br label %if_n5
if_f5:
  %78 = load i32, i32* %i, align 4
  %79 = icmp slt i32 %78, 30
  br i1 %79, label %if_t7, label %if_f7
if_t7:
  %j = alloca i32, align 4
  %80 = load i32, i32* @N, align 4
  %81 = sdiv i32 %80, 2
  store i32 %81, i32* %j, align 4
  br label %w_c8
w_c8:
  %82 = load i32, i32* %j, align 4
  %83 = load i32, i32* @N, align 4
  %84 = icmp slt i32 %82, %83
  br i1 %84, label %w_b8, label %w_n8
w_b8:
  %85 = load i32, i32* %j, align 4
  %86 = icmp sgt i32 %85, 2233
  br i1 %86, label %if_t9, label %if_f9
if_t9:
  %87 = load i32, i32* %ans, align 4
  %88 = load i32, i32* %i, align 4
  %89 = getelementptr [0 x i32], [0 x i32]* %a2, i32 0, i32 %88
  %90 = load i32, i32* %89, align 4
  %91 = add i32 %87, %90
  %92 = load i32, i32* %j, align 4
  %93 = getelementptr [0 x i32], [0 x i32]* %a1, i32 0, i32 %92
  %94 = load i32, i32* %93, align 4
  %95 = sub i32 %91, %94
  store i32 %95, i32* %ans, align 4
  %96 = load i32, i32* %j, align 4
  %97 = add i32 %96, 1
  store i32 %97, i32* %j, align 4
  br label %if_n9
if_f9:
  %98 = load i32, i32* %ans, align 4
  %99 = load i32, i32* %i, align 4
  %100 = getelementptr [0 x i32], [0 x i32]* %a1, i32 0, i32 %99
  %101 = load i32, i32* %100, align 4
  %102 = add i32 %98, %101
  %103 = load i32, i32* %j, align 4
  %104 = getelementptr [0 x i32], [0 x i32]* %a3, i32 0, i32 %103
  %105 = load i32, i32* %104, align 4
  %106 = add i32 %102, %105
  %107 = srem i32 %106, 13333
  store i32 %107, i32* %ans, align 4
  %108 = load i32, i32* %j, align 4
  %109 = add i32 %108, 2
  store i32 %109, i32* %j, align 4
  br label %if_n9
if_n9:
  br label %w_c8
w_n8:
  %110 = load i32, i32* %ans, align 4
  call void @putint(i32 %110)
  br label %if_n7
if_f7:
  %112 = load i32, i32* %ans, align 4
  %113 = load i32, i32* %i, align 4
  %114 = getelementptr [0 x i32], [0 x i32]* %a3, i32 0, i32 %113
  %115 = load i32, i32* %114, align 4
  %116 = load i32, i32* %k, align 4
  %117 = mul i32 %115, %116
  %118 = add i32 %112, %117
  %119 = srem i32 %118, 99988
  store i32 %119, i32* %ans, align 4
  br label %if_n7
if_n7:
  br label %if_n5
if_n5:
  br label %if_n4
if_n4:
  %120 = load i32, i32* %i, align 4
  %121 = add i32 %120, 1
  store i32 %121, i32* %i, align 4
  br label %w_c3
w_n3:
  %122 = load i32, i32* %ans, align 4
  ret i32 %122
}

declare void @putint(i32)

define i32 @main() {
entry:
  %0 = call i32 @long_array(i32 9)
  ret i32 %0
}

