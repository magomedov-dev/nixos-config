# Общие настройки GNOME через dconf (то, что обычно крутят в «Параметрах»).
#
# Слои:
#   org/gnome/shell                    — Обзор: закреплённые и сетка приложений;
#   org/gnome/desktop/app-folders      — папки в сетке приложений (Office и т.п.);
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
{
  lib,
  ...
}:

let
  # Элемент раскладки сетки приложений: пара «имя → <{position: <i>}>».
  # name — .desktop-файл либо UUID папки приложений, созданной в UI.
  folder =
    name: position:
    lib.hm.gvariant.mkDictionaryEntry [
      (lib.hm.gvariant.mkString name)
      (lib.hm.gvariant.mkVariant (
        lib.hm.gvariant.mkDictionaryEntry [
          (lib.hm.gvariant.mkString "position")
          (lib.hm.gvariant.mkVariant (lib.hm.gvariant.mkInt32 position))
        ]
      ))
    ];

  # Тип одной пары — {sv}; строка сетки — массив таких пар.
  pairType = lib.hm.gvariant.type.dictionaryEntryOf [
    lib.hm.gvariant.type.string
    lib.hm.gvariant.type.variant
  ];
in
{
  dconf.settings = {
    # Обзор (Super): приложения.
    "org/gnome/shell" = {
      # Закреплённые на dash — ровно в том порядке, как в панели.
      # Редактировать проще из UI (правый клик по иконке → «Закрепить»),
      # dconf перезапишет это значение и будет правым; здесь — снимок
      # желаемого состояния. .desktop-имена можно подсмотреть через
      # `ls /run/current-system/sw/share/applications/`.
      favorite-apps = [
        "com.mitchellh.ghostty.desktop"
        "dev.zed.Zed.desktop"
        "zen.desktop"
        "google-chrome.desktop"
        "org.telegram.desktop.desktop"
        "AmneziaVPN.desktop"
        "obsidian.desktop"
        "org.gnome.Nautilus.desktop"
      ];

      # Раскладка сетки приложений (позиции ярлыков и папок).
      #
      # Тип ключа — aa{sv}: массив «строк» сетки, каждая строка — массив пар
      # (имя → <{'position': <i>}>). Имена — либо .desktop-файл, либо
      # сгенерированный UUID папки приложений (папки создаются в UI; их
      # содержимое GNOME хранит в том же ключе). Незаданные приложения
      # GNOME раскладывает сам после перечисленных.
      #
      # Значение собрано через lib.hm.gvariant (mkDictionaryEntry/mkVariant),
      # потому что dconf требует строгой типизации GVariant. Текущий снимок
      # перенесён из живого dconf: если раскладка меняется в UI, обновить
      # и здесь (`dconf read /org/gnome/shell/app-picker-layout`).
      app-picker-layout = [
        (lib.hm.gvariant.mkArray pairType [
          (folder "org.gnome.Settings.desktop" 0)
          (folder "org.gnome.Calendar.desktop" 1)
          (folder "org.gnome.clocks.desktop" 2)
          (folder "org.gnome.TextEditor.desktop" 3)
          (folder "nixos-manual.desktop" 4)
          (folder "org.gnome.Calculator.desktop" 5)
          (folder "bcc52181-191e-4c30-a6a6-28980f4dcded" 6) # Settings
          (folder "c2970445-7a5b-4972-b1b4-5b0766a90ccd" 7) # Tools
          (folder "Utilities" 8)
          (folder "System" 9)
          (folder "8ee19922-fbae-422b-b2fe-6a24aa3ded09" 10) # Office
        ])
      ];
    };

    # Папки в сетке приложений (Обзор → Программы).
    # folder-children — полный список папок: дефолтные System/Utilities/YaST/
    # Pardus плюс созданные в UI (по UUID). Содержимое созданных вручную папок
    # GNOME хранит здесь же: apps — .desktop-имена, name — заголовок.
    # Внимание: .desktop-имена LibreOffice в nixpkgs — без префикса
    # (startcenter.desktop, writer.desktop…), а не libreoffice-*.desktop.
    # UI-правки перезаписывают эти ключи — после перестроения папок обновлять
    # снапшот (`dconf dump /org/gnome/desktop/app-folders/`).
    "org/gnome/desktop/app-folders".folder-children = [
      "System"
      "Utilities"
      "YaST"
      "Pardus"
      "c2970445-7a5b-4972-b1b4-5b0766a90ccd" # Tools
      "bcc52181-191e-4c30-a6a6-28980f4dcded" # Settings
      "8ee19922-fbae-422b-b2fe-6a24aa3ded09" # Office
    ];

    "org/gnome/desktop/app-folders/folders/c2970445-7a5b-4972-b1b4-5b0766a90ccd" = {
      name = "Tools";
      translate = false;
      apps = [
        "vim.desktop"
        "nvim.desktop"
        "htop.desktop"
        "btop.desktop"
        "yazi.desktop"
      ];
    };

    "org/gnome/desktop/app-folders/folders/bcc52181-191e-4c30-a6a6-28980f4dcded" = {
      name = "Settings";
      translate = false;
      apps = [
        "org.gnome.Extensions.desktop"
        "com.mattjakeman.ExtensionManager.desktop"
        "org.gnome.tweaks.desktop"
      ];
    };

    # Офисные приложения LibreOffice (по порядку, как легло из UI).
    "org/gnome/desktop/app-folders/folders/8ee19922-fbae-422b-b2fe-6a24aa3ded09" = {
      name = "Office";
      translate = false;
      apps = [
        "base.desktop"
        "startcenter.desktop"
        "draw.desktop"
        "calc.desktop"
        "impress.desktop"
        "math.desktop"
        "writer.desktop"
      ];
    };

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
    # click-method = "fingers" — клик двумя пальцами даёт ПКМ, тремя — СКМ
    # в любом месте сенсорной панели (вместо поиска правого нижнего угла).
    "org/gnome/desktop/peripherals/touchpad" = {
      tap-to-click = true;
      natural-scroll = true;
      click-method = "fingers";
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

    # Ночной свет: активен круглосуточно, явный график 00:00–23:59.
    # Ключевая пара:
    #   enabled = true + automatic = false → расписание из from/to;
    #   from/to — часы от полуночи (тип d = double): 0.0 = 00:00,
    #   23 + 59.0 / 60.0 ≈ 23.983 = 23:59 (59 минут / 60; пробелы вокруг
    #   «/» обязательны — 59.0/60.0 Nix распарсит как путь).
    # График покрывает все сутки, т.е. фильтр работает всегда — в UI GNOME
    # так выглядит «ручной график на весь день». automatic = true означало
    # бы «по закату/рассвету» — не то, что нужно.
    # Температура 2700K — дефолт GNOME (тёплый, но ещё читаемый).
    # Литеры с точкой сериализуются в double сами (mkValue → mkDouble,
    # печатается с десятичной точкой); mkDouble явно не нужен.
    "org/gnome/settings-daemon/plugins/color" = {
      night-light-enabled = true;
      night-light-schedule-automatic = false;
      night-light-schedule-from = 0.0; # 00:00
      night-light-schedule-to = 23 + 59.0 / 60.0; # 23:59
      night-light-temperature = 2700;
    };
  };
}
