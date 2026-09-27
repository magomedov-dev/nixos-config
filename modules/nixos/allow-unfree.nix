# Permit unfree packages (e.g. the proprietary google-chrome).
{ ... }:

{
  nixpkgs.config.allowUnfree = true;
}
