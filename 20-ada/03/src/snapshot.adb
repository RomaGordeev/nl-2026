with Sensors; use Sensors;

procedure Snapshot is
   B : aliased Calibrated := (Raw => 27, Offset => -2);
   View : constant access constant Sensor'Class := B'Access;
   type Link is access Calibrated;
   Copy : constant Link := new Calibrated'(B);
begin
   B.Raw := 30;
   pragma Assert (Value (View.all) = 28);
   pragma Assert (Value (Copy.all) = 25);
end Snapshot;
