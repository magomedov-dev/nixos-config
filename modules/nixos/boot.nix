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

  # AMD Ryzen 5 5500U: активный режим amd_pstate (EPP) — управление
  # частотами через power-profiles-daemon. Если CPPC недоступен,
  # ядро само откатится на acpi-cpufreq.
  boot.kernelParams = [
    "amd_pstate=active"
    "quiet"
    "udev.log_level=3"
  ];

  # Тихая загрузка: Plymouth + ограничение сообщений ядра на консоли.
  boot.plymouth.enable = true;
  boot.consoleLogLevel = 3;
}
