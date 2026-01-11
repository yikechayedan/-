; ModuleID = 'moudle'
source_filename = "moudle"

@a = global i32 7, align 4

define i32 @func() {
entry:
  %b_0 = alloca i32, align 4
  %0 = load i32, i32* @a, align 4
  store i32 %0, i32* %b_0, align 4
  %a_1 = alloca i32, align 4
  store i32 1, i32* %a_1, align 4
  %1 = load i32, i32* %a_1, align 4
  %2 = load i32, i32* %b_0, align 4
  %3 = icmp eq i32 %1, %2
  br i1 %3, label %if_t0, label %if_f0
if_t0:
  %4 = load i32, i32* %a_1, align 4
  %5 = add i32 %4, 1
  store i32 %5, i32* %a_1, align 4
  ret i32 1
if_f0:
  ret i32 0
if_n0:
  ret i32 0
}

define i32 @main() {
entry:
  %result_2 = alloca i32, align 4
  store i32 0, i32* %result_2, align 4
  %i_3 = alloca i32, align 4
  store i32 0, i32* %i_3, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %i_3, align 4
  %1 = icmp slt i32 %0, 100
  br i1 %1, label %w_b0, label %w_n0
w_b0:
  %2 = call i32 @func()
  %3 = icmp eq i32 %2, 1
  br i1 %3, label %if_t1, label %if_n1
if_t1:
  %4 = load i32, i32* %result_2, align 4
  %5 = add i32 %4, 1
  store i32 %5, i32* %result_2, align 4
  br label %if_n1
if_n1:
  %6 = load i32, i32* %i_3, align 4
  %7 = add i32 %6, 1
  store i32 %7, i32* %i_3, align 4
  br label %w_c0
w_n0:
  %8 = load i32, i32* %result_2, align 4
  %9 = icmp slt i32 %8, 100
  br i1 %9, label %if_t2, label %if_f2
if_t2:
  call void @putint(i32 1)
  br label %if_n2
if_f2:
  call void @putint(i32 0)
  br label %if_n2
if_n2:
  ret i32 0
}

declare void @putint(i32)

