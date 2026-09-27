# Nixpkgs overlays for this flake.
#
# Imported at the NixOS level in flake.nix. Since home-manager.useGlobalPkgs
# is enabled, these overlays apply to both system and user packages.
#
# Add overlay files and import them below, e.g.:
#
#   ./my-overlay.nix containing:
#     final: prev: { hello = prev.hello.overrideAttrs (old: { ... }); }
{ ... }:

{
  nixpkgs.overlays = [
    # (import ./my-overlay.nix)
  ];
}
