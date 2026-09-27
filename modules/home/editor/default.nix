# Editor modules: zed, neovim.
#
# Language toolchains live in ../cli/dev-tools.nix (upstream layout).
# Note: zed/languages.nix, zed/lsp.nix and zed/themes.nix are plain data
# files imported (via `import`) by zed/default.nix — do NOT add them to
# imports below.
{ ... }:

{
  imports = [
    ./neovim.nix
    ./zed/default.nix
  ];
}
