{ pkgs, lib, ... }:

{
  home.packages = with pkgs; [
    uv
    ty
    ruff

    nixd
    nixfmt

    devenv

    rustup
    (lib.hiPrio rust-analyzer)

    clang-tools

    # claude-code
    opencode

    bitwarden-cli

    cloc
  ];
}
