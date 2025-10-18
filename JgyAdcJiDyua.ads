package Math_Pkg is
   -- Function to calculate the square of a number
   function Square (X : in Float) return Float;
   
   -- Function to calculate the square root of a number
   function Sqrt (X : in Float) return Float;
   
   -- Function to calculate the power of a number (base^exponent)
   function Power (Base : in Float; Exponent : in Integer) return Float;
   
   -- Function to find the maximum of two numbers
   function Max (X, Y : in Float) return Float;
   
   -- Function to find the minimum of two numbers
   function Min (X, Y : in Float) return Float;
   
   -- Function to calculate the absolute value
   function Abs_Val (X : in Float) return Float;
   
   -- Constant for Pi
   Pi : constant Float := 3.14159265358979323846;
   
   -- Function to calculate the factorial of a number
   function Factorial (N : in Natural) return Natural;
   
end Math_Pkg;