# Конфигурация железа для lucienne.
#
# Не править руками! Файл сгенерирован nixos-generate-config на реальной
# машине (HP 15s-eq2135ur: NVMe SSD + xHCI USB-контроллер) и будет
# перезаписан при следующем запуске генератора. При изменении железа —
# перегенерировать и переносить сюда заново.
{
  config,
  lib,
  modulesPath,
  ...
}:

{
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
  ];

  # HP 15s-eq2135ur: NVMe SSD + xHCI USB-контроллер.
  boot.initrd.availableKernelModules = [
    "nvme"
    "xhci_pci"
    "usb_storage"
    "sd_mod"
  ];
  boot.initrd.kernelModules = [ ];
  # Аппаратная виртуализация AMD (kvm-amd) — оставлено как сгенерировано:
  # инструменты для ВМ из системы убраны, но модуль безвреден.
  boot.kernelModules = [ "kvm-amd" ];
  boot.extraModulePackages = [ ];

  fileSystems."/" = {
    device = "/dev/disk/by-uuid/e823ff4e-fe1e-4c4d-a08b-94c3f36ce587";
    fsType = "ext4";
  };

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/CFFD-622D";
    fsType = "vfat";
    options = [
      "fmask=0077"
      "dmask=0077"
    ]; # /boot читается только root
  };

  # Раздела/диска под swap нет: сжатый swap в RAM даёт zramSwap
  # (modules/nixos/hardware.nix).
  swapDevices = [ ];

  # DHCP на ethernet и Wi-Fi. Реально сетью управляет NetworkManager
  # (modules/nixos/networking.nix): он сам выставляет networking.useDHCP =
  # false, так что mkDefault от генератора остаётся «страховкой» для случая,
  # когда NM выключен.
  networking.useDHCP = lib.mkDefault true;

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";

  # Микрокод AMD включается автоматически, когда ставится проприетарная
  # фирмварь (hardware.enableRedistributableFirmware = true в
  # modules/nixos/hardware.nix).
  hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}
