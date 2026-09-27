{ lib, ... }:

{
  powerManagement.enable = true;

  services.power-profiles-daemon.enable = true;

  services.tlp.enable = lib.mkForce false;
}
