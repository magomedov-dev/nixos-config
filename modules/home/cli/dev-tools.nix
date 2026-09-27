{ pkgs, ... }:

{
  home.packages = with pkgs; [
    uv
    ty
    ruff

    nixd
    nixfmt

    devenv

    cloc
  ];
}
