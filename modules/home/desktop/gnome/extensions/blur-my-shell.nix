# Blur my Shell — размытие/прозрачность для панели, Обзора и дашборда.
#
# Текущая конфигурация — фактически дефолтная (подобрана в UI расширения и
# перенесена из dconf): все зоны используют стандартный пайплайн
# pipeline_default, для дока — его вариант pipeline_default_rounded
# (скругление под док). Единственная осознанная кастомизация —
# panel.override-background-dynamically: панель берёт цвет под обоями
# динамически, а не статично (с тёмной темой и сменными обоями выглядит
# аккуратнее).
#
# settings-version = 2 — версия формата настроек, расширение мигрирует
# значения между версиями; писать обязательно, иначе при следующем запуске
# расширение посчитает конфигурацию устаревшей и перепишет её.
#
# Значения pipeline должны существовать среди пайплайнов расширения
# (pipeline_default / pipeline_default_rounded / pipeline_default_equivalent
# или пользовательские из UI) — несуществующее имя молча заменяется на
# pipeline_default.
#
# Эффекты применяются при старте сессии — после rebuild-switch может
# понадобиться перелогин.
#
# ВАЖНО: пакет расширения здесь ОБЯЗАТЕЛЕН (home.packages ниже) — регистрация
# в extensions/default.nix (enabled-extensions) сама пакет не ставит. Была
# грабля: строка home.packages потерялась при правке файла — extension-list
# знала UUID, но файлов расширения в профиле не было, и после перезапуска
# сессии blur пропадал («Extension doesn't exist» в gnome-extensions info).
{ pkgs, ... }:

{
  home.packages = with pkgs.gnomeExtensions; [ blur-my-shell ];

  dconf.settings = {
    "org/gnome/shell/extensions/blur-my-shell" = {
      settings-version = 2;
    };

    "org/gnome/shell/extensions/blur-my-shell/panel" = {
      pipeline = "pipeline_default";
      override-background-dynamically = true; # динамический фон панели
    };

    "org/gnome/shell/extensions/blur-my-shell/overview" = {
      pipeline = "pipeline_default";
    };

    "org/gnome/shell/extensions/blur-my-shell/applications" = {
      pipeline = "pipeline_default";
    };

    "org/gnome/shell/extensions/blur-my-shell/dash-to-dock" = {
      pipeline = "pipeline_default_rounded"; # скруглённое размытие под док
    };

    "org/gnome/shell/extensions/blur-my-shell/lockscreen" = {
      pipeline = "pipeline_default";
    };

    "org/gnome/shell/extensions/blur-my-shell/screenshot" = {
      pipeline = "pipeline_default";
    };

    "org/gnome/shell/extensions/blur-my-shell/coverflow-alt-tab" = {
      pipeline = "pipeline_default";
    };
  };
}
