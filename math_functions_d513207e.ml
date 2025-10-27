(* OCaml模块：封装常用数学函数 *)
module MathFunctions = struct
  (* 计算平方 *)
  let square x = x *. x

  (* 计算立方 *)
  let cube x = x *. x *. x

  (* 计算绝对值 *)
  let abs x = if x >= 0.0 then x else ~-.x

  (* 计算两数的最大值 *)
  let max x y = if x >= y then x else y

  (* 计算两数的最小值 *)
  let min x y = if x <= y then x else y

  (* 计算幂次方 *)
  let power base exp = base ** exp

  (* 计算平方根 *)
  let sqrt x = sqrt x

  (* 计算阶乘 *)
  let factorial n =
    let rec aux acc i =
      if i <= 1 then acc
      else aux (acc * i) (i - 1)
    in
    aux 1 n

  (* 计算圆的面积 *)
  let circle_area radius = 3.141592653589793238 *. (radius *. radius)

  (* 计算圆的周长 *)
  let circle_circumference radius = 2.0 *. 3.141592653589793238 *. radius

  (* 判断是否为质数 *)
  let is_prime n =
    if n <= 1 then false
    else if n = 2 then true
    else if n mod 2 = 0 then false
    else
      let rec check_divisor i =
        if i * i > n then true
        else if n mod i = 0 then false
        else check_divisor (i + 2)
      in
      check_divisor 3

  (* 计算斐波那契数列的第n项 *)
  let fibonacci n =
    let rec aux a b i =
      if i = 0 then a
      else aux b (a + b) (i - 1)
    in
    aux 0 1 n
end

(* 使用示例 *)
let () =
  print_endline "数学函数模块测试：";
  Printf.printf "2的平方: %f\n" (MathFunctions.square 2.0);
  Printf.printf "3的立方: %f\n" (MathFunctions.cube 3.0);
  Printf.printf "绝对值(-5): %f\n" (MathFunctions.abs (-5.0));
  Printf.printf "最大值(3, 7): %f\n" (MathFunctions.max 3.0 7.0);
  Printf.printf "2的3次方: %f\n" (MathFunctions.power 2.0 3.0);
  Printf.printf "16的平方根: %f\n" (MathFunctions.sqrt 16.0);
  Printf.printf "5的阶乘: %d\n" (MathFunctions.factorial 5);
  Printf.printf "半径为3的圆面积: %f\n" (MathFunctions.circle_area 3.0);
  Printf.printf "半径为3的圆周长: %f\n" (MathFunctions.circle_circumference 3.0);
  Printf.printf "17是否为质数: %b\n" (MathFunctions.is_prime 17);
  Printf.printf "第10个斐波那契数: %d\n" (MathFunctions.fibonacci 10)