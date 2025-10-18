with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Numerics.Discrete_Random;

procedure parallel_messages_3b7717084e348391 is
   package Random_Numbers is new Ada.Numerics.Discrete_Random(Integer);
   use Random_Numbers;

   -- 声明任务类型
   task type Message_Task (ID : Integer);

   -- 任务类型定义
   task body Message_Task is
      Gen : Generator;
      Rand_Delay : Integer;
   begin
      Reset(Gen);
      Rand_Delay := Random(Gen) mod 5 + 1; -- 随机延迟1-5秒
      delay Duration(Rand_Delay);
      Ada.Text_IO.Put_Line("Task " & Integer'Image(ID) & " says: Hello from parallel task!");
   end Message_Task;

   -- 创建任务实例
   Task1 : Message_Task(1);
   Task2 : Message_Task(2);
   Task3 : Message_Task(3);
   Task4 : Message_Task(4);
   Task5 : Message_Task(5);

begin
   Ada.Text_IO.Put_Line("Main program started.");
   delay 7.0; -- 等待所有任务完成
   Ada.Text_IO.Put_Line("All tasks completed.");
end parallel_messages_3b7717084e348391;