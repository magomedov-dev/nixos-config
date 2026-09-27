{ pkgs, ... }:

{
  security.polkit.enable = true;

  security.sudo.execWheelOnly = true;

  security.sudo.extraRules = [
    {
      users = [ "magomedov" ];
      commands = [
        {
          command = "/run/current-system/sw/bin/nixos-rebuild";
          options = [ "NOPASSWD" ];
        }
      ];
    }
  ];

  security.pam.services.gdm.enableGnomeKeyring = true;
  security.pam.services.gdm-password.enableGnomeKeyring = true;

  # gpg-agent — только для GPG (подпись коммитов). SSH отдаём gcr-ssh-agent
  # из GNOME (включается вместе с gnome-keyring, см. desktop/gnome.nix):
  # два SSH-агента не уживаются — каждый тянет SSH_AUTH_SOCK на себя, и ключ,
  # добавленный в терминале, не видят GUI-приложения (и наоборот).
  # pinentry-gnome3 задан явно: services.xserver.enable = false, поэтому
  # автоподбор nixpkgs оставил бы curses-диалог даже в GUI.
  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = false;
    pinentryPackage = pkgs.pinentry-gnome3;
  };
}
