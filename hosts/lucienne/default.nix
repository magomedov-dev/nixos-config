# Хост lucienne — ноутбук HP 15s-eq2135ur.
#
# Здесь только специфичное для машины: hostname, учётка юзера, stateVersion.
# Всё переиспользуемое (boot, питание, аудио, сеть, ...) живёт в modules/nixos/;
# пользовательское окружение — в users/magomedov/ и modules/home/.
#
# Аргумент config не нужен: hardware-configuration.nix сам пробрасывает
# updateMicrocode (mkDefault), так что микрокод AMD включается без
# enableRedistributableFirmware-цепочки в этом файле.
{ pkgs, ... }:

{
  # Раскладка диска / модули ядра — в соседнем hardware-configuration.nix
  # (сгенерирован nixos-generate-config с реальной машины, руками не править;
  # при замене железа перегенерировать).
  imports = [
    ./hardware-configuration.nix
  ];

  # Имя хоста — единственное по-настоящему хост-специфичное значение.
  networking.hostName = "lucienne";

  # Учётная запись пользователя. home-manager выводит home.username /
  # home.homeDirectory из этой декларации — держать синхронно с
  # users/magomedov/default.nix.
  users.users.magomedov = {
    isNormalUser = true;
    description = "magomedov";
    # Fish как логин-шелл (иначе дефолт — bash, и ghostty/SSH-сессии
    # стартуют не в fish). Пакет добавится в environment.shells сам.
    shell = pkgs.fish;
    extraGroups = [
      "wheel" # sudo
      "networkmanager" # управление сетью без пароля (GUI/nmcli)
      "docker" # контейнеры без sudo
    ];
  };

  # Пин версии миграции. Менять при обновлении NixOS нельзя — только один
  # раз при переезде на новый релиз.
  system.stateVersion = "26.05";
}
