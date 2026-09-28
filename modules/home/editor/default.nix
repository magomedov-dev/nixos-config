# Модули редакторов: Zed (основной GUI-редактор) и Neovim через nixvim.
#
# Тулчейны языков лежат в ../cli/dev-tools.nix (upstream layout).
# Внимание: zed/languages.nix, zed/lsp.nix и zed/themes.nix — обычные
# data-файлы, импортируемые через `import` из zed/default.nix — НЕ добавлять
# их в imports ниже.
{ ... }:

{
  imports = [
    ./neovim.nix
    ./zed/default.nix
  ];
}
