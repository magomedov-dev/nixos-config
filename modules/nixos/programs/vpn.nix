# Клиент AmneziaVPN (GUI + привилегированный сервис туннелей).
#
# Что делает programs.amnezia-vpn.enable:
#   - ставит пакет в systemPackages;
#   - регистрирует D-Bus policy клиента (GUI общается с системным
#     помощником через D-Bus);
#   - включает services.resolved (systemd-resolved) — нужен клиенту для
#     управления DNS внутри туннеля; побочный эффект для всей системы;
#   - включает systemd-юнит AmneziaVPN на уровне multi-user.target и
#     добавляет ему в PATH gawk/iptables/procps/iproute2/sudo —
#     инструменты помощника для настройки маршрутов и файрвола.
#
# Название пакета в 26.05 — amnezia-vpn (не AmneziaVPN, это имя юнита).
{ ... }:

{
  programs.amnezia-vpn.enable = true;
}
