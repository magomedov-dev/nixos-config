# Shared Home Manager modules applied to every user.
#
# A module = one concern. Add a new file here and register it in the imports
# list below.
{ ... }:

{
  imports = [
    ./browsers/google-chrome/default.nix
    ./browsers/zen-browser/default.nix
    ./cli/core-tools.nix
    ./cli/dev-tools.nix
    ./cli/media-tools.nix
    ./desktop/gnome
    ./editor/default.nix
    ./git.nix
    ./shell/default.nix
    ./terminal/default.nix
    ./xdg.nix
  ];
}
