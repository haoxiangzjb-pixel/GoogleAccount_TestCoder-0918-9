package Math_Ops is
   -- Function to add two numbers
   function Add(A, B : Integer) return Integer;
   
   -- Function to subtract two numbers
   function Subtract(A, B : Integer) return Integer;
   
   -- Function to multiply two numbers
   function Multiply(A, B : Integer) return Integer;
   
   -- Function to divide two numbers (with division by zero check)
   function Divide(A, B : Integer) return Float;
   
   -- Function to calculate power of a number
   function Power(Base : Integer; Exponent : Natural) return Integer;
   
   -- Function to calculate the square root of a number
   function Square_Root(Value : Float) return Float;
   
   -- Function to find the absolute value
   function Absolute_Value(Value : Integer) return Integer;

end Math_Ops;