; ModuleID = 'moudle'
source_filename = "moudle"

define void @move(i32 %arg0, i32 %arg1) {
entry:
  %x = alloca i32, align 4
  store i32 %arg0, i32* %x, align 4
  %y = alloca i32, align 4
  store i32 %arg1, i32* %y, align 4
  %0 = load i32, i32* %x, align 4
  call void @putint(i32 %0)
  call void @putch(i32 32)
  %3 = load i32, i32* %y, align 4
  call void @putint(i32 %3)
  call void @putch(i32 44)
  call void @putch(i32 32)
  ret void
}

declare void @putint(i32)

declare void @putch(i32)

define void @hanoi(i32 %arg0, i32 %arg1, i32 %arg2, i32 %arg3) {
entry:
  %n = alloca i32, align 4
  store i32 %arg0, i32* %n, align 4
  %one = alloca i32, align 4
  store i32 %arg1, i32* %one, align 4
  %two = alloca i32, align 4
  store i32 %arg2, i32* %two, align 4
  %three = alloca i32, align 4
  store i32 %arg3, i32* %three, align 4
  %0 = load i32, i32* %n, align 4
  %1 = icmp eq i32 %0, 1
  br i1 %1, label %if_t0, label %if_f0
if_t0:
  %2 = load i32, i32* %one, align 4
  %3 = load i32, i32* %three, align 4
  call void @move(i32 %2, i32 %3)
  br label %if_n0
if_f0:
  %5 = load i32, i32* %n, align 4
  %6 = sub i32 %5, 1
  %7 = load i32, i32* %one, align 4
  %8 = load i32, i32* %three, align 4
  %9 = load i32, i32* %two, align 4
  call void @hanoi(i32 %6, i32 %7, i32 %8, i32 %9)
  %11 = load i32, i32* %one, align 4
  %12 = load i32, i32* %three, align 4
  call void @move(i32 %11, i32 %12)
  %14 = load i32, i32* %n, align 4
  %15 = sub i32 %14, 1
  %16 = load i32, i32* %two, align 4
  %17 = load i32, i32* %one, align 4
  %18 = load i32, i32* %three, align 4
  call void @hanoi(i32 %15, i32 %16, i32 %17, i32 %18)
  br label %if_n0
if_n0:
  ret void
}

define i32 @main() {
entry:
  %n = alloca i32, align 4
  %0 = call i32 @getint()
  store i32 %0, i32* %n, align 4
  br label %w_c0
w_c0:
  %1 = load i32, i32* %n, align 4
  %2 = icmp sgt i32 %1, 0
  br i1 %2, label %w_b0, label %w_n0
w_b0:
  %3 = call i32 @getint()
  call void @hanoi(i32 %3, i32 1, i32 2, i32 3)
  call void @putch(i32 10)
  %6 = load i32, i32* %n, align 4
  %7 = sub i32 %6, 1
  store i32 %7, i32* %n, align 4
  br label %w_c0
w_n0:
  ret i32 0
}

declare i32 @getint()

