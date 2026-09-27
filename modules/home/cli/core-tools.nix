{ pkgs, ... }:

{
  home.packages = with pkgs; [
    ripgrep
    fd
    jq
    yq
    duf
    htop
    btop
    less
    lm_sensors
    curl
    wget

    rebuild-switch
  ];
}
