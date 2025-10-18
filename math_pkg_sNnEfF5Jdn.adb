package body Math_Pkg_sNnEfF5Jdn is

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
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;
   
   function Power(Base, Exponent : Integer) return Integer is
      Result : Integer := 1;
      Abs_Exponent : Natural := abs Exponent;
   begin
      for I in 1 .. Abs_Exponent loop
         Result := Result * Base;
      end loop;
      
      if Exponent < 0 then
         if Base = 0 then
            raise Constraint_Error with "Division by zero in negative power";
         end if;
         Result := 1 / Result;
      end if;
      
      return Result;
   end Power;
   
   function Absolute_Value(Value : Integer) return Integer is
   begin
      if Value < 0 then
         return -Value;
      else
         return Value;
      end if;
   end Absolute_Value;
   
   function Factorial(N : Integer) return Integer is
      Result : Integer := 1;
   begin
      if N < 0 then
         raise Constraint_Error with "Factorial of negative number is undefined";
      end if;
      
      for I in 1 .. N loop
         Result := Result * I;
      end loop;
      
      return Result;
   end Factorial;
   
   function Is_Prime(N : Integer) return Boolean is
   begin
      if N <= 1 then
         return False;
      end if;
      
      if N = 2 then
         return True;
      end if;
      
      if N mod 2 = 0 then
         return False;
      end if;
      
      for I in 3 .. N - 1 loop
         if I * I > N then
            exit;
         end if;
         
         if N mod I = 0 then
            return False;
         end if;
      end loop;
      
      return True;
   end Is_Prime;

end Math_Pkg_sNnEfF5Jdn;