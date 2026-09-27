# Базовые CLI-утилиты: поиск, мониторинг, работа с данными.
#
# Это «джентльменский набор» для терминала, доступный всегда — в отличие от
# dev-tools.nix (языковые тулчейны) и media-tools.nix (обработка медиа).
# Современные замены классики: ripgrep/fd вместо grep/find, btop/duf вместо
# top/df. less — пейджер по умолчанию для git/_man_ (важно: он тут не
# случайно, без него git log/diff в пайпе fall back на «сырой» вывод).
#
# rebuild-switch — локальный пакет из pkgs/rebuild-switch (попадает сюда
# через localPackages overlay из flake.nix): команда `rebuild` делает
# nix flake update + nixos-rebuild switch, flake ищет в
# $NIX_CONFIG_DIR или $XDG_PROJECTS_DIR/nixos-config.
{ pkgs, ... }:

{
  home.packages = with pkgs; [
    ripgrep # rg: быстрый grep, ищет по умолчанию с учётом .gitignore
    fd # современный find, уважает .gitignore
    jq # JSON-процессор (пайпы curl | jq)
    yq # jq-синтаксис для YAML/TOML/XML
    duf # df с красивым выводом по дискам
    htop # классический монитор процессов
    btop # продвинутый монитор: CPU/RAM/сеть/диски в одном UI
    less # пейджер для git/man/ps
    lm_sensors # sensors: температуры CPU (использует и vitals в GNOME)
    curl
    wget

    rebuild-switch # локальный `rebuild` (см. pkgs/rebuild-switch)
  ];
}
