# AppIndicator — поддержка трей-иконок (KStatusNotifierItem) в панели.
#
# Нужен для приложений, которые живут в «системном трее»: Telegram, Steam,
# Bitwarden-интеграции и т.п. — без него их иконки просто не появляются
# (GNOME сам по себе трей выпилил).
#
# Значения сверены со схемой расширения (v64); настройка размытия/прозрачности
# иконок под тёмную панель:
#   icon-opacity 240 из 255 — чуть прозрачнее, чтобы иконки не «горели»;
#   icon-size 0 — авто-подгон под высоту панели;
#   tray-pos "right" — индикаторы справа (рядом с vitals).
{ pkgs, ... }:

{
  home.packages = with pkgs.gnomeExtensions; [ appindicator ];

  dconf.settings."org/gnome/shell/extensions/appindicator" = {
    compact-mode-enabled = true; # компактный режим иконок
    icon-brightness = 0.0;
    icon-contrast = 0.0;
    icon-opacity = 240;
    icon-saturation = 0.0; # обесцвечивание выключено — иконки в цвете
    icon-size = 0; # авто
    legacy-tray-enabled = true; # поддержка старых XEmbed-иконок
    tray-pos = "right";
  };
}
