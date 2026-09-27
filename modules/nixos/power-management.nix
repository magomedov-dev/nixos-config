# Управление питанием.
#
# power-profiles-daemon — стандартный для GNOME способ переключения
# профилей (экономия / баланс / производительность) прямо из «Параметров».
# TLP принудительно выключен (mkForce — против mkDefault где-либо ещё):
# он конфликтует с power-profiles-daemon, два демона не должны бороться
# за одни и те же узлы sysfs.
{ lib, ... }:

{
  powerManagement.enable = true;

  services.power-profiles-daemon.enable = true;

  services.tlp.enable = lib.mkForce false;
}
