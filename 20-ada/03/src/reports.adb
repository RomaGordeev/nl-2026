with Ada.Text_IO; use Ada.Text_IO;

package body Reports is
   procedure Save (Log : in out Log_File; Peak : Integer) is
   begin
      Create (Log.File, Out_File, "peak.txt");
      Put_Line (Log.File, "Peak:" & Peak'Image);
   end Save;

   overriding procedure Finalize (Log : in out Log_File) is
   begin
      if Is_Open (Log.File) then
         Close (Log.File);
      end if;
   end Finalize;
end Reports;
