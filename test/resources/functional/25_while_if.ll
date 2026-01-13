; ModuleID = 'module'
source_filename = "module"

define i32 @get_one(i32 %arg0) {
entry:
  %a_0 = alloca i32, align 4
  store i32 %arg0, i32* %a_0, align 4
  ret i32 1
}

define i32 @deepWhileBr(i32 %arg0, i32 %arg1) {
entry:
  %a_1 = alloca i32, align 4
  store i32 %arg0, i32* %a_1, align 4
  %b_2 = alloca i32, align 4
  store i32 %arg1, i32* %b_2, align 4
  %var_3 = alloca i32, align 4
  %0 = load i32, i32* %var_3, align 4
  %1 = load i32, i32* %a_1, align 4
  %2 = load i32, i32* %b_2, align 4
  %3 = add i32 %1, %2
  store i32 %3, i32* %var_3, align 4
  br label %w_c0
w_c0:
  %4 = load i32, i32* %var_3, align 4
  %5 = icmp slt i32 %4, 75
  br i1 %5, label %w_b0, label %w_n0
w_b0:
  %var_4 = alloca i32, align 4
  %6 = load i32, i32* %var_4, align 4
  store i32 42, i32* %var_4, align 4
  %7 = load i32, i32* %var_3, align 4
  %8 = icmp slt i32 %7, 100
  br i1 %8, label %if_t1, label %if_n1
if_t1:
  %9 = load i32, i32* %var_3, align 4
  %10 = load i32, i32* %var_3, align 4
  %11 = load i32, i32* %var_4, align 4
  %12 = add i32 %10, %11
  store i32 %12, i32* %var_3, align 4
  %13 = load i32, i32* %var_3, align 4
  %14 = icmp sgt i32 %13, 99
  br i1 %14, label %if_t2, label %if_n2
if_t2:
  %var_5 = alloca i32, align 4
  %15 = load i32, i32* %var_5, align 4
  %16 = load i32, i32* %var_4, align 4
  %17 = mul i32 %16, 2
  store i32 %17, i32* %var_5, align 4
  %18 = call i32 @get_one(i32 0)
  %19 = icmp eq i32 %18, 1
  br i1 %19, label %if_t3, label %if_n3
if_t3:
  %20 = load i32, i32* %var_3, align 4
  %21 = load i32, i32* %var_5, align 4
  %22 = mul i32 %21, 2
  store i32 %22, i32* %var_3, align 4
  br label %if_n3
if_n3:
  br label %if_n2
if_n2:
  br label %if_n1
if_n1:
  br label %w_c0
w_n0:
  %23 = load i32, i32* %var_3, align 4
  ret i32 %23
}

define i32 @main() {
entry:
  %var_6 = alloca i32, align 4
  %0 = load i32, i32* %var_6, align 4
  store i32 2, i32* %var_6, align 4
  %1 = load i32, i32* %var_6, align 4
  %2 = load i32, i32* %var_6, align 4
  %3 = load i32, i32* %var_6, align 4
  %4 = call i32 @deepWhileBr(i32 %2, i32 %3)
  store i32 %4, i32* %var_6, align 4
  %5 = load i32, i32* %var_6, align 4
  call void @putint(i32 %5)
  ret i32 0
}

declare void @putint(i32)

