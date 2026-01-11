; ModuleID = 'moudle'
source_filename = "moudle"

define void @reverse(i32 %arg0) {
entry:
  %n_0 = alloca i32, align 4
  store i32 %arg0, i32* %n_0, align 4
  %next_1 = alloca i32, align 4
  %0 = load i32, i32* %n_0, align 4
  %1 = icmp sle i32 %0, 1
  br i1 %1, label %if_t0, label %if_f0
if_t0:
  %2 = call i32 @getint()
  store i32 %2, i32* %next_1, align 4
  %3 = load i32, i32* %next_1, align 4
  call void @putint(i32 %3)
  br label %if_n0
if_f0:
  %4 = call i32 @getint()
  store i32 %4, i32* %next_1, align 4
  %5 = load i32, i32* %n_0, align 4
  %6 = sub i32 %5, 1
  call void @reverse(i32 %6)
  %7 = load i32, i32* %next_1, align 4
  call void @putint(i32 %7)
  br label %if_n0
if_n0:
  ret void
}

declare i32 @getint()

declare void @putint(i32)

define i32 @main() {
entry:
  %i_2 = alloca i32, align 4
  store i32 200, i32* %i_2, align 4
  %0 = load i32, i32* %i_2, align 4
  call void @reverse(i32 %0)
  ret i32 0
}

