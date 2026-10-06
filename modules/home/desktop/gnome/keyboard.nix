# Клавиатура: раскладка us/ru и её переключение (Wayland-сессия GNOME).
#
# Это единственное место, где раскладка реально действует: Wayland читает
# input-sources из dconf, а не из services.xserver.xkb (тот в NixOS-модуле
# locale.nix пишет только /etc/X11/xorg.conf.d/00-keyboard.conf и нужен
# X11-программам — блок оставлен как декларация; про Xwayland в GNOME 50
# см. gotcha в knowledge.md).
#
# Как читать:
#   sources             — список раскладок (первая = основная, us);
#   xkb-options         — переключение на уровне XKB; ПОРЯДОК важен
#                           (разбор ниже), поэтому grp:caps_toggle идёт
#                           первым:
#                           grp:caps_toggle      — Caps Lock,
#                           grp:alt_shift_toggle — Alt+Shift;
#   switch-input-source — переключение на уровне GNOME Shell
#                         (<Alt>Shift_L — Alt + левый Shift, как в Windows).
#
# Порядок xkb-options — не косметика: mutter читает этот ключ и берёт
# ТОЛЬКО ПЕРВЫЙ опцион с префиксом «grp:» (mutter, src/core/prefs.c,
# iso_next_group_handler), а по нему решает, с какими модификаторами считать
# нажатие ISO_Next_Group переключением раскладки (src/core/keybindings.c,
# reload_iso_next_group_combos): для alt_shift_toggle ожидается маска Alt
# или Shift, для caps_toggle — маска без модификаторов. При alt_shift_toggle
# первым одиночный Caps игнорировался (маска 0 не подходила), а Alt+Caps
# переключал (маска Alt подходила) — симптом «Caps работает только с Alt».
# С caps_toggle первым Caps работает сам по себе, а Alt+Caps, наоборот,
# переключать перестаёт — это ожидаемо.
#
# Кто что обрабатывает (оба пути заканчиваются в gnome-shell, индикатор
# раскладки обновляется):
#   Caps     — mutter: process_iso_next_group → сигнал
#              modifiers-accelerator-activated → InputSourceManager;
#   Alt+Shift — шорткат switch-input-source: показывает попап-переключатель
#              (в оверлеях падает обратно на мгновенное переключение).
# Оба способа продублированы намеренно: GNOME-вариант работает даже там,
# где XKB не перехватывает события. <Alt>Shift_L и <Shift>Alt_L — прямое и
# обратное переключение одной и той же комбинацией, как привыкли в Windows.
#
# Caps Lock целиком отдан под переключение раскладки (grp:caps_toggle),
# поэтому как «заглавные буквы» он не работает — используйте Shift.
# Чтобы вернуть обычный Caps Lock, замените его на grp:shift_caps_toggle
# (Shift+Caps переключает раскладку, а Caps остаётся Caps Lock).
# Caps Lock не добавлен в switch-input-source намеренно: Mutter нестабильно
# принимает его как одиночную клавишу в шорткатах, XKB-опция надёжнее.
# Те же опции продублированы в services.xserver.xkb (nixos/locale.nix) —
# там они только декларация и на Wayland не влияют (порядок держим одинаковым).
# Состав и порядок xkb-options mutter и gnome-shell подхватывают живьём по
# dconf-сигналу — перелогин не нужен.
#
# close = <Super>q — привычное закрытие окна вместо дефолтного <Alt>F4;
# лежит здесь, а не в keybindings.nix, потому что это wm-биндинг того же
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
    # Порядок значим: mutter берёт только первый grp:-опцион (см. шапку).
    xkb-options = [
      "grp:caps_toggle"
      "grp:alt_shift_toggle"
    ];
  };

  dconf.settings."org/gnome/desktop/wm/keybindings" = {
    # --- Переключение раскладки ---
    switch-input-source = [ "<Alt>Shift_L" ];
    switch-input-source-backward = [ "<Shift>Alt_L" ];

    # --- Окна ---
    # close = <Super>q — привычное закрытие окна вместо дефолтного <Alt>F4.
    close = [ "<Super>q" ];
    # Кнопки максимизации/восстановления — как во всех ОС.
    # Дефолт GNOME тоже <Super>Up/Down; Super+Left/Right — тайлинг на
    # половину экрана (дефолт называется begin-resize/edge-tiling, а эти
    # биндинги в схеме уже есть, фиксируем явно).
    maximize = [ "<Super>Up" ];
    unmaximize = [ "<Super>Down" ];
    toggle-maximized = [ "<Alt>F10" ];
    minimize = [ "<Super>h" ];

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

    # --- Рабочие столы ---
    # Переключение на соседний стол: дефолт GNOME (Super+Page_Up/Down и
    # CTRL+ALT+стрелки) дополнен удобными Super+стрелки.
    switch-to-workspace-left = [
      "<Super>Page_Up"
      "<Super><Alt>Left"
      "<Control><Alt>Left"
    ];
    switch-to-workspace-right = [
      "<Super>Page_Down"
      "<Super><Alt>Right"
      "<Control><Alt>Right"
    ];
    # Переключение на стол 1..4 и перенос туда окна — см. keybindings.nix,
    # там же заданы Super+N / Super+Shift+N.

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
