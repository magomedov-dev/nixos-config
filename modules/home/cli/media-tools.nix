{ pkgs, ... }:

{
  home.packages = with pkgs; [
    ffmpeg
    ffmpegthumbnailer
    imagemagick
    chafa
    resvg
    mediainfo
    poppler-utils
    yt-dlp
    _7zz
  ];
}
