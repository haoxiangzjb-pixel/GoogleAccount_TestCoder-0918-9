-- Пример пакета на языке Ada с математическими операциями
-- Файл: math_pkg_AcAycz.adb

with Ada.Text_IO; use Ada.Text_IO;

procedure math_pkg_AcAycz is

   -- Объявление функций
   function Add(A, B : Integer) return Integer;
   function Subtract(A, B : Integer) return Integer;
   function Multiply(A, B : Integer) return Integer;
   function Divide(A, B : Integer) return Float;

   -- Реализация функций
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
         Put_Line("Ошибка: деление на ноль!");
         return 0.0;
      end if;
      return Float(A) / Float(B);
   end Divide;

begin
   -- Пример использования
   Put_Line("Примеры математических операций:");
   Put_Line("2 + 3 = " & Integer'Image(Add(2, 3)));
   Put_Line("5 - 2 = " & Integer'Image(Subtract(5, 2)));
   Put_Line("4 * 6 = " & Integer'Image(Multiply(4, 6)));
   Put_Line("8 / 2 = " & Float'Image(Divide(8, 2)));
   Put_Line("7 / 3 = " & Float'Image(Divide(7, 3)));
end math_pkg_AcAycz;