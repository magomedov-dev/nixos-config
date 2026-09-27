# Железо HP 15s-eq2135ur
# (Ryzen 5 5500U, встроенная Vega 7, 16 ГБ DDR4, NVMe 256 ГБ).
{ config, lib, ... }:

{
  # Ранний KMS для Vega 7: Plymouth и fbcon поднимаются сразу, без мигания
  # и переключения режимов на полпути загрузки.
  boot.initrd.kernelModules = [ "amdgpu" ];
  # zswap выключен намеренно: он встаёт перед zram и перехватывает страницы
  # swap, не давая им дойти до zram (ArchWiki / zram-generator#156).
  # В ядре опция называется zswap.enabled (не zswap.enable).
  boot.kernelParams = [ "zswap.enabled=0" ];

  # Микрокод AMD + проприетарная фирмварь (Wi-Fi/BT RTL8822CE и т.п.).
  hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
  hardware.enableRedistributableFirmware = true;

  # Vega 7: Mesa закрывает Vulkan/OpenGL/VA-API для radeonsi.
  # enable32Bit добавляет 32-битные GL/Vulkan — нужно Steam и другому
  # 32-битному софту.
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  # Обновления прошивок (BIOS/EC — там, где HP публикует образы в LVFS)
  services.fwupd.enable = true;

  # TRIM на NVMe раз в неделю (fstrim.timer).
  services.fstrim.enable = true;

  # Сжатый swap в RAM (zram-generator): быстрее SSD и не тратит его ресурс.
  # lz4 — самый быстрый алгоритм, сжатие чуть хуже zstd; при 16 ГБ ОЗУ
  # memoryPercent = 100 даёт до 16 ГБ zram-swap.
  zramSwap = {
    enable = true;
    algorithm = "lz4";
    memoryPercent = 100;
    priority = 100; # выше любого дискового swap (по умолчанию 5) — zram первым
  };
}
