-- Ada package for mathematical operations
-- File: vefluboo.adb

with Ada.Text_IO; use Ada.Text_IO;

package body Math_Operations is

   function Add(A, B : Integer) return Integer is
   begin
      return A + B;
   end Add;

   function Subtract(A, B : Integer) return Integer is
   begin
      return A - B;
   end Subtract;

   function Multiply(A, B : Integer) return Integer is
   begin
      return A * B;
   end Multiply;

   function Divide(A, B : Integer) return Integer is
   begin
      if B = 0 then
         Put_Line("Error: Division by zero!");
         return 0;
      end if;
      return A / B;
   end Divide;

   function Power(Base : Integer; Exponent : Natural) return Integer is
      Result : Integer := 1;
      Temp   : Integer := Base;
      Exp    : Natural := Exponent;
   begin
      while Exp > 0 loop
         if Exp mod 2 = 1 then
            Result := Result * Temp;
         end if;
         Temp := Temp * Temp;
         Exp := Exp / 2;
      end loop;
      return Result;
   end Power;

   function Factorial(N : Natural) return Natural is
      Result : Natural := 1;
   begin
      for I in 1..N loop
         Result := Result * I;
      end loop;
      return Result;
   end Factorial;

end Math_Operations;