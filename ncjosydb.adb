-- Ada package for mathematical operations
package Math_Operations is
   -- Function to add two numbers
   function Add(A, B : in Float) return Float;
   
   -- Function to subtract two numbers
   function Subtract(A, B : in Float) return Float;
   
   -- Function to multiply two numbers
   function Multiply(A, B : in Float) return Float;
   
   -- Function to divide two numbers
   function Divide(A, B : in Float) return Float;
   
   -- Function to calculate power
   function Power(Base, Exponent : in Float) return Float;
   
   -- Function to calculate square root
   function Square_Root(Value : in Float) return Float;
   
   -- Function to find maximum of two numbers
   function Max(A, B : in Float) return Float;
   
   -- Function to find minimum of two numbers
   function Min(A, B : in Float) return Float;
end Math_Operations;

-- Package body
package body Math_Operations is
   function Add(A, B : in Float) return Float is
   begin
      return A + B;
   end Add;
   
   function Subtract(A, B : in Float) return Float is
   begin
      return A - B;
   end Subtract;
   
   function Multiply(A, B : in Float) return Float is
   begin
      return A * B;
   end Multiply;
   
   function Divide(A, B : in Float) return Float is
   begin
      if B = 0.0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;
   
   function Power(Base, Exponent : in Float) return Float is
   begin
      return Base ** Exponent;
   end Power;
   
   function Square_Root(Value : in Float) return Float is
   begin
      if Value < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      end if;
      return Value ** 0.5;
   end Square_Root;
   
   function Max(A, B : in Float) return Float is
   begin
      if A > B then
         return A;
      else
         return B;
      end if;
   end Max;
   
   function Min(A, B : in Float) return Float is
   begin
      if A < B then
         return A;
      else
         return B;
      end if;
   end Min;
end Math_Operations;

-- Main procedure to demonstrate the package
with Math_Operations; use Math_Operations;
with Text_IO; use Text_IO;
with Ada.Text_IO.Float_IO;
procedure Main is
   Result : Float;
   package Float_IO renames Ada.Text_IO.Float_IO;
begin
   Result := Add(5.0, 3.0);
   Put("5 + 3 = ");
   Float_IO.Put(Item => Result, Fore => 1, Aft => 2, Exp => 0);
   New_Line;
   
   Result := Subtract(5.0, 3.0);
   Put("5 - 3 = ");
   Float_IO.Put(Item => Result, Fore => 1, Aft => 2, Exp => 0);
   New_Line;
   
   Result := Multiply(5.0, 3.0);
   Put("5 * 3 = ");
   Float_IO.Put(Item => Result, Fore => 1, Aft => 2, Exp => 0);
   New_Line;
   
   Result := Divide(6.0, 2.0);
   Put("6 / 2 = ");
   Float_IO.Put(Item => Result, Fore => 1, Aft => 2, Exp => 0);
   New_Line;
   
   Result := Power(2.0, 3.0);
   Put("2 ^ 3 = ");
   Float_IO.Put(Item => Result, Fore => 1, Aft => 2, Exp => 0);
   New_Line;
   
   Result := Square_Root(16.0);
   Put("sqrt(16) = ");
   Float_IO.Put(Item => Result, Fore => 1, Aft => 2, Exp => 0);
   New_Line;
   
   Result := Max(5.0, 3.0);
   Put("max(5, 3) = ");
   Float_IO.Put(Item => Result, Fore => 1, Aft => 2, Exp => 0);
   New_Line;
   
   Result := Min(5.0, 3.0);
   Put("min(5, 3) = ");
   Float_IO.Put(Item => Result, Fore => 1, Aft => 2, Exp => 0);
   New_Line;
end Main;