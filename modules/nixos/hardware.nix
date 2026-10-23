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

  # Realtek RTL8822CE (Wi-Fi/BT): чип нестабилен при энергосбережении шины и глубоком
  # сне (LPS Deep Sleep). Отключение ASPM и Deep PS для модуля rtw88 предотвращает
  # потерю кадров маяков роутера и внезапные дисконнекты (деавторизацию).
  boot.extraModprobeConfig = ''
    options rtw88_pci disable_aspm=y
    options rtw88_core disable_lps_deep=y
  '';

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

  # noatime на корневом разделе: исключает запись времени доступа к файлам при чтении.
  # Для SSD и сотен тысяч файлов в /nix/store это бережёт ресурс флеш-памяти
  # и снижает энергопотребление NVMe-контроллера при компиляции и сканировании.
  fileSystems."/".options = [ "noatime" ];

  # Сжатый swap в RAM (zram-generator): быстрее SSD и не тратит его ресурс.
  # lz4 — самый быстрый алгоритм, сжатие чуть хуже zstd; при 16 ГБ ОЗУ
  # memoryPercent = 100 даёт до 16 ГБ zram-swap.
  zramSwap = {
    enable = true;
    algorithm = "lz4";
    memoryPercent = 100;
    priority = 100; # выше любого дискового swap (по умолчанию 5) — zram первым
  };

  # Тюнинг ядра под zram:
  # - swappiness = 180: агрессивно вытесняет анонимную память в сжатый zram вместо
  #   вымывания дискового кэша (page cache). Для RAM-свопа это де-факто стандарт
  #   (в ядрах Linux 5.8+ шкала swappiness расширена до 200, в Fedora/Pop!_OS стоит 180);
  # - page-cluster = 0: отключает упреждающее чтение страниц кластерами (2^n).
  #   Упреждение разрабатывалось под медленные вращающиеся HDD; для zram оно лишь
  #   тратит такты CPU на распаковку соседних страниц, которые могут не потребоваться.
  boot.kernel.sysctl = {
    "vm.swappiness" = 180;
    "vm.page-cluster" = 0;
  };
}
