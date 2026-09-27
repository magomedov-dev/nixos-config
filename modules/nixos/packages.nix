# Базовые системные утилиты, доступные всем пользователям.
#
# Минимум для диагностики железа и работы в recovery-ситуациях:
# редактор, VCS, сеть, монитор процессов, информация о шинах/железе.
# Пользовательские CLI-инструменты — в modules/home/cli/ (home-manager).
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    vim
    git
    curl
    wget
    htop
    pciutils # lspci
    usbutils # lsusb
    inxi # сводка по железу
  ];
}
