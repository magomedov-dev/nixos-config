{ writeShellApplication }:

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
