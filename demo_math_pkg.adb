-- Demo program to test the Math_Ops package
with Math_Ops; use Math_Ops;
with Text_IO; use Text_IO;

procedure Demo_Math_Pkg is
   Result : Integer;
begin
   Put_Line("Testing Math_Ops package:");
   
   Result := Add(10, 5);
   Put("10 + 5 = ");
   Put(Integer'Image(Result));
   New_Line;
   
   Result := Subtract(10, 5);
   Put("10 - 5 = ");
   Put(Integer'Image(Result));
   New_Line;
   
   Result := Multiply(10, 5);
   Put("10 * 5 = ");
   Put(Integer'Image(Result));
   New_Line;
   
   Result := Divide(10, 5);
   Put("10 / 5 = ");
   Put(Integer'Image(Result));
   New_Line;
   
   Result := Power(2, 3);
   Put("2 ^ 3 = ");
   Put(Integer'Image(Result));
   New_Line;
   
   Result := Modulo(10, 3);
   Put("10 mod 3 = ");
   Put(Integer'Image(Result));
   New_Line;
   
   Put_Line("Demo completed successfully!");
end Demo_Math_Pkg;