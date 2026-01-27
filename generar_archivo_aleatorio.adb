with Ada.Text_IO;
with Ada.Float_Text_IO;
with Ada.Numerics.Discrete_Random;

procedure GenerarArchivoAleatorio is

   -- Paquete para generar números aleatorios
   package Random_Names is new Ada.Numerics.Discrete_Random (Positive);
   
   -- Generador de números aleatorios
   Generator : Random_Names.Generator;
   
   -- Función para generar un nombre aleatorio
   function Generate_Random_Name return String is
      Name_Length : constant Positive := 8;
      Result : String(1 .. Name_Length);
   begin
      for I in Result'Range loop
         -- Generar caracteres alfanuméricos aleatorios
         case Random_Names.Random(Generator) mod 3 is
            when 0 => 
               Result(I) := Character'Val(Character'Pos('a') + (Random_Names.Random(Generator) mod 26));
            when 1 =>
               Result(I) := Character'Val(Character'Pos('A') + (Random_Names.Random(Generator) mod 26));
            when others =>
               Result(I) := Character'Val(Character'Pos('0') + (Random_Names.Random(Generator) mod 10));
         end case;
      end loop;
      return Result & ".txt";
   end Generate_Random_Name;

   -- Nombre del archivo y manejo de archivos
   File_Name : String := Generate_Random_Name;
   File : Ada.Text_IO.File_Type;
   
   -- Mensaje a escribir
   Message : constant String := "¡Hola desde Ada! Este archivo fue generado con un nombre aleatorio.";

begin
   -- Inicializar el generador de números aleatorios
   Random_Names.Reset(Generator);
   
   -- Crear y abrir el archivo con nombre aleatorio
   Ada.Text_IO.Create(File, Ada.Text_IO.Out_File, File_Name);
   
   -- Escribir el mensaje en el archivo
   Ada.Text_IO.Put_Line(File, Message);
   
   -- Cerrar el archivo
   Ada.Text_IO.Close(File);
   
   -- Imprimir confirmación
   Ada.Text_IO.Put_Line("Mensaje guardado exitosamente en el archivo: " & File_Name);
   Ada.Text_IO.Put_Line("Contenido: " & Message);

end GenerarArchivoAleatorio;