# Nixpkgs-овереи flake.
#
# Подключаются на уровне NixOS во flake.nix. Так как home-manager
# использует useGlobalPkgs, овереи действуют и на системные, и на
# пользовательские пакеты.
#
# Новый оверей: положите рядом файл вида
#   final: prev: { hello = prev.hello.overrideAttrs (old: { ... }); }
# и добавьте его в список ниже.
{ ... }:

{
  nixpkgs.overlays = [
    # (import ./my-overlay.nix)
  ];
}
