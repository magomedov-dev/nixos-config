# Local packages built from this flake.
#
# Used as `packages.<system>` in flake.nix so you can run `nix build .#<name>`.
{ pkgs }:

{
  rebuild-switch = pkgs.callPackage ./rebuild-switch { };
}
