with Gpio_Types;
with Gpio_Control;
with Gpio_Data;

generic
   type Pin is private;

   with package Control is new Gpio_Control (Pin => Pin, others => <>);
   with package Data    is new Gpio_Data    (Pin => Pin, others => <>);

package Gpio_Interface is

   -- subtype Pin_T is Pin;

   procedure Configure
     (P      : Pin;
      Cfg    : Gpio_Types.Gpio_Config;
      Result : out Gpio_Types.Status);

   procedure Set    (P : Pin);
   procedure Clr    (P : Pin);
   procedure Toggle (P : Pin);

   function Read (P : Pin) return Boolean;

end Gpio_Interface;