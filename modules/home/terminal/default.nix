# Terminal modules: ghostty, yazi, zellij.
{ ... }:

{
  imports = [
    ./ghostty.nix
    ./yazi.nix
    ./zellij.nix
  ];
}
