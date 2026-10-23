# Bluetooth (комбо-чип RTL8822CE в 15s-eq2135ur).
#
# Стек BT + интеграция с GNOME (gnome-bluetooth приходит из core-shell,
# blueman не используется).
#
# Experimental = true включает Battery Provider API: GNOME и UPower
# читают уровень заряда подключённых беспроводных устройств (наушников,
# мышей, клавиатур) и выводят его в системное меню и «Параметры».
{ ... }:

{
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings = {
      General = {
        Experimental = true;
      };
    };
  };
}
