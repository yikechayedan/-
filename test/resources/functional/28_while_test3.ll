; ModuleID = 'module'
source_filename = "module"

@g = global i32 zeroinitializer, align 4
@h = global i32 zeroinitializer, align 4
@f = global i32 zeroinitializer, align 4
@e = global i32 zeroinitializer, align 4

define i32 @EightWhile() {
entry:
  %var_0 = alloca i32, align 4
  %0 = load i32, i32* %var_0, align 4
  store i32 5, i32* %var_0, align 4
  %var_1 = alloca i32, align 4
  %var_2 = alloca i32, align 4
  %1 = load i32, i32* %var_1, align 4
  store i32 6, i32* %var_1, align 4
  %2 = load i32, i32* %var_2, align 4
  store i32 7, i32* %var_2, align 4
  %var_3 = alloca i32, align 4
  %3 = load i32, i32* %var_3, align 4
  store i32 10, i32* %var_3, align 4
  br label %w_c0
w_c0:
  %4 = load i32, i32* %var_0, align 4
  %5 = icmp slt i32 %4, 20
  br i1 %5, label %w_b0, label %w_n0
w_b0:
  %6 = load i32, i32* %var_0, align 4
  %7 = load i32, i32* %var_0, align 4
  %8 = add i32 %7, 3
  store i32 %8, i32* %var_0, align 4
  br label %w_c1
w_c1:
  %9 = load i32, i32* %var_1, align 4
  %10 = icmp slt i32 %9, 10
  br i1 %10, label %w_b1, label %w_n1
w_b1:
  %11 = load i32, i32* %var_1, align 4
  %12 = load i32, i32* %var_1, align 4
  %13 = add i32 %12, 1
  store i32 %13, i32* %var_1, align 4
  br label %w_c2
w_c2:
  %14 = load i32, i32* %var_2, align 4
  %15 = icmp eq i32 %14, 7
  br i1 %15, label %w_b2, label %w_n2
w_b2:
  %16 = load i32, i32* %var_2, align 4
  %17 = load i32, i32* %var_2, align 4
  %18 = sub i32 %17, 1
  store i32 %18, i32* %var_2, align 4
  br label %w_c3
w_c3:
  %19 = load i32, i32* %var_3, align 4
  %20 = icmp slt i32 %19, 20
  br i1 %20, label %w_b3, label %w_n3
w_b3:
  %21 = load i32, i32* %var_3, align 4
  %22 = load i32, i32* %var_3, align 4
  %23 = add i32 %22, 3
  store i32 %23, i32* %var_3, align 4
  br label %w_c4
w_c4:
  %24 = load i32, i32* @e, align 4
  %25 = icmp sgt i32 %24, 1
  br i1 %25, label %w_b4, label %w_n4
w_b4:
  %26 = load i32, i32* @e, align 4
  %27 = load i32, i32* @e, align 4
  %28 = sub i32 %27, 1
  store i32 %28, i32* @e, align 4
  br label %w_c5
w_c5:
  %29 = load i32, i32* @f, align 4
  %30 = icmp sgt i32 %29, 2
  br i1 %30, label %w_b5, label %w_n5
w_b5:
  %31 = load i32, i32* @f, align 4
  %32 = load i32, i32* @f, align 4
  %33 = sub i32 %32, 2
  store i32 %33, i32* @f, align 4
  br label %w_c6
w_c6:
  %34 = load i32, i32* @g, align 4
  %35 = icmp slt i32 %34, 3
  br i1 %35, label %w_b6, label %w_n6
w_b6:
  %36 = load i32, i32* @g, align 4
  %37 = load i32, i32* @g, align 4
  %38 = add i32 %37, 10
  store i32 %38, i32* @g, align 4
  br label %w_c7
w_c7:
  %39 = load i32, i32* @h, align 4
  %40 = icmp slt i32 %39, 10
  br i1 %40, label %w_b7, label %w_n7
w_b7:
  %41 = load i32, i32* @h, align 4
  %42 = load i32, i32* @h, align 4
  %43 = add i32 %42, 8
  store i32 %43, i32* @h, align 4
  br label %w_c7
w_n7:
  %44 = load i32, i32* @h, align 4
  %45 = load i32, i32* @h, align 4
  %46 = sub i32 %45, 1
  store i32 %46, i32* @h, align 4
  br label %w_c6
w_n6:
  %47 = load i32, i32* @g, align 4
  %48 = load i32, i32* @g, align 4
  %49 = sub i32 %48, 8
  store i32 %49, i32* @g, align 4
  br label %w_c5
w_n5:
  %50 = load i32, i32* @f, align 4
  %51 = load i32, i32* @f, align 4
  %52 = add i32 %51, 1
  store i32 %52, i32* @f, align 4
  br label %w_c4
w_n4:
  %53 = load i32, i32* @e, align 4
  %54 = load i32, i32* @e, align 4
  %55 = add i32 %54, 1
  store i32 %55, i32* @e, align 4
  br label %w_c3
w_n3:
  %56 = load i32, i32* %var_3, align 4
  %57 = load i32, i32* %var_3, align 4
  %58 = sub i32 %57, 1
  store i32 %58, i32* %var_3, align 4
  br label %w_c2
w_n2:
  %59 = load i32, i32* %var_2, align 4
  %60 = load i32, i32* %var_2, align 4
  %61 = add i32 %60, 1
  store i32 %61, i32* %var_2, align 4
  br label %w_c1
w_n1:
  %62 = load i32, i32* %var_1, align 4
  %63 = load i32, i32* %var_1, align 4
  %64 = sub i32 %63, 2
  store i32 %64, i32* %var_1, align 4
  br label %w_c0
w_n0:
  %65 = load i32, i32* %var_0, align 4
  %66 = load i32, i32* %var_1, align 4
  %67 = load i32, i32* %var_3, align 4
  %68 = add i32 %66, %67
  %69 = add i32 %65, %68
  %70 = load i32, i32* %var_2, align 4
  %71 = add i32 %69, %70
  %72 = load i32, i32* @e, align 4
  %73 = load i32, i32* %var_3, align 4
  %74 = add i32 %72, %73
  %75 = load i32, i32* @g, align 4
  %76 = sub i32 %74, %75
  %77 = load i32, i32* @h, align 4
  %78 = add i32 %76, %77
  %79 = sub i32 %71, %78
  ret i32 %79
}

define i32 @main() {
entry:
  %0 = load i32, i32* @g, align 4
  store i32 1, i32* @g, align 4
  %1 = load i32, i32* @h, align 4
  store i32 2, i32* @h, align 4
  %2 = load i32, i32* @e, align 4
  store i32 4, i32* @e, align 4
  %3 = load i32, i32* @f, align 4
  store i32 6, i32* @f, align 4
  %4 = call i32 @EightWhile()
  ret i32 %4
}

