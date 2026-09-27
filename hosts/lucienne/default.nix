# Host configuration for lucienne (HP 15s-eq2135ur laptop).
#
# Only host-specific things live here. Everything reusable went to
# modules/nixos/ (boot, hardware, power, audio, ...).
{ config, lib, pkgs, ... }:

{
  # Disk layout / kernel module blacklist for this machine.
  imports = [
    ./hardware-configuration.nix
  ];

  # Hostname — the one truly host-specific setting.
  networking.hostName = "lucienne";

  # User account. home-manager derives home.username/home.homeDirectory
  # from this declaration — keep it in sync with users/magomedov/default.nix.
  users.users.magomedov = {
    isNormalUser = true;
    description = "magomedov";
    # Fish как логин-шелл (иначе дефолт — bash, и ghostty/SSH-сессии
    # стартуют не в fish). Пакет добавится в environment.shells сам.
    shell = pkgs.fish;
    extraGroups = [
      "wheel"
      "networkmanager"
      "docker" # containers without sudo
      "libvirtd" # manage VMs without sudo
    ];
  };

  system.stateVersion = "26.05";
}
