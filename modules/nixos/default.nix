# Общие NixOS-модули, применяемые на всех хостах.
#
# Один модуль отвечает за одну вещь (boot, питание, аудио, ...).
# Новый файл кладём рядом и регистрируем в imports ниже — порядок не важен,
# важна только сама регистрация.
{ ... }:

{
  imports = [
    ./allow-unfree.nix
    ./audio.nix
    ./bluetooth.nix
    ./boot.nix
    ./desktop/gnome.nix
    ./fonts.nix
    ./hardware.nix
    ./locale.nix
    ./networking.nix
    ./nix-ld.nix
    ./nix-settings.nix
    ./packages.nix
    ./power-management.nix
    ./programs/fish.nix
    ./programs/vpn.nix
    ./security.nix
    ./virtualisation/docker.nix
  ];
}
