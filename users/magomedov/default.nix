# Home Manager config for user magomedov on host lucienne.
#
# Mirrors upstream home/magomedov/lucienne.nix: per-host git identity plus
# home-manager basics; shared modules come from modules/home (flake.nix).
{ ... }:

{
  home = {
    username = "magomedov";
    homeDirectory = "/home/magomedov";
    stateVersion = "26.05";
  };

  programs.git.settings.user = {
    name = "magomedov-dev";
    email = "magomedov.dev@proton.me";
  };

  # Аватар пользователя (GNOME Settings → Users, экран входа GDM).
  #
  # Аватары GNOME хранит НЕ в dconf, а через AccountsService:
  #   /var/lib/AccountsService/users/<name>  — keyfile с ссылкой Icon=…;
  #   /var/lib/AccountsService/icons/<name>  — сама картинка (PNG до 512px).
  # Писать туда может только root, поэтому dconf-путь невозможен. Схема
  # простая: кладём PNG в home и создаём симлинк ~/.face — AccountsService
  # и GDM подхватывают его, когда в keyfile нет своего Icon (то есть на
  # «свежей» машине; аватар, выставленный руками через «Параметры», живёт
  # в /var/lib/AccountsService и имеет приоритет — удалить его оттуда,
  # если хочется управлять аватаром отсюда).
  home.file.".face" = {
    source = ../../assets/avatar-magomedov.png;
    # PNG обязан быть читаем всем — GDM смотрит до входа пользователя.
  };
}
