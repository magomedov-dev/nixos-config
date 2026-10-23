# Загрузка системы (systemd-boot, Plymouth, параметры ядра).
{ ... }:

{
  # systemd-boot с лимитом в 10 поколений — EFI-раздел маленький, а каждое
  # поколение лежит там целиком.
  boot.loader.systemd-boot = {
    enable = true;
    configurationLimit = 10;
  };
  boot.loader.efi.canTouchEfiVariables = true;

  # systemd в initrd: быстрее и чище, чем скриптовый initrd.
  boot.initrd.systemd.enable = true;

  # Очистка /tmp при каждой загрузке системы — временные файлы не засоряют NVMe SSD.
  boot.tmp.cleanOnBoot = true;

  # AMD Ryzen 5 5500U: amd_pstate=active. В потребительском BIOS HP 15s
  # CPPC заблокирован вендором, поэтому драйвер с ошибкой -19 откатывается
  # на acpi-cpufreq (schedutil) — это штатно и работает динамично.
  #
  # PCIe ASPM: принудительный режим powersupersave переводит шины NVMe SSD
  # и Wi-Fi (Realtek) в глубокие состояния сна L1/L1.2 при простое,
  # экономя заряд аккумулятора на ноутбуке (в т.ч. во сне s2idle).
  boot.kernelParams = [
    "amd_pstate=active"
    "pcie_aspm=force"
    "pcie_aspm.policy=powersupersave"
    "quiet"
    "udev.log_level=3"
  ];

  # Тихая загрузка: Plymouth + ограничение сообщений ядра на консоли.
  boot.plymouth.enable = true;
  boot.consoleLogLevel = 3;
}
