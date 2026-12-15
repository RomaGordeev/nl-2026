package body Measurements is
   function Classify (Value : Celsius) return Band is
   begin
      if Value in Comfort then
         return Normal;
      elsif Value < Comfort'First then
         return Cold;
      else
         return Hot;
      end if;
   end Classify;

   function To_Fahrenheit (Value : Celsius) return Fahrenheit is
   begin
      -- Transform the units using integer arithmetic.
      return Fahrenheit (Integer (Value) * 9 / 5 + 32);
   end To_Fahrenheit;

   function Label (Value : Band) return String is
   begin
      case Value is
         when Cold   => return "COLD";
         when Normal => return "NORMAL";
         when Hot    => return "HOT";
      end case;
   end Label;
end Measurements;
