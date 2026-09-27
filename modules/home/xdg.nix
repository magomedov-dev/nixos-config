# Каталоги пользователя по спецификации XDG (xdg-user-dirs).
#
# Ровно то, что видно в Nautilus/GTK-диалогах как «Загрузки», «Изображения»
# и т.д., и что приложения используют через XDG_*_DIR (браузер кладёт
# загрузки в $XDG_DOWNLOAD_DIR, скриншоты GNOME — в $XDG_PICTURES_DIR).
#
# Схема каталогов (копия upstream-конфига):
#   ~/desktop               — рабочий стол Shell;
#   ~/projects              — код (нестандартный каталог, понимается
#                             home-manager'ом; rebuild-switch ищет flake в
#                             $XDG_PROJECTS_DIR/nixos-config);
#   ~/downloads             — загрузки;
#   ~/media/{musics,videos,pictures,documents} — медиа и документы сгруппированы
#                             в media/ — в корне home меньше шума.
#
# Нюансы:
#   - publicShare/templates = null: каталоги не создаются и в user-dirs.dirs
#     не попадают (GNOME показывает только непустые XDG-пути);
#   - createDirectories = true: home-manager сам mkdir -p все заданные
#     каталоги при активации;
#   - setSessionVariables = true: переменные XDG_*_DIR экспортируются в
#     сессию (через environment.d), а не только читаются из файла;
#   - ~/.config/user-dirs.conf с enabled=False (тоже создаётся HM):
#     запрещает xdg-user-dirs-update демона менять каталоги по своим
#     шаблонам локали — иначе при каждой сессии есть шанс получить
#     «Загрузки»/«Downloads»-переносы. Файл user-dirs.dirs остаётся
#     управляемым home-manager'ом (симлинк в store).
#
# Смена каталога здесь переносит только переменную: старые файлы нужно
# переносить руками.
{ config, ... }:

{
  xdg.userDirs = {
    enable = true;
    createDirectories = true;
    setSessionVariables = true;

    desktop = "${config.home.homeDirectory}/desktop";
    projects = "${config.home.homeDirectory}/projects";
    download = "${config.home.homeDirectory}/downloads";
    music = "${config.home.homeDirectory}/media/musics";
    videos = "${config.home.homeDirectory}/media/videos";
    pictures = "${config.home.homeDirectory}/media/pictures";
    documents = "${config.home.homeDirectory}/media/documents";

    publicShare = null;
    templates = null;
  };
}
