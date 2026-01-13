; ModuleID = 'module'
source_filename = "module"

define void @reverse(i32 %arg0) {
entry:
  %n_0 = alloca i32, align 4
  store i32 %arg0, i32* %n_0, align 4
  %var_1 = alloca i32, align 4
  %0 = load i32, i32* %n_0, align 4
  %1 = icmp sle i32 %0, 1
  br i1 %1, label %if_t0, label %if_f0
if_t0:
  %2 = load i32, i32* %var_1, align 4
  %3 = call i32 @getint()
  store i32 %3, i32* %var_1, align 4
  %4 = load i32, i32* %var_1, align 4
  call void @putint(i32 %4)
  br label %if_n0
if_f0:
  %5 = load i32, i32* %var_1, align 4
  %6 = call i32 @getint()
  store i32 %6, i32* %var_1, align 4
  %7 = load i32, i32* %n_0, align 4
  %8 = sub i32 %7, 1
  call void @reverse(i32 %8)
  %9 = load i32, i32* %var_1, align 4
  call void @putint(i32 %9)
  br label %if_n0
if_n0:
  ret void
}

declare i32 @getint()

declare void @putint(i32)

define i32 @main() {
entry:
  %var_2 = alloca i32, align 4
  store i32 200, i32* %var_2, align 4
  %0 = load i32, i32* %var_2, align 4
  call void @reverse(i32 %0)
  ret i32 0
}

