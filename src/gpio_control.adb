package body Gpio_Control is

   procedure Configure
     (P      : Pin;
      Cfg    : Gpio_Types.Gpio_Config;
      Result : out Gpio_Types.Status) is
   begin
      Driver_Configure (P, Cfg, Result);
   end Configure;

end Gpio_Control;