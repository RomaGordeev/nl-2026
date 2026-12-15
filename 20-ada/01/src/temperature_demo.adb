with Ada.Command_Line;
with Ada.Text_IO;
with Measurements;

procedure Temperature_Demo is
   Reading : Measurements.Celsius;
begin
   if Ada.Command_Line.Argument_Count /= 1 then
      Ada.Text_IO.Put_Line ("Usage: temperature_demo <celsius>");
      Ada.Command_Line.Set_Exit_Status (Ada.Command_Line.Failure);
      return;
   end if;

   begin
      Reading := Measurements.Celsius'Value (Ada.Command_Line.Argument (1));
   exception
      when Constraint_Error =>
         Ada.Text_IO.Put_Line ("Expected an integer in -50 .. 100");
         Ada.Command_Line.Set_Exit_Status (Ada.Command_Line.Failure);
         return;
   end;

   Ada.Text_IO.Put_Line (Measurements.Label (Measurements.Classify (Reading)));
end Temperature_Demo;
