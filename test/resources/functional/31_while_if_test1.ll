; ModuleID = 'module'
source_filename = "module"

define i32 @whileIf() {
entry:
  %var_0 = alloca i32, align 4
  %0 = load i32, i32* %var_0, align 4
  store i32 0, i32* %var_0, align 4
  %var_1 = alloca i32, align 4
  %1 = load i32, i32* %var_1, align 4
  store i32 0, i32* %var_1, align 4
  br label %w_c0
w_c0:
  %2 = load i32, i32* %var_0, align 4
  %3 = icmp slt i32 %2, 100
  br i1 %3, label %w_b0, label %w_n0
w_b0:
  %4 = load i32, i32* %var_0, align 4
  %5 = icmp eq i32 %4, 5
  br i1 %5, label %if_t1, label %if_f1
if_t1:
  %6 = load i32, i32* %var_1, align 4
  store i32 25, i32* %var_1, align 4
  br label %if_n1
if_f1:
  %7 = load i32, i32* %var_0, align 4
  %8 = icmp eq i32 %7, 10
  br i1 %8, label %if_t2, label %if_f2
if_t2:
  %9 = load i32, i32* %var_1, align 4
  store i32 42, i32* %var_1, align 4
  br label %if_n2
if_f2:
  %10 = load i32, i32* %var_1, align 4
  %11 = load i32, i32* %var_0, align 4
  %12 = mul i32 %11, 2
  store i32 %12, i32* %var_1, align 4
  br label %if_n2
if_n2:
  br label %if_n1
if_n1:
  %13 = load i32, i32* %var_0, align 4
  %14 = load i32, i32* %var_0, align 4
  %15 = add i32 %14, 1
  store i32 %15, i32* %var_0, align 4
  br label %w_c0
w_n0:
  %16 = load i32, i32* %var_1, align 4
  ret i32 %16
}

define i32 @main() {
entry:
  %0 = call i32 @whileIf()
  ret i32 %0
}

