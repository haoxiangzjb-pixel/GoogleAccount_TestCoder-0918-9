with Ada.Text_IO; use Ada.Text_IO;
with Ada.Task_Identification;

procedure Parallel_Tasks is
   task type Printer_Task;
   task body Printer_Task is
      Task_Id : Ada.Task_Identification.Task_Id;
   begin
      Task_Id := Ada.Task_Identification.Current_Task;
      for I in 1..5 loop
         Put_Line("Task " & Ada.Task_Identification.Image(Task_Id) & " printing message " & Integer'Image(I));
         delay 0.1; -- 延迟0.1秒以允许其他任务运行
      end loop;
   end Printer_Task;

   -- 创建多个任务实例
   Task1 : Printer_Task;
   Task2 : Printer_Task;
   Task3 : Printer_Task;
begin
   Put_Line("主程序启动了3个并行任务");
   delay 1.0; -- 等待所有任务完成
   Put_Line("所有任务完成");
end Parallel_Tasks;