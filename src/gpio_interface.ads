with Gpio_Types;
with MT;

generic
   type Pin is private;
   with procedure Driver_Configure (P      : Pin;
                                    Cfg    : Gpio_Types.Gpio_Config;
                                    Result : out Gpio_Types.Status);
   with procedure Driver_Set (P : Pin);
   with procedure Driver_Clr (P : Pin);
   with procedure Driver_Toggle (P : Pin);
   with function Driver_Read (P : Pin) return MT.Bit;
package Gpio_Interface is

   procedure Configure
     (P      : Pin;
      Cfg    : Gpio_Types.Gpio_Config;
      Result : out Gpio_Types.Status);

   procedure Set    (P : Pin);
   procedure Clr    (P : Pin);
   procedure Toggle (P : Pin);

   function Read (P : Pin) return MT.Bit;

end Gpio_Interface;