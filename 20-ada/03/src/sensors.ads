package Sensors is
   subtype Celsius is Integer range -50 .. 100;

   type Sensor is tagged record
      Raw : Celsius;
   end record;
   function Value (S : Sensor) return Integer is (S.Raw);

   type Calibrated is new Sensor with record
      Offset : Integer range -5 .. 5;
   end record;
   overriding function Value (S : Calibrated)
     return Integer is (S.Raw + S.Offset);
end Sensors;
