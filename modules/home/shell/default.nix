# Shell modules: fish, direnv.
{ ... }:

{
  imports = [
    ./direnv.nix
    ./fish.nix
  ];
}
