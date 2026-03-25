package body Gpio_Data is

   ----------------
   -- Data Plane --
   ----------------

   procedure Set (P : Pin) is
   begin
      Driver_Set (P);
   end Set;

   procedure Clr (P : Pin) is
   begin
      Driver_Clr (P);
   end Clr;

   procedure Toggle (P : Pin) is
   begin
      Driver_Toggle (P);
   end Toggle;

   function Read (P : Pin) return Boolean is
   begin
      return Driver_Read (P);
   end Read;

end Gpio_Data;