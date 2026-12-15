with Ada.Text_IO; use Ada.Text_IO;
with Reports; use Reports;
with Sensors; use Sensors;

procedure Station is
   A : constant Sensor := (Raw => 22);
   B : aliased Calibrated := (Raw => 27, Offset => -2);
   View : constant access constant Sensor'Class := B'Access;

   function Read (S : Sensor'Class) return Integer is
     (Value (S));

   protected Results is
      procedure Add (X : Integer);
      entry Wait (Peak : out Integer);
   private
      Count : Natural := 0;
      Best  : Integer := Integer'First;
   end Results;

   protected body Results is
      procedure Add (X : Integer) is
      begin
         Best := Integer'Max (Best, X);
         Count := Count + 1;
      end Add;

      entry Wait (Peak : out Integer) when Count = 2 is
      begin
         Peak := Best;
      end Wait;
   end Results;

   task type Reader is
      entry Start (S : in Sensor'Class);
   end Reader;

   task body Reader is
      X : Integer;
   begin
      accept Start (S : in Sensor'Class) do
         X := Read (S);
      end Start;
      Results.Add (X);
   end Reader;

   First, Second : Reader;
   Peak : Integer;
begin
   First.Start (A);
   Second.Start (View.all);
   Results.Wait (Peak);

   Put_Line ("A:" & Read (A)'Image);
   Put_Line ("B:" & Read (View.all)'Image);
   Put_Line ("Peak:" & Peak'Image);
   pragma Assert (Peak = Integer'Max (Read (A), Read (B)));

   declare
      Log : Log_File;
   begin
      Save (Log, Peak);
   end;
end Station;
