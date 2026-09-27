# Общие настройки GNOME через dconf (то, что обычно крутят в «Параметрах»).
#
# Слои:
#   org/gnome/desktop/interface        — внешний вид и формат времени;
#   org/gnome/desktop/wm/preferences   — оконный менеджер (кнопки заголовка);
#   org/gnome/mutter                   — поведение композитора;
#   org/gnome/desktop/peripherals      — устройства (тачпад);
#   org/gnome/settings-daemon/plugins  — системные демоны (питание, цвет).
#
# Важная деталь: настроенное здесь перекрывается расширениями Shell.
# just-perfection (modules/home/desktop/gnome/extensions/) управляет
# элементами интерфейса на уровне Shell и часть настроек «Параметров»
# фактически игнорирует — при «не применяющихся» значениях смотреть туда.
#
# Применение: dconf-значения попадают в систему после rebuild-switch;
# большая часть читается приложениями на лету, но элементы Shell/сессии
# могут требовать перелогина.
{ ... }:

{
  dconf.settings = {
    # Внешний вид и часы.
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark"; # тёмная тема (к ней же — тёмные обои в wallpaper.nix)
      clock-format = "24h";
      clock-show-weekday = true; # день недели в часах
      show-battery-percentage = true; # % заряда у значка батареи (ноутбук)
      enable-hot-corners = false; # левый верхний угол не дёргает Обзор
    };

    # Кнопки в заголовке окна: слева «меню приложения», справа — все три.
    # Дефолт GNOME прячет minimize/maximize — возвращаем привычные кнопки.
    "org/gnome/desktop/wm/preferences" = {
      button-layout = "appmenu:minimize,maximize,close";
    };

    # Поведение композитора.
    "org/gnome/mutter" = {
      edge-tiling = true; # прилипание окон к краям/углам при перетаскивании
      dynamic-workspaces = true; # рабочие столы создаются/удаляются сами
    };

    # Тачпад: тап вместо клика, «натуральный» скролл (как на телефоне).
    "org/gnome/desktop/peripherals/touchpad" = {
      tap-to-click = true;
      natural-scroll = true;
    };

    # Питание: при неактивности 15 минут — suspend и от батареи, и от сети
    # (это дефолт GNOME, значения зафиксированы явно).
    # Не путать с управлением профилями питания: им заведует
    # power-profiles-daemon (modules/nixos/power-management.nix), а эти
    # ключи — только про то, что делать с машиной при простое.
    "org/gnome/settings-daemon/plugins/power" = {
      sleep-inactive-battery-type = "suspend";
      sleep-inactive-ac-type = "suspend";
    };

    # Ночной свет: всегда, без графика. Ключевая пара:
    #   enabled = true + automatic = false → фильтр активен круглосуточно;
    #   from/to (график) при этом игнорируются, их можно не задавать.
    # automatic = true означало бы «по закату/рассвету» — не то, что нужно.
    # Температура 2700K — дефолт GNOME (тёплый, но ещё читаемый).
    "org/gnome/settings-daemon/plugins/color" = {
      night-light-enabled = true;
      night-light-schedule-automatic = false;
      night-light-temperature = 2700;
    };
  };
}
