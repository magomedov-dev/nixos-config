{ pkgs, ... }:

{
  imports = [
    ./vitals.nix
    ./caffeine.nix
    ./appindicator.nix
    ./just-perfection.nix
  ];

  dconf.settings."org/gnome/shell" = {
    disable-user-extensions = false;
    enabled-extensions = with pkgs.gnomeExtensions; [
      vitals.extensionUuid
      caffeine.extensionUuid
      appindicator.extensionUuid
      just-perfection.extensionUuid
    ];
  };
}
