; ModuleID = 'moudle'
source_filename = "moudle"

@k = global i32 zeroinitializer, align 4
@n = global i32 10, align 4

define i32 @main() {
entry:
  %i = alloca i32, align 4
  store i32 0, i32* %i, align 4
  store i32 1, i32* @k, align 4
  br label %while_cond_0
while_cond_0:
  %0 = load i32, i32* %i, align 4
  %1 = load i32, i32* @n, align 4
  %2 = sub i32 %1, 1
  %3 = icmp sle i32 %0, %2
  br i1 %3, label %while_body_1, label %while_next_2
while_body_1:
  %4 = load i32, i32* %i, align 4
  %5 = add i32 %4, 1
  store i32 %5, i32* %i, align 4
  %6 = load i32, i32* @k, align 4
  %7 = add i32 %6, 1
  %8 = load i32, i32* @k, align 4
  %9 = load i32, i32* @k, align 4
  %10 = add i32 %8, %9
  store i32 %10, i32* @k, align 4
  br label %while_cond_0
while_next_2:
  %11 = load i32, i32* @k, align 4
  call void @putint(i32 %11)
  %13 = load i32, i32* @k, align 4
  ret i32 %13
}

declare void @putint(i32)

