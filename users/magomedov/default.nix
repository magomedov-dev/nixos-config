# Home Manager config for user magomedov on host lucienne.
#
# Mirrors upstream home/magomedov/lucienne.nix: per-host git identity plus
# home-manager basics; shared modules come from modules/home (flake.nix).
{ ... }:

{
  home = {
    username = "magomedov";
    homeDirectory = "/home/magomedov";
    stateVersion = "26.05";
  };

  programs.git.settings.user = {
    name = "magomedov-dev";
    email = "magomedov.dev@proton.me";
  };
}
