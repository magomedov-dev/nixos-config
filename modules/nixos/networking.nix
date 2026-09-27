# Сеть.
#
# NetworkManager — управление соединениями (GUI «Параметры»/nmcli в GNOME).
# Wi-Fi бэкенд — iwd вместо wpa_supplicant: легче и лучше роуминг. Модуль NM
# сам включает networking.wireless.iwd.enable, когда backend = "iwd", так что
# строка ниже избыточна — оставлена явно как фиксация решения.
#
# Файрвол: наружу ничего не открыто. sshd в системе не включён (нигде нет
# services.openssh.enable), поэтому порт 22 держать открытым не под что.
# Понадобится удалённый доступ — добавить services.openssh.enable = true
# и allowedTCPPorts = [ 22 ] сюда же.
{ ... }:

{
  networking.networkmanager = {
    enable = true;
    wifi.backend = "iwd";
    wifi.powersave = true;
  };

  networking.wireless.iwd.enable = true;

  networking.firewall.enable = true;
}
