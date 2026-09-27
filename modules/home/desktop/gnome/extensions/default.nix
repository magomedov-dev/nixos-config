{ pkgs, ... }:

{
  imports = [
    ./vitals.nix
    ./caffeine.nix
    ./appindicator.nix
    ./blur-my-shell.nix
    ./just-perfection.nix
  ];

  dconf.settings."org/gnome/shell" = {
    disable-user-extensions = false;
    enabled-extensions = with pkgs.gnomeExtensions; [
      vitals.extensionUuid
      caffeine.extensionUuid
      appindicator.extensionUuid
      blur-my-shell.extensionUuid
      just-perfection.extensionUuid
    ];
  };
}
