with Ada.Containers.Vectors;
with Ada.Containers.Ordered_Sets;
with Ada.Containers.Ordered_Maps;
with Ada.Text_IO; use Ada.Text_IO;
with Ada.Command_Line;
with Counters;

procedure Journal is
   type Celsius is range -50 .. 100;
   subtype Comfort is Celsius range 18 .. 26;

   function Is_Comfortable (X : Celsius) return Boolean
     is (X in Comfort);

   package Comfy is new Counters
     (Item => Celsius, Matches => Is_Comfortable);
   Hits : Comfy.Counter;

   package Samples is new Ada.Containers.Vectors
     (Index_Type => Positive, Element_Type => Celsius);
   Buffer, Values : Samples.Vector;

   package Degrees is new Ada.Containers.Ordered_Sets
     (Element_Type => Celsius);
   Unique : Degrees.Set;

   package Counts is new Ada.Containers.Ordered_Maps
     (Key_Type => Celsius, Element_Type => Natural);
   Freq : Counts.Map;

   Input, Output : File_Type;
   Skipped : Natural := 0;

   procedure Read_One (Line : String) is
      X : Celsius;
   begin
      X := Celsius'Value (Line);
      Buffer.Append (X);
   exception
      when Constraint_Error =>
         Skipped := Skipped + 1;
   end Read_One;

   procedure Increment (X : Celsius) is
   begin
      if Freq.Contains (X) then
         Freq.Replace (X, Freq.Element (X) + 1);
      else
         Freq.Insert (X, 1);
      end if;
   end Increment;

   procedure Report (F : File_Type) is
   begin
      Put_Line (F, "Valid:" & Values.Length'Image);
      Put_Line (F, "Skipped:" & Skipped'Image);
      Put_Line (F, "Distinct:" & Unique.Length'Image);
      Put_Line (F, "Comfortable:" & Comfy.Total (Hits)'Image);
      for X of Unique loop
         Put_Line (F, X'Image & " C:" & Freq.Element (X)'Image);
      end loop;
   end Report;

begin
   Open (Input, In_File, "readings.txt");
   while not End_Of_File (Input) loop
      Read_One (Get_Line (Input));
   end loop;
   Close (Input);

   Samples.Move (Target => Values, Source => Buffer);
   pragma Assert (Buffer.Is_Empty);

   for X of Values loop
      Unique.Include (X);
      Increment (X);
      Comfy.Add (Hits, X);
   end loop;

   Report (Standard_Output);
   Create (Output, Out_File, "report.txt");
   Report (Output);
   Close (Output);
exception
   when Name_Error | Use_Error =>
      Put_Line (Standard_Error, "Cannot open input or output file");
      Ada.Command_Line.Set_Exit_Status (Ada.Command_Line.Failure);
end Journal;
