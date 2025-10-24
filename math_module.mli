(* OCaml模块接口：数学函数 *)
module MathFunctions : sig
  (* 基本算术运算 *)
  val add : float -> float -> float
  val subtract : float -> float -> float
  val multiply : float -> float -> float
  val divide : float -> float -> float

  (* 幂运算 *)
  val power : float -> float -> float
  
  (* 开方运算 *)
  val sqrt : float -> float

  (* 绝对值 *)
  val abs : float -> float

  (* 最大值和最小值 *)
  val max : float -> float -> float
  val min : float -> float -> float

  (* 阶乘 (整数) *)
  val factorial : int -> int

  (* 模运算 *)
  val modulo : float -> float -> float

  (* 三角函数 *)
  val sin : float -> float
  val cos : float -> float
  val tan : float -> float
  val asin : float -> float
  val acos : float -> float
  val atan : float -> float
  val atan2 : float -> float -> float

  (* 对数函数 *)
  val log : float -> float
  val log10 : float -> float
  val exp : float -> float

  (* 常数 *)
  val pi : float
  val e : float
end

(* 为了方便使用，我们可以打开模块或提供别名 *)
include module type of MathFunctions