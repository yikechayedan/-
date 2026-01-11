; ModuleID = 'moudle'
source_filename = "moudle"

@__HELLO = global [100 x i32] [i32 87, i32 101, i32 108, i32 99, i32 111, i32 109, i32 101, i32 32, i32 116, i32 111, i32 32, i32 116, i32 104, i32 101, i32 32, i32 74, i32 97, i32 112, i32 97, i32 114, i32 105, i32 32, i32 80, i32 97, i32 114, i32 107, i32 33, i32 10], align 4
@N4__mE___ = global [6 x [50 x i32]] [[i32 83, i32 97, i32 97, i32 98, i32 97, i32 114, i32 117], [i32 75, i32 97, i32 98, i32 97, i32 110], [i32 72, i32 97, i32 115, i32 104, i32 105, i32 98, i32 105, i32 114, i32 111, i32 107, i32 111, i32 117], [i32 65, i32 114, i32 97, i32 105, i32 103, i32 117, i32 109, i32 97], [i32 72, i32 117, i32 110, i32 98, i32 111, i32 114, i32 117, i32 116, i32 111, i32 32, i32 80, i32 101, i32 110, i32 103, i32 105, i32 110], [i32 84, i32 97, i32 105, i32 114, i32 105, i32 107, i32 117, i32 32, i32 79, i32 111, i32 107, i32 97, i32 109, i32 105]], align 4
@saY_HeI10_To = global [40 x i32] [i32 32, i32 115, i32 97, i32 121, i32 115, i32 32, i32 104, i32 101, i32 108, i32 108, i32 111, i32 32, i32 116, i32 111, i32 32], align 4
@RET = global [5 x i32] [i32 10], align 4

define i32 @putstr(i32 %arg0) {
entry:
  %str = alloca i32, align 4
  store i32 %arg0, i32* %str, align 4
  %iNd__1X = alloca i32, align 4
  store i32 0, i32* %iNd__1X, align 4
  br label %while_cond_0
while_cond_0:
  %0 = load i32, i32* %iNd__1X, align 4
  %1 = getelementptr i32, i32* %str, i32 %0
  %2 = load i32, i32* %1, align 4
  %3 = icmp ne i32 %2, 0
  br i1 %3, label %while_body_1, label %while_next_2
while_body_1:
  %4 = load i32, i32* %iNd__1X, align 4
  %5 = getelementptr i32, i32* %str, i32 %4
  %6 = load i32, i32* %5, align 4
  call void @putch(i32 %6)
  %8 = load i32, i32* %iNd__1X, align 4
  %9 = add i32 %8, 1
  store i32 %9, i32* %iNd__1X, align 4
  br label %while_cond_0
while_next_2:
  %10 = load i32, i32* %iNd__1X, align 4
  ret i32 %10
}

declare void @putch(i32)

define i32 @main() {
entry:
  %0 = load [100 x i32], [100 x i32]* @__HELLO, align 4
  %1 = call i32 @putstr([100 x i32] %0)
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  br label %while_cond_0
while_cond_0:
  %2 = icmp ne i32 1, 0
  br i1 %2, label %while_body_1, label %while_next_2
while_body_1:
  %_ = alloca i32, align 4
  %3 = load i32, i32* %i, align 4
  %4 = sdiv i32 %3, 6
  store i32 %4, i32* %_, align 4
  %__ = alloca i32, align 4
  %5 = load i32, i32* %i, align 4
  %6 = srem i32 %5, 6
  store i32 %6, i32* %__, align 4
  %7 = load i32, i32* %_, align 4
  %8 = load i32, i32* %__, align 4
  %9 = icmp ne i32 %7, %8
  br i1 %9, label %if_true_3, label %if_next_4
if_true_3:
  %10 = load i32, i32* %_, align 4
  %11 = getelementptr [6 x [50 x i32]], [6 x [50 x i32]]* @N4__mE___, i32 0, i32 %10
  %12 = load [50 x i32], [50 x i32]* %11, align 4
  %13 = call i32 @putstr([50 x i32] %12)
  %14 = load [40 x i32], [40 x i32]* @saY_HeI10_To, align 4
  %15 = call i32 @putstr([40 x i32] %14)
  %16 = load i32, i32* %__, align 4
  %17 = getelementptr [6 x [50 x i32]], [6 x [50 x i32]]* @N4__mE___, i32 0, i32 %16
  %18 = load [50 x i32], [50 x i32]* %17, align 4
  %19 = call i32 @putstr([50 x i32] %18)
  %20 = load [5 x i32], [5 x i32]* @RET, align 4
  %21 = call i32 @putstr([5 x i32] %20)
  br label %if_next_4
if_next_4:
  %22 = load i32, i32* %i, align 4
  %23 = mul i32 %22, 17
  %24 = add i32 %23, 23
  %25 = srem i32 %24, 32
  store i32 %25, i32* %i, align 4
  %26 = load i32, i32* %i, align 4
  %27 = icmp eq i32 %26, 0
  br i1 %27, label %if_true_5, label %if_next_6
if_true_5:
  br label %while_next_2
if_next_6:
  br label %while_cond_0
while_next_2:
  ret i32 0
}

