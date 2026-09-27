# Hardware configuration for HP 15s-eq2135ur
# (Ryzen 5 5500U, Vega 7 iGPU, 16GB DDR4, 256GB NVMe SSD).
{ config, lib, ... }:

{
  # Early KMS for the Vega 7 iGPU so Plymouth/fbcon come up immediately.
  boot.initrd.kernelModules = [ "amdgpu" ];
  boot.kernelParams = [ "zswap.enable=false" ]; # zramSwap replaces zswap

  # AMD microcode + redistributable firmware (WiFi/BT: Realtek RTL8822CE etc.)
  hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
  hardware.enableRedistributableFirmware = true;

  # Vega 7 iGPU: Mesa handles Vulkan/OpenGL/VA-API for radeonsi.
  hardware.graphics = {
    enable = true;
    enable32Bit = true; # 32-bit GL/Vulkan for Steam and older apps
  };

  # Firmware updates (BIOS/EC where HP publishes LVFS payloads)
  services.fwupd.enable = true;

  # NVMe SSD: weekly TRIM
  services.fstrim.enable = true;

  # Compressed RAM swap: faster than the SSD and saves its lifespan.
  zramSwap = {
    enable = true;
    algorithm = "lz4";
    memoryPercent = 100;
    priority = 100;
  };
}
