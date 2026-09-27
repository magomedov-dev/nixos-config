# Шрифты: Nerd Fonts для терминала/редактора, Noto — для десктопа и фолбэков.
{ pkgs, ... }:

{
  fonts = {
    enableDefaultPackages = true;

    packages = with pkgs; [
      jetbrains-mono
      nerd-fonts.jetbrains-mono
      nerd-fonts.fira-code
      nerd-fonts.hack

      # Noto: пропорциональные шрифты для UI + CJK/эмодзи фолбэки для ghostty
      # (Noto Sans / Noto Serif / Noto Sans Mono + арабица, деванагари и пр.)
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-color-emoji
    ];

    fontconfig = {
      defaultFonts = {
        serif = [ "Noto Serif" "JetBrains Mono Nerd Font" ];
        sansSerif = [ "Noto Sans" "JetBrains Mono Nerd Font" ];
        monospace = [ "JetBrains Mono Nerd Font" "Noto Sans Mono CJK JP" ];
        emoji = [ "Noto Color Emoji" ];
      };
    };
  };

  # Emoji rendering in GNOME
  environment.systemPackages = with pkgs; [
    noto-fonts-color-emoji
  ];
}
