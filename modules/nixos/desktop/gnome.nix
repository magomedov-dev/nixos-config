# GNOME-окружение хоста lucienne: Wayland-only (GDM + GNOME Shell).
#
# Слои NixOS:
#   - services.displayManager.gdm — экран входа;
#   - services.desktopManager.gnome — сама сессия GNOME. Она через mkDefault
#     включает бандлы core-os-services, core-shell и core-apps; ниже они
#     закреплены явно, чтобы состав системы не зависел от умолчаний.
#
# Лишние приложения убираются через environment.gnome.excludePackages,
# а не отключением core-apps целиком: механизмы уровня системы (порталы,
# seahorse/sushi-хуки и т.п.) продолжают работать, а пакеты просто не
# попадают в окружение.
{ pkgs, ... }:

{
  # Wayland-only: X-сервер и Xwayland выключены — X11-приложений в системе
  # нет, а Electron-приложения (Chrome, Telegram, VS Code и т.п.) принудительно
  # работают на Wayland через NIXOS_OZONE_WL (см. ниже).
  services.xserver.enable = false;
  programs.xwayland.enable = false;

  # Экран входа и сама сессия рабочего стола.
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  # Бандлы GNOME: ядро включено, игры и dev-инструменты не нужны.
  services.gnome.core-os-services.enable = true; # polkit, udisks2, порталы, NetworkManager, ibus…
  services.gnome.core-shell.enable = true; # Shell, gnome-settings-daemon, gvfs, colord…
  services.gnome.core-apps.enable = true; # nautilus, loupe, papers, калькулятор и т.д.
  services.gnome.core-developer-tools.enable = false; # dconf-editor, gnome-builder, sysprof
  services.gnome.games.enable = false; # пасьянсы, судоку, маджонг…

  # GNOME Software ставится по умолчанию только вместе с Flatpak — его у нас нет.
  services.gnome.gnome-software.enable = false;

  # DLNA/UPnP-сервер (раздача медиа на ТВ) из core-shell — не нужен, отключаем.
  services.gnome.rygel.enable = false;

  # Strict Wayland-only: Electron/Chromium-приложения (Chrome, Telegram,
  # VS Code…) проверяют эту переменную и включают свой Ozone/Wayland-бэкенд
  # вместо запуска через Xwayland. С Xwayland выключенным это не опция, а
  # необходимость — иначе X11-only Electron-приложения просто не запустятся.
  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  # X11-приложения поверх Wayland.
  # programs.xwayland.enable = true; — выключено намеренно (см. шапку).

  # Приложения из дефолтного набора GNOME, которые нам не нужны.
  environment.gnome.excludePackages = with pkgs; [
    epiphany # браузер — Zen
    geary # почта
    totem # видеоплеер
    yelp # просмотр справки
    gnome-console # терминал — Ghostty
    gnome-tour # тур при первом входе
    gnome-user-docs # справочные материалы для удалённого yelp
    gnome-connections # RDP/VNC-клиент
    gnome-maps # карты
    gnome-weather # погода
    gnome-contacts # контакты
    gnome-characters # таблица символов
    gnome-music # музыкальный плеер
    snapshot # камера
    simple-scan # сканер
  ];

  environment.systemPackages = with pkgs; [
    gnome-tweaks # расширенные настройки (дополняют «Параметры»)
    gnome-extension-manager # менеджер расширений Shell
  ];

  # dconf — хранилище настроек GNOME, нужно для dconf-конфигурации из
  # home-manager (desktop/gnome); gvfs — сеть, диски и корзина в Nautilus.
  # Оба уже включаются бандлами выше — оставлены явно для читаемости.
  programs.dconf.enable = true;
  services.gvfs.enable = true;

  # gnome-keyring — хранилище секретов (пароли Wi-Fi, данные браузера).
  # Разблокировка при входе настроена в security.nix (PAM enableGnomeKeyring).
  services.gnome.gnome-keyring.enable = true;
}
