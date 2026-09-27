# Fish as the system shell: required when it is set as the user's login
# shell (see hosts/lucienne/default.nix), otherwise NixOS won't add the
# Nix system directories to its PATH.
{ pkgs, ... }:

{
  programs.fish.enable = true;

  # Add fish to /etc/shells so chsh and login don't complain.
  environment.shells = with pkgs; [ fish ];
}
