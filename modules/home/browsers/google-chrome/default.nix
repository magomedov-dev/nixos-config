# Google Chrome — резервный браузер: единственный здесь со встроенным
# переводчиком страниц (Google Translate). Zen остаётся основным; chrome
# открывается для чтения иностранных страниц и сайтов, привязанных к
# проприетарным API Google.
#
# Почему только enable = true:
#   - home-manager умеет декларативно ставить расширения (programs.
#     google-chrome.extensions) через External Extensions JSON, НО механизм
#     не работает для проприетарного Chrome на Linux — только Chromium и
#     только macOS (см. supportsUserExtensions в modules/programs/chromium.nix);
#     поэтому расширения ставятся руками из UI и живут в профиле
#     ~/.config/google-chrome (сейчас это только встроенные Docs Offline и
#     Wallet, которые Chrome ставит сам);
#   - политики уровня системы (/etc/opt/chrome/policies/managed) сознательно
#     не используются — критичные настройки (пароли, телеметрия, поиск)
#     зашлокованы в zen-browser, а chrome не является доверенной средой.
#
# Перевод страниц: правый клик → «Перевести на русский» или
# chrome://settings/languages — отдельного расширения не нужно.
# Wayland работает из коробки через XWayland; --ozone-platform-hint=auto
# включает нативный Wayland-режим (когда доступен): правильное масштабирование
# на фракционных DPI и плавные жесты тачпада. При проблемах с одним сайтом/
# драйвером аргумент убирается — XWayland остаётся фолбэком.
# Флаги VaapiVideoDecodeLinuxGL и VaapiVideoDecoder активируют аппаратное декодирование
# видео через VA-API (radeonsi для Vega 7), снижая нагрузку на CPU при просмотре видео.
{
  programs.google-chrome = {
    enable = true;
    commandLineArgs = [
      "--ozone-platform-hint=auto"
      "--enable-features=VaapiVideoDecodeLinuxGL,VaapiVideoDecoder"
      "--ignore-gpu-blocklist"
      "--enable-gpu-rasterization"
    ];
  };
}
