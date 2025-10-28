let rec factorial n =\n  if n <= 1 then 1\n  else n * factorial (n - 1)\n\nlet () =\n  Printf.printf "Factorial of 5 is: %d\n" (factorial 5)\n
