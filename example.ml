(* 示例程序：演示数学模块的使用 *)

(* 使用我们创建的数学模块 *)
let () =
  Printf.printf "使用数学模块进行计算:\n";
  
  (* 基本算术运算 *)
  let result1 = MathFunctions.add 10.0 5.0 in
  Printf.printf "10 + 5 = %f\n" result1;
  
  let result2 = MathFunctions.multiply 4.0 3.0 in
  Printf.printf "4 * 3 = %f\n" result2;
  
  let result3 = MathFunctions.divide 20.0 4.0 in
  Printf.printf "20 / 4 = %f\n" result3;
  
  (* 幂运算和开方 *)
  let result4 = MathFunctions.power 2.0 8.0 in
  Printf.printf "2 ^ 8 = %f\n" result4;
  
  let result5 = MathFunctions.sqrt 16.0 in
  Printf.printf "sqrt(16) = %f\n" result5;
  
  (* 三角函数 *)
  let result6 = MathFunctions.sin (MathFunctions.pi /. 2.0) in
  Printf.printf "sin(pi/2) = %f\n" result6;
  
  (* 阶乘 *)
  let result7 = MathFunctions.factorial 5 in
  Printf.printf "5! = %d\n" result7;
  
  (* 对数函数 *)
  let result8 = MathFunctions.log (MathFunctions.e) in
  Printf.printf "ln(e) = %f\n" result8;
  
  (* 最大值和最小值 *)
  let result9 = MathFunctions.max 10.0 20.0 in
  Printf.printf "max(10, 20) = %f\n" result9;
  
  let result10 = MathFunctions.min 10.0 20.0 in
  Printf.printf "min(10, 20) = %f\n" result10;
  
  Printf.printf "\n数学模块演示完成！\n"