package body Math_Pkg is

   function Square (X : in Float) return Float is
   begin
      return X * X;
   end Square;

   function Sqrt (X : in Float) return Float is
      Result : Float := X;
      Tmp    : Float;
   begin
      if X <= 0.0 then
         return 0.0;
      end if;
      
      -- Newton's method for finding square root
      loop
         Tmp := Result;
         Result := 0.5 * (Result + X / Result);
         exit when abs (Result - Tmp) < 0.000001;
      end loop;
      
      return Result;
   end Sqrt;

   function Power (Base : in Float; Exponent : in Integer) return Float is
      Result : Float := 1.0;
      Abs_Exp : Integer := Exponent;
   begin
      if Exponent = 0 then
         return 1.0;
      end if;
      
      if Exponent < 0 then
         Abs_Exp := -Exponent;
         return 1.0 / Power(Base, Abs_Exp);
      end if;
      
      for I in 1 .. Abs_Exp loop
         Result := Result * Base;
      end loop;
      
      return Result;
   end Power;

   function Max (X, Y : in Float) return Float is
   begin
      if X > Y then
         return X;
      else
         return Y;
      end if;
   end Max;

   function Min (X, Y : in Float) return Float is
   begin
      if X < Y then
         return X;
      else
         return Y;
      end if;
   end Min;

   function Abs_Val (X : in Float) return Float is
   begin
      if X < 0.0 then
         return -X;
      else
         return X;
      end if;
   end Abs_Val;

   function Factorial (N : in Natural) return Natural is
      Result : Natural := 1;
   begin
      for I in 2 .. N loop
         Result := Result * I;
      end loop;
      return Result;
   end Factorial;

end Math_Pkg;