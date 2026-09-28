# Zellij terminal multiplexer (started manually with `zellij`).
#
# Тема — зеркало Gruvbox Material Hard (modules/home/theme/gruvbox-material-hard.nix):
# те же ANSI-цвета, что в ghostty/fish/yazi. Ключ orange в zellij — девятый
# цвет (акцентные элементы UI), берётся из material-палитры темы.
{ ... }:

let
  # Единая тема (см. файл — править цвета только там):
  theme = import ../theme/gruvbox-material-hard.nix;
in
{
  programs.zellij = {
    enable = true;

    settings = {
      theme = "gruvbox-material-hard";
      default_mode = "locked";
      copy_command = "wl-copy"; # Wayland clipboard
    };

    # Тема пишется в ~/.config/zellij/themes/gruvbox-material-hard.kdl.
    # ВАЖНО: zellij ожидает в файле узел themes { <имя> { ... } } — если
    # перечислить цвета «плоско» (как делает toKDL из attrset), zellij падает
    # с «No theme node found in file». Поэтому собираем KDL-текст руками,
    # цвета — из файла темы.
    themes."gruvbox-material-hard" = with theme; ''
      themes {
          gruvbox-material-hard {
              fg "${foreground}"
              bg "${background}"
              black "${black}"
              red "${red}"
              green "${green}"
              yellow "${yellow}"
              blue "${blue}"
              magenta "${magenta}"
              cyan "${cyan}"
              white "${white}"
              orange "${orange}" // 9-й цвет gruvbox — акцент zellij
          }
      }
    '';
  };
}
