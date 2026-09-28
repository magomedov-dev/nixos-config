# Команда `rebuild`: обновить lock-файл flake и переключить систему.
#
# Каталог flake берётся из $NIX_CONFIG_DIR, иначе —
# $XDG_PROJECTS_DIR/nixos-config (XDG-каталог задаётся в modules/home/xdg.nix).
# sudo без пароля только для nixos-rebuild — см. modules/nixos/security.nix.
{
  writeShellApplication,
}:

writeShellApplication {
  name = "rebuild";
  text = ''
    set -euo pipefail
    flake_dir="''${NIX_CONFIG_DIR:-$XDG_PROJECTS_DIR/nixos-config}"

    echo "==> nix flake update ($flake_dir)"
    nix flake update --flake "$flake_dir"

    echo "==> nixos-rebuild switch"
    sudo nixos-rebuild switch --flake "$flake_dir#lucienne"
  '';
}
