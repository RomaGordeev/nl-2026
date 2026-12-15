generic
   type Item is private;
   with function Matches (X : Item) return Boolean;
package Counters is
   type Counter is private;
   procedure Add (C : in out Counter; X : Item);
   function Total (C : Counter) return Natural;
private
   type Counter is record
      N : Natural := 0;
   end record;
end Counters;
