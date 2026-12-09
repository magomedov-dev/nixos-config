# AI-агенты для кодинга из numtide/llm-agents.nix.
#
# Пакеты собираются на nixpkgs самого flake (не на нашем 26.05), поэтому
# берутся напрямую из packages.<system>, а не через оверлей, и попадают
# в бинарный кэш numtide (см. nix-settings.nix). Версии двигает
# `nix flake update` (команда `rebuild`); встроенные автообновления
# агентов не нужны.
{ inputs, pkgs, ... }:

let
  agents = inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system};
in
{
  home.packages = with agents; [
    opencode
    freebuff
    pi
    # DeepSeek Harness; в llm-agents пакет называется dsh.
    dsh
  ];
}
