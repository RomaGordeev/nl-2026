package body Counters is
   procedure Add (C : in out Counter; X : Item) is
   begin
      if Matches (X) then
         C.N := C.N + 1;
      end if;
   end Add;

   function Total (C : Counter) return Natural is (C.N);
end Counters;
