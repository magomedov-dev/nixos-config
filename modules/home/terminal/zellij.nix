# Zellij terminal multiplexer (started manually with `zellij`).
#
# Тема — зеркало Gruvbox Dark (modules/home/theme/gruvbox-dark.nix):
# те же ANSI-цвета, что в ghostty/fish/yazi. Ключ orange в zellij — девятый
# цвет (акцентные элементы UI), берётся из bright-палитры темы.
{ ... }:

let
  # Единая тема (см. файл — править цвета только там):
  theme = import ../theme/gruvbox-dark.nix;
in
{
  programs.zellij = {
    enable = true;

    settings = {
      theme = "gruvbox-dark";
      default_mode = "locked";
      copy_command = "wl-copy"; # Wayland clipboard
    };

    themes = {
      gruvbox-dark = {
        fg = theme.foreground;
        bg = theme.background;
        black = theme.black;
        red = theme.red;
        green = theme.green;
        yellow = theme.yellow;
        blue = theme.blue;
        magenta = theme.magenta;
        cyan = theme.cyan;
        white = theme.white;
        orange = theme.orange; # 9-й цвет gruvbox — акцент zellij
      };
    };
  };
}
