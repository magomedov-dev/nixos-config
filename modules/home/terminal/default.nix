# Terminal modules: ghostty, zellij.
{ ... }:

{
  imports = [
    ./ghostty.nix
    ./zellij.nix
  ];
}
