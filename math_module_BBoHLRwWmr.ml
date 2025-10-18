(* OCaml module for mathematical functions *)
module Math = struct
  (* Basic arithmetic operations *)
  let add x y = x + y
  let subtract x y = x - y
  let multiply x y = x * y
  let divide x y = 
    if y = 0 then failwith "Division by zero"
    else x / y

  (* Power function *)
  let power base exp =
    let rec aux acc n =
      if n <= 0 then acc
      else aux (acc * base) (n - 1)
    in
    aux 1 exp

  (* Square root using Newton's method *)
  let sqrt x =
    if x < 0 then failwith "Square root of negative number"
    else if x = 0 then 0.0
    else
      let rec loop guess =
        let new_guess = (guess +. x /. guess) /. 2.0 in
        if abs_float (new_guess -. guess) < 1e-9 then new_guess
        else loop new_guess
      in
      loop (float_of_int x)

  (* Factorial *)
  let factorial n =
    let rec aux acc i =
      if i <= 1 then acc
      else aux (acc * i) (i - 1)
    in
    if n < 0 then failwith "Factorial of negative number"
    else aux 1 n

  (* Greatest Common Divisor *)
  let gcd a b =
    let rec aux a b =
      if b = 0 then abs a
      else aux b (a mod b)
    in
    aux a b

  (* Least Common Multiple *)
  let lcm a b =
    if a = 0 || b = 0 then 0
    else abs (a * b) / (gcd a b)

  (* Absolute value *)
  let abs_value x = if x < 0 then -x else x

  (* Maximum of two values *)
  let max x y = if x > y then x else y

  (* Minimum of two values *)
  let min x y = if x < y then x else y

  (* Check if a number is prime *)
  let is_prime n =
    let rec aux i =
      if i * i > n then true
      else if n mod i = 0 then false
      else aux (i + 1)
    in
    if n <= 1 then false
    else if n = 2 then true
    else if n mod 2 = 0 then false
    else aux 3

  (* Fibonacci sequence *)
  let fibonacci n =
    let rec aux a b i =
      if i = 0 then a
      else aux b (a + b) (i - 1)
    in
    if n < 0 then failwith "Fibonacci of negative number"
    else aux 0 1 n
end