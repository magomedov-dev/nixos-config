# Fish как системный интерактивный шелл.
#
# Почему programs.fish.enable обязателен, когда fish уже назначен
# логин-шеллом пользователя (hosts/lucienne/default.nix →
# users.users.magomedov.shell): без этого модуля NixOS не создаёт
# /etc/fish/config.fish, а именно он загружает окружение NixOS
# (system.build.setEnvironment — PATH с /run/current-system/sw/bin и т.д.).
# «Голый» fish стартует с PATH как у обычного Linux (/bin, /usr/bin),
# которых в NixOS не существует — системные команды просто не находятся.
#
# Модуль также: добавляет fish в systemPackages и /etc/shells, генерирует
# completions из man-страниц установленных пакетов, подключает
# vendor-директории (vendor_conf.d / vendor_completions.d /
# vendor_functions.d) и пробрасывает environment.shellAliases в fish.
#
# Пользовательская настройка fish (приветствие, тема, алиасы, функции) —
# в modules/home/shell/fish.nix (home-manager).
{ ... }:

{
  programs.fish.enable = true;
}
