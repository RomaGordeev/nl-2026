with Ada.Finalization;
with Ada.Text_IO;

package Reports is
   type Log_File is new Ada.Finalization.Limited_Controlled
     with private;
   procedure Save (Log : in out Log_File; Peak : Integer);
private
   type Log_File is new Ada.Finalization.Limited_Controlled
     with record
        File : Ada.Text_IO.File_Type;
     end record;
   overriding procedure Finalize (Log : in out Log_File);
end Reports;
