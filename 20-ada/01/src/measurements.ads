package Measurements is
   type Celsius is range -50 .. 100;
   type Fahrenheit is range -58 .. 212;
   subtype Comfort is Celsius range 18 .. 26;

   type Band is (Cold, Normal, Hot);

   function Classify (Value : Celsius) return Band;
   function To_Fahrenheit (Value : Celsius) return Fahrenheit;
   function Label (Value : Band) return String;
end Measurements;
