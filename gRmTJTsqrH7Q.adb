package body gRmTJTsqrH7Q is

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
   
   function Divide(A, B : Integer) return Float is
   begin
      if B = 0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return Float(A) / Float(B);
   end Divide;
   
   function Power(Base : Integer; Exponent : Natural) return Integer is
      Result : Integer := 1;
      Abs_Base : Integer := Base;
   begin
      if Exponent = 0 then
         return 1;
      end if;
      
      for I in 1 .. Exponent loop
         Result := Result * Abs_Base;
      end loop;
      
      return Result;
   end Power;
   
   function Absolute_Value(A : Integer) return Natural is
   begin
      if A >= 0 then
         return Natural(A);
      else
         return Natural(-A);
      end if;
   end Absolute_Value;
   
   function Factorial(N : Natural) return Natural is
      Result : Natural := 1;
   begin
      for I in 1 .. N loop
         Result := Result * I;
      end loop;
      return Result;
   end Factorial;

end gRmTJTsqrH7Q;