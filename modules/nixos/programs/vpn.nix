# Клиент AmneziaVPN (GUI + привилегированный сервис туннелей).
#
# Что делает programs.amnezia-vpn.enable:
#   - ставит пакет в systemPackages;
#   - регистрирует D-Bus policy клиента (GUI общается с системным
#     помощником через D-Bus);
#   - включает services.resolved (systemd-resolved) — нужен клиенту для
#     управления DNS внутри туннеля; побочный эффект для всей системы;
#   - включает systemd-юнит AmneziaVPN на уровне multi-user.target.
#
# Пакет amnezia-vpn берётся из nixpkgs-unstable (см. flake.nix): 5.x несёт
# движок AmneziaWG 3.1. Версия 4.8.15.4 из nixos-26.05 собрана со старым
# amneziawg-go 0.2.x, который не понимает параметры 3.1 (HeaderProtectionKey,
# I1, S3/S4, DisableCookies, RandomTrailers) — туннель поднимается, но
# рукопожатие не проходит.
#
# gawk/iptables нужны помощнику для настройки DNS и файрвола; в модуле
# nixos-26.05 их нет в PATH сервиса, поэтому добавляем здесь.
{ pkgs, ... }:

{
  programs.amnezia-vpn.enable = true;

  systemd.services."AmneziaVPN".path = [
    pkgs.gawk
    pkgs.iptables
  ];
}
