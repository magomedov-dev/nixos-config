# Caffeine — ручное подавление suspend/блокировки (значок «чашка» в панели).
#
# Полезно при просмотре видео, презентации, долгих сборках: клик по значку —
# и машина не уснёт, несмотря на sleep-inactive-* из settings.nix.
#
# Поведение расширения (схема v60) тут не кастомизируется — работают дефолты:
#   enable-fullscreen = true (по умолчанию) — автоматически держать систему
#   «в тонусе», когда приложение развёрнуто на весь экран;
#   show-indicator = "only-active" — значок виден, пока подавление активно.
# Если понадобится конфигурация — ключи: show-indicator, enable-fullscreen,
# screen-blank, restore-state, toggle-shortcut, duration-timer-list.
{ pkgs, ... }:

{
  home.packages = with pkgs.gnomeExtensions; [ caffeine ];
}
