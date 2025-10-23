with Ada.Text_IO; use Ada.Text_IO;
with Ada.Task_Identification;

procedure Parallel_Print is
   task type Printer_Task;
   task body Printer_Task is
      Task_Id : Ada.Task_Identification.Task_Id := Ada.Task_Identification.Current_Task;
   begin
      Put_Line("Task " & Ada.Task_Identification.Image(Task_Id) & " is printing a message!");
      delay 0.1; -- 短暂延迟以允许其他任务开始
      Put_Line("Task " & Ada.Task_Identification.Image(Task_Id) & " has finished printing.");
   end Printer_Task;

   -- 创建多个任务实例
   Task1 : Printer_Task;
   Task2 : Printer_Task;
   Task3 : Printer_Task;
begin
   Put_Line("Main program started.");
   delay 0.5; -- 等待所有任务完成
   Put_Line("Main program ending.");
end Parallel_Print;