{ ... }:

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

  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };
}
