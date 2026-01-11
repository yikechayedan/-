; ModuleID = 'moudle'
source_filename = "moudle"

define void @reverse(i32 %arg0) {
entry:
  %n = alloca i32, align 4
  store i32 %arg0, i32* %n, align 4
  %next = alloca i32, align 4
  %0 = load i32, i32* %n, align 4
  %1 = icmp sle i32 %0, 1
  br i1 %1, label %if_t0, label %if_f0
if_t0:
  %2 = call i32 @getint()
  store i32 %2, i32* %next, align 4
  %3 = load i32, i32* %next, align 4
  call void @putint(i32 %3)
  br label %if_n0
if_f0:
  %5 = call i32 @getint()
  store i32 %5, i32* %next, align 4
  %6 = load i32, i32* %n, align 4
  %7 = sub i32 %6, 1
  call void @reverse(i32 %7)
  %9 = load i32, i32* %next, align 4
  call void @putint(i32 %9)
  br label %if_n0
if_n0:
  ret void
}

declare i32 @getint()

declare void @putint(i32)

define i32 @main() {
entry:
  %i = alloca i32, align 4
  store i32 200, i32* %i, align 4
  %0 = load i32, i32* %i, align 4
  call void @reverse(i32 %0)
  ret i32 0
}

