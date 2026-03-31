with Gpio_Types;

generic

   type Pin is private;

   with procedure Driver_Configure
     (P      : Pin;
      Cfg    : Gpio_Types.Gpio_Config;
      Result : out Gpio_Types.Status);

package Gpio_Control is

   procedure Configure
     (P      : Pin;
      Cfg    : Gpio_Types.Gpio_Config;
      Result : out Gpio_Types.Status);

end Gpio_Control;