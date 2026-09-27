# NixOS Dynamic Linker (nix-ld).
#
# Lets unpatched ELF binaries from other distros (downloaded releases,
# npm/pip packages with native deps, dev toolchains, etc.) find their
# dynamic loader and shared libraries. NixOS normally ships no /lib64
# loader at all, so such binaries fail with "No such file or directory".
{ pkgs, ... }:

{
  programs.nix-ld = {
    enable = true;
    # Shared libraries most prebuilt binaries link against. Extend this list
    # when a binary complains about a missing .so — inspect it with
    # `ldd ./binary | grep "not found"`.
    libraries = with pkgs; [
      stdenv.cc.cc # libstdc++, libgcc_s
      glib
      zlib
      zstd
      xz
      bzip2
      expat
      icu
      openssl
      curl
      libxml2
      libGL
    ];
  };
}
