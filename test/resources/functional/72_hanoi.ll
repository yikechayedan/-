; ModuleID = 'module'
source_filename = "module"

define void @move(i32 %arg0, i32 %arg1) {
entry:
  %x_0 = alloca i32, align 4
  store i32 %arg0, i32* %x_0, align 4
  %y_1 = alloca i32, align 4
  store i32 %arg1, i32* %y_1, align 4
  %0 = load i32, i32* %x_0, align 4
  call void @putint(i32 %0)
  call void @putch(i32 32)
  %1 = load i32, i32* %y_1, align 4
  call void @putint(i32 %1)
  call void @putch(i32 44)
  call void @putch(i32 32)
  ret void
}

declare void @putint(i32)

declare void @putch(i32)

define void @hanoi(i32 %arg0, i32 %arg1, i32 %arg2, i32 %arg3) {
entry:
  %n_2 = alloca i32, align 4
  store i32 %arg0, i32* %n_2, align 4
  %one_3 = alloca i32, align 4
  store i32 %arg1, i32* %one_3, align 4
  %two_4 = alloca i32, align 4
  store i32 %arg2, i32* %two_4, align 4
  %three_5 = alloca i32, align 4
  store i32 %arg3, i32* %three_5, align 4
  %0 = load i32, i32* %n_2, align 4
  %1 = icmp eq i32 %0, 1
  br i1 %1, label %if_t0, label %if_f0
if_t0:
  %2 = load i32, i32* %one_3, align 4
  %3 = load i32, i32* %three_5, align 4
  call void @move(i32 %2, i32 %3)
  br label %if_n0
if_f0:
  %4 = load i32, i32* %n_2, align 4
  %5 = sub i32 %4, 1
  %6 = load i32, i32* %one_3, align 4
  %7 = load i32, i32* %three_5, align 4
  %8 = load i32, i32* %two_4, align 4
  call void @hanoi(i32 %5, i32 %6, i32 %7, i32 %8)
  %9 = load i32, i32* %one_3, align 4
  %10 = load i32, i32* %three_5, align 4
  call void @move(i32 %9, i32 %10)
  %11 = load i32, i32* %n_2, align 4
  %12 = sub i32 %11, 1
  %13 = load i32, i32* %two_4, align 4
  %14 = load i32, i32* %one_3, align 4
  %15 = load i32, i32* %three_5, align 4
  call void @hanoi(i32 %12, i32 %13, i32 %14, i32 %15)
  br label %if_n0
if_n0:
  ret void
}

define i32 @main() {
entry:
  %var_6 = alloca i32, align 4
  %0 = call i32 @getint()
  store i32 %0, i32* %var_6, align 4
  br label %w_c0
w_c0:
  %1 = load i32, i32* %var_6, align 4
  %2 = icmp sgt i32 %1, 0
  br i1 %2, label %w_b0, label %w_n0
w_b0:
  %3 = call i32 @getint()
  call void @hanoi(i32 %3, i32 1, i32 2, i32 3)
  call void @putch(i32 10)
  %4 = load i32, i32* %var_6, align 4
  %5 = load i32, i32* %var_6, align 4
  %6 = sub i32 %5, 1
  store i32 %6, i32* %var_6, align 4
  br label %w_c0
w_n0:
  ret i32 0
}

declare i32 @getint()

