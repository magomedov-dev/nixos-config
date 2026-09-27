# QEMU/KVM + virt-manager for the AMD laptop (kvm-amd module is loaded
# in hosts/lucienne/hardware-configuration.nix).
{ pkgs, ... }:

{
  virtualisation.libvirtd = {
    enable = true;
    qemu = {
      package = pkgs.qemu_kvm;
      runAsRoot = true;
      swtpm.enable = true; # TPM emulation for Windows guests
    };
  };

  # virt-manager GUI for managing VMs from the user session.
  programs.virt-manager.enable = true;

  # Shared folders / USB passthrough helpers for user-session access.
  virtualisation.spiceUSBRedirection.enable = true;
}
