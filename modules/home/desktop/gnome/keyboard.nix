# Клавиатура: раскладка us/ru и её переключение (Wayland-сессия GNOME).
#
# Это единственное место, где раскладка реально действует: Wayland читает
# input-sources из dconf, а не из services.xserver.xkb (тот в NixOS-модуле
# locale.nix пишет только /etc/X11/xorg.conf.d/00-keyboard.conf и нужен
# X11-программам, которых без X-сервера нет — блок оставлен как декларация).
#
# Как читать:
#   sources          — список раскладок (первая = основная, us);
#   xkb-options      — аппаратное переключение на уровне XKB
#                      (grp:alt_shift_toggle — Alt+Shift);
#   switch-input-source — переключение на уровне GNOME Shell
#                      (<Alt>Shift_L — «правый» Alt+Shift, как в Windows).
# Два механизма переключения продублированы намеренно: xkb-вариант быстрее,
# но GNOME-вариант показывает индикатор раскладки и работает в оверлеях
# (Обзор, экран блокировки). <Alt>Shift_L vs <Shift>Alt_L — прямое и
# обратное переключение одной и той же комбинацией, как привыкли в Windows.
#
# close = <Super>q — привычное закрытие окна вместо дефолтного <Alt>F4;
# лежит здесь, а не в keybindings.nix, потому что это вм-биндинг того же
# файла org/gnome/desktop/wm/keybindings.
#
# Замечание: mru-sources в dconf (порядок недавних раскладок) GNOME
# переписывает сам, его декларировать не нужно.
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

    # Alt+Tab / переключение окон: в live dconf эти ключи оказались
    # затёрты пустыми массивами (наследие ручных экспериментов до flake),
    # из-за чего Alt+Tab/Super+Tab не переключали окна. Здесь возвращаем
    # дефолты GNOME явно — заодно защищаем их от повторной потери.
    switch-applications = [
      "<Super>Tab"
      "<Alt>Tab"
    ];
    switch-applications-backward = [
      "<Shift><Super>Tab"
      "<Shift><Alt>Tab"
    ];
    switch-windows = [ "<Alt>Escape" ];
    switch-windows-backward = [ "<Shift><Alt>Escape" ];
    switch-group = [
      "<Super>Above_Tab"
      "<Alt>Above_Tab"
    ];
    switch-group-backward = [
      "<Shift><Super>Above_Tab"
      "<Shift><Alt>Above_Tab"
    ];

    # Перемещение окон между рабочими столами (дефолты GNOME).
    move-to-workspace-left = [
      "<Super><Shift>Page_Up"
      "<Super><Shift><Alt>Left"
    ];
    move-to-workspace-right = [
      "<Super><Shift>Page_Down"
      "<Super><Shift><Alt>Right"
    ];
  };
}
