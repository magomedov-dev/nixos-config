# XDG user directories.
#
# Exact copy of upstream modules/home-manager/xdg.nix: lowercase dirs,
# media/ grouping, no publicShare/templates.
{ config, ... }:

{
  xdg.userDirs = {
    enable = true;
    createDirectories = true;
    setSessionVariables = true;

    desktop = "${config.home.homeDirectory}/desktop";
    projects = "${config.home.homeDirectory}/projects";
    download = "${config.home.homeDirectory}/downloads";
    music = "${config.home.homeDirectory}/media/musics";
    videos = "${config.home.homeDirectory}/media/videos";
    pictures = "${config.home.homeDirectory}/media/pictures";
    documents = "${config.home.homeDirectory}/media/documents";

    publicShare = null;
    templates = null;
  };
}
