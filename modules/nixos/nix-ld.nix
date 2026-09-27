# Динамический линкер NixOS (nix-ld).
#
# Даёт непатченным ELF-бинарникам из других дистрибутивов (скачанные релизы,
# npm/pip-пакеты с нативными зависимостями, чужие тулчейны) найти свой
# интерпретатор и разделяемые библиотеки. В NixOS нет /lib64/ld-linux-x86-64.so,
# поэтому без nix-ld такие бинарники падают с «No such file or directory».
{ pkgs, ... }:

{
  programs.nix-ld = {
    enable = true;
    # Библиотеки, к которым обычно линкуются готовые бинарники. Список
    # пополнять, когда бинарник жалуется на отсутствующий .so — смотреть
    # реальные зависимости через `ldd ./binary | grep "not found"`.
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
