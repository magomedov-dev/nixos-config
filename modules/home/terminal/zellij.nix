# Zellij terminal multiplexer (started manually with `zellij`).
#
# Тема — зеркало Anthropic Dark (modules/home/theme/anthropic-dark.nix):
# тёплый тёмный фон, акцент #d97757, те же ANSI-цвета, что в ghostty/fish.
{ ... }:

{
  programs.zellij = {
    enable = true;

    settings = {
      theme = "anthropic-dark";
      default_mode = "locked";
      copy_command = "wl-copy"; # Wayland clipboard
    };

    themes = {
      anthropic-dark = {
        fg = "#e8e6e3";
        bg = "#1f1e1d";
        black = "#2b2926";
        red = "#cc7b6a";
        green = "#8aa672";
        yellow = "#d6a35c";
        blue = "#7d9bb8";
        magenta = "#c58ec3";
        cyan = "#82aeab";
        white = "#b8b4b0";
        orange = "#d97757"; # акцент — терракота Claude
      };
    };
  };
}
