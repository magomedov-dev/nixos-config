# Bluetooth (комбо-чип RTL8822CE в 15s-eq2135ur).
#
# Стек BT + интеграция с GNOME (gnome-bluetooth приходит из core-shell,
# blueman не используется).
{ ... }:

{
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };
}
