# Networking.
{ config, lib, pkgs, ... }:

{
  networking.networkmanager = {
    enable = true;
    wifi.backend = "iwd"; # lighter than wpa_supplicant, better roaming
    wifi.powersave = true;
  };

  # iwd runs standalone; NetworkManager talks to it over D-Bus.
  networking.wireless.iwd.enable = true;

  networking.firewall = {
    enable = true;
    # SSH for remote management; adjust or remove on a purely personal laptop.
    allowedTCPPorts = [ 22 ];
  };
}
