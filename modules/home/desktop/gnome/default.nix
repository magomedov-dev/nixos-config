# GNOME-модули пользователя (dconf): настройки, обои, раскладка/хоткеи,
# расширения Shell.
{ ... }:

{
  imports = [
    ./extensions
    ./settings.nix
    ./wallpaper.nix
    ./keyboard.nix
    ./keybindings.nix
  ];
}
