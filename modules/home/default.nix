# Shared Home Manager modules applied to every user.
#
# A module = one concern. Add a new file here and register it in the imports
# list below.
{ ... }:

{
  imports = [
    ./browsers/google-chrome/default.nix
    ./browsers/zen-browser/default.nix
    ./terminal/default.nix
    ./cli/media-tools.nix
    ./cli/core-tools.nix
    ./cli/dev-tools.nix
    ./cli/ai-agents.nix
    ./editor/default.nix
    ./shell/default.nix
    ./desktop/gnome
    ./git.nix
    ./xdg.nix
  ];
}
