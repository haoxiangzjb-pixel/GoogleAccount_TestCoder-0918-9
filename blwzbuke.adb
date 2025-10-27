-- Ada package for mathematical operations
with Ada.Text_IO; use Ada.Text_IO;

procedure blwzbuke is
   -- Function to add two numbers
   function Add(A, B : Integer) return Integer is
   begin
      return A + B;
   end Add;

   -- Function to subtract two numbers
   function Subtract(A, B : Integer) return Integer is
   begin
      return A - B;
   end Subtract;

   -- Function to multiply two numbers
   function Multiply(A, B : Integer) return Integer is
   begin
      return A * B;
   end Multiply;

   -- Function to divide two numbers
   function Divide(A, B : Integer) return Float is
   begin
      if B = 0 then
         Put_Line("Error: Division by zero!");
         return 0.0;
      end if;
      return Float(A) / Float(B);
   end Divide;

   -- Function to calculate power
   function Power(Base : Integer; Exponent : Natural) return Integer is
      Result : Integer := 1;
   begin
      for I in 1 .. Exponent loop
         Result := Result * Base;
      end loop;
      return Result;
   end Power;

   -- Test the functions
   Num1 : constant Integer := 10;
   Num2 : constant Integer := 5;
   Result : Integer;

begin
   Put_Line("Mathematical Operations Package Test:");
   Put_Line("=====================================");

   Result := Add(Num1, Num2);
   Put("Addition: ");
   Put(Num1'Img);
   Put(" + ");
   Put(Num2'Img);
   Put(" = ");
   Put(Result'Img);
   New_Line;

   Result := Subtract(Num1, Num2);
   Put("Subtraction: ");
   Put(Num1'Img);
   Put(" - ");
   Put(Num2'Img);
   Put(" = ");
   Put(Result'Img);
   New_Line;

   Result := Multiply(Num1, Num2);
   Put("Multiplication: ");
   Put(Num1'Img);
   Put(" * ");
   Put(Num2'Img);
   Put(" = ");
   Put(Result'Img);
   New_Line;

   Put("Division: ");
   Put(Num1'Img);
   Put(" / ");
   Put(Num2'Img);
   Put(" = ");
   Put(Float'Image(Divide(Num1, Num2)));
   New_Line;

   Result := Power(Num1, 2);
   Put("Power: ");
   Put(Num1'Img);
   Put(" ^ 2 = ");
   Put(Result'Img);
   New_Line;

end blwzbuke;