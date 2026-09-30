# Базовые системные утилиты, доступные всем пользователям.
#
# Минимум для диагностики железа и работы в recovery-ситуациях:
# редактор, VCS, сеть, монитор процессов, информация о шинах/железе.
# Пользовательские CLI-инструменты — в modules/home/cli/ (home-manager).
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Системный neovim (стоковый конфиг) — запас для root, recovery,
    # системных сервисов ($EDITOR для них). У пользователя в PATH свой nvim
    # из nixvim (modules/home/editor/neovim.nix, /etc/profiles/per-user),
    # поэтому в интерактивной сессии используется именно он.
    neovim
    git
    curl
    wget
    htop
    pciutils # lspci
    usbutils # lsusb
    inxi # сводка по железу

    # Telegram Desktop — нативный Qt/Wayland-клиент (не Electron): работает
    # на Wayland из коробки, никаких ozone-флагов не требуется.
    telegram-desktop

    # Obsidian — заметки на Markdown. Electron: на Wayland его переводит
    # NIXOS_OZONE_WL=1 из modules/nixos/desktop/gnome.nix (пакет сам
    # проверяет переменную и добавляет --ozone-platform=wayland).
    obsidian

    # LibreOffice (still) — десктопный офис. Русская локализация:
    # переводы уже вкомпилированы в сборку (langs включает ru), а язык UI
    # выбирается по LANG — поэтому обёртка (wrapper.nix) через штатный
    # extraMakeWrapperArgs стартует soffice с LANG=ru_RU.UTF-8 независимо
    # от системной локали (en_US). Словарь hunspell ниже обёртка подхватывает
    # сама: она сканирует $NIX_PROFILES/share/hunspell и строит DICPATH.
    # Альтернативы отклонены: OnlyOffice — X11-only (обёртка жёстко ставит
    # QT_QPA_PLATFORM=xcb, несовместимо с strict Wayland-only);
    # libreoffice-collabora — enterprise-сборка, тоже есть в nixpkgs,
    # но для локального офиса достаточно still.
    (libreoffice-still.override {
      extraMakeWrapperArgs = [
        "--set"
        "LANG"
        "ru_RU.UTF-8"
      ];
    })
    hunspellDicts.ru-ru # русский словарь проверки орфографии
  ];

  # EDITOR/VISUAL = nvim для всей системы. Перекрывает mkDefault "nano"
  # из nixpkgs (programs/environment.nix) через более высокий приоритет.
  # У пользователя core.editor = nvim в git-конфиге задаётся отдельно
  # (modules/home/git.nix).
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
  };
}
