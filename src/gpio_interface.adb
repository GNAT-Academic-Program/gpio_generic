package body Gpio_Interface is

   ----------------
   -- Control API --
   ----------------

   procedure Configure
     (P      : Pin;
      Cfg    : Gpio_Types.Gpio_Config;
      Result : out Gpio_Types.Status) is
   begin
      Control.Configure (P, Cfg, Result);
   end Configure;

   ----------------
   -- Data Plane --
   ----------------

   procedure Set (P : Pin) is
   begin
      Data.Set (P);
   end Set;

   procedure Clr (P : Pin) is
   begin
      Data.Clr (P);
   end Clr;

   procedure Toggle (P : Pin) is
   begin
      Data.Toggle (P);
   end Toggle;

   function Read (P : Pin) return Boolean is
   begin
      return Data.Read (P);
   end Read;

end Gpio_Interface;