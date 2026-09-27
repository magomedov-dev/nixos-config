{ pkgs, ... }:

{
  services.xserver.enable = false;

  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  services.gnome.gnome-software.enable = false;

  programs.xwayland.enable = true;

  environment.gnome.excludePackages = with pkgs; [
    epiphany # browser
    geary # mail
    totem # video player
    yelp # help viewer
  ];

  environment.systemPackages = with pkgs; [
    gnome-tweaks
    gnome-extension-manager
  ];

  # GNOME needs dconf; gvfs gives Files network/disk capabilities.
  programs.dconf.enable = true;
  services.gvfs.enable = true;

  # gnome-keyring for secrets (Wifi passwords, browser storage).
  services.gnome.gnome-keyring.enable = true;
}
