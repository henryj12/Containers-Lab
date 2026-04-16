
with Ada.Text_IO; use Ada.Text_IO;
with Integer_Containers; use Integer_Containers;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with Ada.Float_Text_IO; use Ada.Float_Text_IO;

procedure Main is
   -- Import Integer_IO package for integer input/output operations
   package IntIO is new Ada.Text_IO.Integer_IO(integer);
   use IntIO;

   -- Variables
   Len : Natural := 5; -- Length of the input line to be read
   Input_Line : String(1 .. 100); -- Buffer to hold the input line
   Last : Natural; -- Variable to hold the last character index
   Command : String(1..2); -- Command string, first two characters of the input
   Input_num : integer; -- Integer value extracted from the input

begin
   -- Main loop to process commands until end of the file is reached
   while not End_Of_File loop

      -- Read a line of input into Input_Line, up to 'Len' characters
      Get_Line(Input_Line, Len);
      declare
         Input : String := Input_Line(1..Len); -- Substring of Input_Line up to 'Len'
      begin
         Put_Line("Processing: " & Input); -- Output the current input being processed

         -- Check if the input line has at least one character
         if Input'Length >= 1 then
            Command := Input_Line(1..2); -- First two characters as the command

            -- If the input length is at least 5, try extracting a 3-digit number
            if Input'Length >= 5 then
               Input_num := Integer'Value(Input_Line(3..5));
            else
               -- Otherwise, try extracting a 2-digit number
               Input_num := Integer'Value(Input_Line(3..4));
            end if;

            -- Process the command based on its value
            if Command = "IR" then
               -- Insert a number at the rear of the list
               InsertRear(Input_num);
            elsif Command = "IL" then
               -- Insert a number at the front of the list
               InsertFront(Input_num);
            elsif Command = "PF" then
               -- Print the list from rear to front
               PrintRL;
            elsif Command = "D " then
               -- Find and delete a node with the specified number
               findAndDelete(Input_num);
            elsif Command = "PL" then
               -- Print the list from front to rear
               PrintLR;
            end if;
         end if;

      end;

   end loop;

end Main;
