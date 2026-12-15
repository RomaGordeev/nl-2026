with Ada.Text_IO;
with Measurements;

procedure Features_Demo is
   use Measurements;

   type Sample is record
      Id    : Positive;
      Value : Celsius;
   end record;

   type Sample_Array is array (Positive range <>) of Sample;
   Samples : constant Sample_Array :=
     ((Id => 1, Value => 16), (Id => 2, Value => 22), (Id => 3, Value => 30));

   Room        : constant Celsius := 22;
   Room_F      : constant Fahrenheit := To_Fahrenheit (Room);
   Processed   : Natural := 0;
   Comfortable : Natural := 0;
   Result      : Band;

   subtype Small_Natural is Natural range 0 .. 10;

   function Factorial (N : Small_Natural) return Natural is
   begin
      if N <= 1 then
         return 1;
      end if;
      return N * Factorial (N - 1);
   end Factorial;

   procedure Log (Value : in Celsius;
                  Total : in out Natural;
                  Result : out Band) is
   begin
      Total := Total + 1;
      Result := Classify (Value);
   end Log;

   procedure Count_Comfortable (Value : Celsius) is
   begin
      if Value in Comfort then
         Comfortable := Comfortable + 1;
      end if;
   end Count_Comfortable;
begin
   pragma Assert (Integer (Room_F) = 71);

   for Item of Samples loop
      Log (Item.Value, Processed, Result);
      Count_Comfortable (Item.Value);
      Ada.Text_IO.Put_Line
        ("Reading" & Positive'Image (Item.Id) & ": " & Label (Result));
   end loop;
   pragma Assert (Processed = Samples'Length);

   declare
      N : constant Small_Natural := 4;
   begin
      Ada.Text_IO.Put_Line ("Factorial:" & Natural'Image (Factorial (N)));
   end;

   Ada.Text_IO.Put_Line ("Comfortable:" & Natural'Image (Comfortable));
end Features_Demo;
