# direnv + nix-direnv: per-project environments from .envrc.
{ config, lib, pkgs, ... }:

{
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  # Silence the default hook noise
  programs.bash.enable = true; # keep bash as fallback login shell
}
