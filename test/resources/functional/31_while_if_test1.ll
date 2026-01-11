; ModuleID = 'moudle'
source_filename = "moudle"

define i32 @whileIf() {
entry:
  %a_0 = alloca i32, align 4
  store i32 0, i32* %a_0, align 4
  %b_1 = alloca i32, align 4
  store i32 0, i32* %b_1, align 4
  br label %w_c0
w_c0:
  %0 = load i32, i32* %a_0, align 4
  %1 = icmp slt i32 %0, 100
  br i1 %1, label %w_b0, label %w_n0
w_b0:
  %2 = load i32, i32* %a_0, align 4
  %3 = icmp eq i32 %2, 5
  br i1 %3, label %if_t1, label %if_f1
if_t1:
  store i32 25, i32* %b_1, align 4
  br label %if_n1
if_f1:
  %4 = load i32, i32* %a_0, align 4
  %5 = icmp eq i32 %4, 10
  br i1 %5, label %if_t2, label %if_f2
if_t2:
  store i32 42, i32* %b_1, align 4
  br label %if_n2
if_f2:
  %6 = load i32, i32* %a_0, align 4
  %7 = mul i32 %6, 2
  store i32 %7, i32* %b_1, align 4
  br label %if_n2
if_n2:
  br label %if_n1
if_n1:
  %8 = load i32, i32* %a_0, align 4
  %9 = add i32 %8, 1
  store i32 %9, i32* %a_0, align 4
  br label %w_c0
w_n0:
  %10 = load i32, i32* %b_1, align 4
  ret i32 %10
}

define i32 @main() {
entry:
  %0 = call i32 @whileIf()
  ret i32 %0
}

