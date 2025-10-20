with Ada.Text_IO; use Ada.Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Task_Parallel_ABC123 is
   package Random_Int is new Ada.Numerics.Discrete_Random(Integer);
   Gen : Random_Int.Generator;

   task type Printer_Task(Id : Integer);
   task body Printer_Task is
   begin
      for I in 1..5 loop
         delay Duration(Random_Int.Random(Gen) * 0.1); -- Random delay
         Put_Line("Task " & Integer'Image(Id) & " - Message" & Integer'Image(I));
      end loop;
   end Printer_Task;

   T1 : Printer_Task(1);
   T2 : Printer_Task(2);
   T3 : Printer_Task(3);
begin
   Random_Int.Reset(Gen);
   delay 2.0; -- Allow tasks to complete
   Put_Line("All tasks completed.");
end Task_Parallel_ABC123;