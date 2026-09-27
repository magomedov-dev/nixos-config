# Docker.
#
# liveRestore=true — контейнеры продолжают работать при перезапуске
# демона (в т.ч. при nixos-rebuild switch, который рестартует docker).
# autoPrune — ежедневная чистка висячих образов/контейнеров/томов.
{ ... }:

{
  virtualisation.docker = {
    enable = true;
    liveRestore = true;
    autoPrune = {
      enable = true;
      dates = "daily";
    };
  };
}
