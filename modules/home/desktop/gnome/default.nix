# GNOME desktop settings via Home Manager (dconf).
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
