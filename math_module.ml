(* OCaml模块：封装数学函数 *)
module MathFunctions = struct
  (* 基本算术运算 *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then 
      failwith "Division by zero"
    else 
      x /. y

  (* 幂运算 *)
  let power base exponent = base ** exponent
  
  (* 开方运算 *)
  let sqrt x = 
    if x < 0.0 then 
      failwith "Square root of negative number"
    else 
      Stdlib.sqrt x

  (* 绝对值 *)
  let abs x = if x >= 0.0 then x else -. x

  (* 最大值和最小值 *)
  let max x y = if x > y then x else y
  let min x y = if x < y then x else y

  (* 阶乘 (整数) *)
  let factorial n =
    if n < 0 then 
      failwith "Factorial of negative number"
    else
      let rec fact acc i = 
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in
      fact 1 n

  (* 模运算 *)
  let modulo x y = 
    if y = 0.0 then 
      failwith "Modulo by zero"
    else 
      x -. (Stdlib.floor (x /. y) *. y)

  (* 三角函数 *)
  let sin x = Stdlib.sin x
  let cos x = Stdlib.cos x
  let tan x = Stdlib.tan x
  let asin x = Stdlib.asin x
  let acos x = Stdlib.acos x
  let atan x = Stdlib.atan x
  let atan2 y x = Stdlib.atan2 y x

  (* 对数函数 *)
  let log x = 
    if x <= 0.0 then 
      failwith "Logarithm of non-positive number"
    else 
      Stdlib.log x
  let log10 x = 
    if x <= 0.0 then 
      failwith "Logarithm of non-positive number"
    else 
      Stdlib.log10 x
  let exp x = Stdlib.exp x

  (* 常数 *)
  let pi = Stdlib.pi
  let e = Stdlib.exp 1.0
end

(* 为了方便使用，我们可以打开模块或提供别名 *)
include MathFunctions