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
