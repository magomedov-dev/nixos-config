# Docker.
#
# enableOnBoot=false — запуск демона по требованию через сокет (docker.socket).
# Демон не висит в памяти при старте системы и поднимается только при первом
# обращении (команде `docker`), экономя батарею и ресурсы ноутбука.
# liveRestore=true — контейнеры продолжают работать при перезапуске
# демона (в т.ч. при nixos-rebuild switch, который рестартует docker).
# autoPrune — ежедневная чистка висячих образов/контейнеров/томов.
{ ... }:

{
  virtualisation.docker = {
    enable = true;
    enableOnBoot = false;
    liveRestore = true;
    autoPrune = {
      enable = true;
      dates = "daily";
    };
  };
}
