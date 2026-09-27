# Neovim (basic config; Zed is the primary editor).
{ config, lib, pkgs, ... }:

{
  programs.neovim = {
    enable = true;
    defaultEditor = false; # Zed is primary; nvim for quick edits over ssh
    viAlias = true;
    vimAlias = true;
  };
}
