# Регистрация расширений GNOME Shell: пакет + UUID.
#
# Расширение ставится в два движения, и оба обязательны:
#   1. пакет из pkgs.gnomeExtensions.* в home.packages — файлы расширения
#      попадают в профиль пользователя
#      (/etc/profiles/per-user/<user>/share/gnome-shell/extensions/<uuid>/);
#   2. его extensionUuid в enabled-extensions — gnome-shell его запустит.
# Списки ниже связаны вручную: добавляя файл в imports, добавь и UUID сюда
# (и пакет в самом файле расширения). Расширение из enabled-extensions без
# пакета молча не заведётся, пакет без UUID — просто лежит мёртвым грузом.
#
# disable-user-extensions = false: не выключать сторонние расширения целиком
# (это глобальный выключатель, он перекрывает enabled-extensions).
#
# Важно: gnome-shell сканирует расширения только при старте сессии — после
# rebuild-switch нужен перелогин (см. Gotchas в knowledge.md: локальная
# копия в ~/.local/share/... заслоняет nix-овскую).
#
# Порядок в enabled-extensions не важен, но виджеты, рисующиеся в панели
# (vitals, appindicator), учитывают свои tray-pos/position-in-panel.
{ pkgs, ... }:

{
  imports = [
    ./vitals.nix
    ./caffeine.nix
    ./appindicator.nix
    ./blur-my-shell.nix
    ./just-perfection.nix
  ];

  dconf.settings."org/gnome/shell" = {
    disable-user-extensions = false;
    enabled-extensions = with pkgs.gnomeExtensions; [
      vitals.extensionUuid
      caffeine.extensionUuid
      appindicator.extensionUuid
      blur-my-shell.extensionUuid
      just-perfection.extensionUuid
    ];
  };
}
