# Локальные пакеты, собираемые из этого flake.
#
# Экспортируются как packages.<system> во flake.nix (nix build .#<name>)
# И подключаются как оверей localPackages — поэтому они доступны и в
# home-модулях с useGlobalPkgs (например, rebuild-switch в cli/core-tools.nix).
{ pkgs }:

{
  rebuild-switch = pkgs.callPackage ./rebuild-switch { };
}
