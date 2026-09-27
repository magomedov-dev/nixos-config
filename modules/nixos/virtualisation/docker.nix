# Docker.
{ ... }:

{
  virtualisation.docker = {
    enable = true;
    # liveRestore keeps containers running across daemon restarts
    liveRestore = true;
    autoPrune = {
      enable = true;
      dates = "daily";
    };
  };
}
