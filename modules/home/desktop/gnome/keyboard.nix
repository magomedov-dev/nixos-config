# Keyboard layout us/ru toggled with Alt+Shift.
{ lib, ... }:

{
  dconf.settings."org/gnome/desktop/input-sources" = {
    sources = [
      (lib.hm.gvariant.mkTuple [
        "xkb"
        "us"
      ])
      (lib.hm.gvariant.mkTuple [
        "xkb"
        "ru"
      ])
    ];
    xkb-options = [ "grp:alt_shift_toggle" ];
  };

  dconf.settings."org/gnome/desktop/wm/keybindings" = {
    switch-input-source = [ "<Alt>Shift_L" ];
    switch-input-source-backward = [ "<Shift>Alt_L" ];
    close = [ "<Super>q" ];
  };
}
