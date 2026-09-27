# Boot configuration.
{ config, lib, pkgs, ... }:

{
  boot.loader.systemd-boot = {
    enable = true;
    configurationLimit = 10; # keep the EFI partition tidy on a 256GB SSD
  };
  boot.loader.efi.canTouchEfiVariables = true;

  # systemd in initrd: faster, cleaner boot
  boot.initrd.systemd.enable = true;

  # AMD Ryzen 5 5500U: enable amd_pstate active mode (EPP).
  # Falls back gracefully to acpi-cpufreq if CPPC is unavailable.
  boot.kernelParams = [
    "amd_pstate=active"
    "quiet"
    "udev.log_level=3"
  ];

  # Silent boot with Plymouth splash
  boot.plymouth.enable = true;
  boot.consoleLogLevel = 3;
}
