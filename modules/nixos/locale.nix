# Время, локаль, раскладка, консоль.
#
# Основная локаль en_US.UTF-8 (язык системы), но региональные категории
# (деньги, дата, бумага, телефон и т.д.) — ru_RU.
#
# Раскладка задаётся в двух местах, и это не дублирование:
#   - services.xserver.xkb — XKB-настройки уровня X11 (nixpkgs пишет их в
#     /etc/X11/xorg.conf.d/00-keyboard.conf). X-сервер у нас выключен
#     (desktop/gnome.nix), Wayland читает раскладку не отсюда, поэтому блок
#     оставлен как декларация намерения и подстраховка на случай X11;
#   - dconf org/gnome/desktop/input-sources — вот это и есть живая раскладка
#     Wayland-сессии, лежит в modules/home/desktop/gnome/keyboard.nix.
# Менять раскладку нужно в home-модуле; здесь — только чтоб система в целом
# знала про us/ru. Порядок grp-опционов держим таким же, как в keyboard.nix:
# на Wayland первый из них читает mutter (см. шапку keyboard.nix).
{ ... }:

{
  time.timeZone = "Europe/Moscow";

  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "ru_RU.UTF-8";
    LC_IDENTIFICATION = "ru_RU.UTF-8";
    LC_MEASUREMENT = "ru_RU.UTF-8";
    LC_MONETARY = "ru_RU.UTF-8";
    LC_NAME = "ru_RU.UTF-8";
    LC_NUMERIC = "ru_RU.UTF-8";
    LC_PAPER = "ru_RU.UTF-8";
    LC_TELEPHONE = "ru_RU.UTF-8";
    LC_TIME = "ru_RU.UTF-8";
  };

  services.xserver.xkb = {
    layout = "us,ru";
    options = "grp:caps_toggle,grp:alt_shift_toggle";
  };

  # Консоль (TTY) остаётся us: useXkbConfig не включён, так что xkb-раскладку
  # в консоль не тянем — она нужна только в графической сессии.
  console.keyMap = "us";
}
