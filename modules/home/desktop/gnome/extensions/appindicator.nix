{ pkgs, ... }:

{
  home.packages = with pkgs.gnomeExtensions; [ appindicator ];

  dconf.settings."org/gnome/shell/extensions/appindicator" = {
    compact-mode-enabled = true;
    icon-brightness = 0.0;
    icon-contrast = 0.0;
    icon-opacity = 240;
    icon-saturation = 0.0;
    icon-size = 0;
    legacy-tray-enabled = true;
    tray-pos = "right";
  };
}
