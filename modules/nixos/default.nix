# Shared NixOS modules applied to every host.
#
# A module = one concern (boot, power, audio, ...). Add a new file here and
# register it in the imports list below.
{ ... }:

{
  imports = [
    ./allow-unfree.nix
    ./audio.nix
    ./bluetooth.nix
    ./boot.nix
    ./desktop/gnome.nix
    ./fonts.nix
    ./hardware.nix
    ./locale.nix
    ./networking.nix
    ./nix-ld.nix
    ./nix-settings.nix
    ./packages.nix
    ./power-management.nix
    ./programs/fish.nix
    ./programs/vpn.nix
    ./security.nix
    ./virtualisation/docker.nix
    ./virtualisation/libvirt.nix
  ];
}
