; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @get_one(i32 %arg0) {
entry:
  %a = alloca i32, align 4
  store i32 %arg0, i32* %a, align 4
  ret i32 1
}

define i32 @deepWhileBr(i32 %arg0, i32 %arg1) {
entry:
  %a = alloca i32, align 4
  store i32 %arg0, i32* %a, align 4
  %b = alloca i32, align 4
  store i32 %arg1, i32* %b, align 4
  %c = alloca i32, align 4
  %0 = load i32, i32* %a, align 4
  %1 = load i32, i32* %b, align 4
  %2 = add i32 %0, %1
  store i32 %2, i32* %c, align 4
  br label %while_cond_0
while_cond_0:
  %3 = load i32, i32* %c, align 4
  %4 = icmp slt i32 %3, 75
  br i1 %4, label %while_body_1, label %while_next_2
while_body_1:
  %d = alloca i32, align 4
  store i32 42, i32* %d, align 4
  %5 = load i32, i32* %c, align 4
  %6 = icmp slt i32 %5, 100
  br i1 %6, label %if_true_3, label %if_next_4
if_true_3:
  %7 = load i32, i32* %c, align 4
  %8 = load i32, i32* %d, align 4
  %9 = add i32 %7, %8
  store i32 %9, i32* %c, align 4
  %10 = load i32, i32* %c, align 4
  %11 = icmp sgt i32 %10, 99
  br i1 %11, label %if_true_5, label %if_next_6
if_true_5:
  %e = alloca i32, align 4
  %12 = load i32, i32* %d, align 4
  %13 = mul i32 %12, 2
  store i32 %13, i32* %e, align 4
  %14 = call i32 @get_one(i32 0)
  %15 = icmp eq i32 %14, 1
  br i1 %15, label %if_true_7, label %if_next_8
if_true_7:
  %16 = load i32, i32* %e, align 4
  %17 = mul i32 %16, 2
  store i32 %17, i32* %c, align 4
  br label %if_next_8
if_next_8:
  br label %if_next_6
if_next_6:
  br label %if_next_4
if_next_4:
  br label %while_cond_0
while_next_2:
  %18 = load i32, i32* %c, align 4
  ret i32 %18
}

define i32 @main() {
entry:
  %p = alloca i32, align 4
  store i32 2, i32* %p, align 4
  %0 = load i32, i32* %p, align 4
  %1 = load i32, i32* %p, align 4
  %2 = call i32 @deepWhileBr(i32 %0, i32 %1)
  store i32 %2, i32* %p, align 4
  %3 = load i32, i32* %p, align 4
  call void @putint(i32 %3)
  ret i32 0
}

declare void @putint(i32)

