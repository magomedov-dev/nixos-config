# Шрифты: Nerd Fonts для терминала/редактора, Noto — для десктопа и фолбэков.
#
# fontconfig.defaultFonts задаёт, чем подставляются generic-семейства
# (serif/sans-serif/monospace/emoji) — от этого зависит, каким шрифтом
# рендерятся страницы и UI без явного задания шрифта. Noto-пакеты дают
# покрытие кириллицы, CJK и эмодзи (например, для ghostty).
{ pkgs, ... }:

{
  fonts = {
    enableDefaultPackages = true;

    packages = with pkgs; [
      jetbrains-mono
      nerd-fonts.jetbrains-mono

      # Noto: пропорциональные шрифты для UI + CJK/эмодзи фолбэки
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-color-emoji
    ];

    fontconfig = {
      defaultFonts = {
        serif = [
          "Noto Serif"
          "JetBrains Mono Nerd Font"
        ];
        sansSerif = [
          "Noto Sans"
          "JetBrains Mono Nerd Font"
        ];
        monospace = [
          "JetBrains Mono Nerd Font"
          "Noto Sans Mono CJK JP"
        ];
        emoji = [ "Noto Color Emoji" ];
      };
    };
  };

  # Явная установка эмодзи-шрифта в системное окружение — для рендеринга
  # эмодзи в GNOME (не только через fontconfig-фолбэк).
  environment.systemPackages = with pkgs; [
    noto-fonts-color-emoji
  ];
}
