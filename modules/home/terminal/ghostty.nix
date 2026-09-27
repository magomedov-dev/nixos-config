# Терминал Ghostty — максимально полный закомментированный конфиг.
#
# Тема: "Anthropic Dark" (кастомная, файл генерируется ниже из
# modules/home/theme/anthropic-dark.nix — единый источник цветов для
# терминала и fish).
# Полный справочник опций: https://ghostty.org/docs/config/reference
# Здесь собраны ВСЕ опции, актуальные для Linux/GTK (v1.3.1); macOS-only
# собраны отдельным блоком в конце. Раскомментируйте то, что нужно.
#
# Шрифты (ставятся системно, см. modules/nixos/fonts.nix):
#   - JetBrainsMono Nerd Font  (иконки + код, основной шрифт терминала)
#   - Noto Sans / Serif        (пропорциональный текст)
#   - Noto Sans Mono CJK JP    (фолбэк для японского/китайского/корейского)
#   - Noto Color Emoji         (фолбэк для эмодзи)
#
# ВАЖНО: home-manager пишет `settings` построчно в формате «ключ = значение»,
# и ghostty валидирует результат при каждой пересборке — опечатка в любом
# ключе или значении сломает сборку. Пустой список [] = ключ не пишется в файл.
{ lib, pkgs, ... }:

let
  # Единая тема (см. файл — править цвета только там):
  theme = import ../theme/anthropic-dark.nix;
  ansi = with theme; [
    black red green yellow blue magenta cyan white
    brightBlack brightRed brightGreen brightYellow brightBlue brightMagenta brightCyan brightWhite
  ];
  # Название темы (файл генерируется ниже через programs.ghostty.themes)
  themeName = "AnthropicDark";
in
{
  # Кастомная тема: HM пишет её в ~/.config/ghostty/themes/AnthropicDark,
  # а `theme = "AnthropicDark"` ниже подключает. Хотите встроенную тему —
  # замените на имя из `ghostty +list-themes`.
  programs.ghostty.themes.${themeName} = {
    palette = lib.imap1 (i: c: "${toString (i - 1)}=${c}") ansi;
    background = lib.removePrefix "#" theme.background;
    foreground = lib.removePrefix "#" theme.foreground;
    cursor-color = lib.removePrefix "#" theme.cursorColor; # акцент — терракот
    cursor-text = lib.removePrefix "#" theme.cursorText;
    selection-background = lib.removePrefix "#" theme.selectionBackground;
    selection-foreground = lib.removePrefix "#" theme.selectionForeground;
  };

  programs.ghostty = {
    enable = true;
    package = pkgs.ghostty;
    clearDefaultKeybinds = true;
    enableFishIntegration = true;

    settings = {
      # ==================================================================
      # Тема / цвета
      # ==================================================================
      # Название темы: файл из ~/.config/ghostty/themes/ (наш кастом —
      # "AnthropicDark", генерируется из modules/home/theme/anthropic-dark.nix)
      # или встроенная из `ghostty +list-themes` (или путь к файлу, или
      # "light:Имя,dark:Имя" для светлой/тёмной темы системы).
      # Цвета background/foreground/palette ниже перекрывают тему —
      # сейчас не заданы, вся палитра живёт в файле темы.
      theme = themeName;

      # Цвета, заданные ниже, перекрывают тему. Формат: hex (#RRGGBB или
      # RRGGBB) или именованный X11-цвет. Эталонные Anthropic Dark
      # (modules/home/theme/anthropic-dark.nix):
      # background = "#1f1e1d";
      # foreground = "#e8e6e3";

      # Палитра на 256 цветов, формат "N=ЦВЕТ" (обычно хватает 0–15,
      # остальные генерируются из базовых 16). Эталонные Anthropic Dark:
      # palette = [
      #   "0=#2b2926"  "1=#cc7b6a"  "2=#8aa672"  "3=#d6a35c"
      #   "4=#7d9bb8"  "5=#c58ec3"  "6=#82aeab"  "7=#b8b4b0"
      #   "8=#6e6a66"  "9=#d97757"  "10=#a4c48c" "11=#e8b978"
      #   "12=#96b8d6" "13=#d8a8d6" "14=#9cc8c4" "15=#e8e6e3"
      # ];
      # Генерировать индексы 16–255 из базовых 16 (по умолчанию false —
      # legacy-программы рассчитывают на стандартную палитру xterm):
      # palette-generate = true;
      # Инвертировать порядок сгенерированных цветов (для light/dark):
      # palette-harmonious = true;

      # Цвета выделения. Без них — инверсия фона/текста. Спец-значения:
      # "cell-foreground", "cell-background". Эталонные Anthropic Dark:
      # selection-foreground = "#e8e6e3";
      # selection-background = "#3d322c";
      # Очищать выделение при наборе текста (по умолчанию true):
      # selection-clear-on-typing = true;
      # Очищать выделение после копирования (по умолчанию false):
      # selection-clear-on-copy = true;
      # Символы-границы слов при выделении двойным кликом:
      # selection-word-chars = " \t'\"│`|:;,()[]{}<>$";

      # Курсор: цвет (или "cell-foreground"/"cell-background"), прозрачность
      # 0..1, стиль и мигание. Эталонные Anthropic Dark (курсор — акцент):
      # cursor-color = "#d97757";
      # cursor-opacity = 1.0;
      # cursor-text = "#1f1e1d";
      cursor-style = "block"; # block | bar | underline | block_hollow
      # cursor-style-blink = true;      # true | false; не задано = DEC-режим 12
      # Переходить в позицию клика по промпту (нужна shell-интеграция; fish 4
      # поддерживает нативно). По умолчанию true.
      # cursor-click-to-move = true;

      # Цвета поиска (дефолт: чёрный на золотом / персиковом):
      # search-foreground = "#1f1e1d";
      # search-background = "#d6a35c";
      # search-selected-foreground = "#1f1e1d";
      # search-selected-background = "#d97757";

      # Минимальный контраст текст/фон по WCAG (1..21). 1 = не проверять,
      # 1.1 = защита от невидимого текста, 3+ = всегда читаемо:
      # minimum-contrast = 1.1;

      # Цвет жирного текста: hex-цвет или "bright" (яркая палитра):
      # bold-color = "bright";
      # Прозрачность приглушённого (faint) текста, 0..1:
      # faint-opacity = 1.0;

      # ==================================================================
      # Прозрачность / размытие / фон
      # ==================================================================
      # 1.0 — непрозрачно; 0.92 — лёгкая прозрачность.
      background-opacity = 1;
      # Применять прозрачность и к ячейкам с явным фоном (иначе Neovim/tmux
      # «перекрывают» прозрачность своим фоном):
      # background-opacity-cells = true;
      # Размытие фона при прозрачности: true (интенсивность 20), false или
      # число. На GNOME НЕ поддерживается (только KDE Plasma) — не включать.
      # background-blur = true;

      # Фоновая картинка (PNG/JPEG; дублируется в VRAM на каждый терминал!):
      # background-image = "~/pictures/wall.png";
      # background-image-opacity = 1.0;   # относительно background-opacity
      # background-image-position = "center"; # 9 позиций: top-left...bottom-right
      # background-image-fit = "contain";     # contain | cover | stretch | none
      # background-image-repeat = false;

      # Смешивание цветов (alpha blending): native | linear | linear-corrected
      # (дефолт на Linux — linear-corrected):
      # alpha-blending = "linear-corrected";

      # ==================================================================
      # Шрифт: семейство
      # ==================================================================
      # `ghostty +list-fonts` печатает допустимые значения. Повторением
      # `font-family = "..."` задаются фолбэки: "Noto Sans Mono CJK JP",
      # "Noto Color Emoji" — необязательно, ghostty сам находит их через
      # fontconfig (modules/nixos/fonts.nix).
      font-family = "JetBrainsMono Nerd Font";

      # Явные семейства для стилей. Закомментированы намеренно: если не
      # задано, ghostty ищет стиль внутри `font-family` (у JetBrains Mono
      # есть все четыре стиля) и падает к обычному начертанию только при
      # отсутствии:
      # font-family-bold = "JetBrainsMono Nerd Font";
      # font-family-italic = "JetBrainsMono Nerd Font";
      # font-family-bold-italic = "JetBrainsMono Nerd Font";

      # ==================================================================
      # Шрифт: стили (именованные начертания внутри семейства)
      # ==================================================================
      # Значения — названия стилей от самого шрифта: "Regular", "Thin",
      # "ExtraLight", "Light", "Medium", "SemiBold", "Bold", "ExtraBold",
      # либо false — выключить стиль полностью (рисуется обычный).
      # ("Medium" читается приятнее на некоторых экранах.)
      font-style = "Regular";
      font-style-bold = "Bold";
      font-style-italic = "Italic";
      font-style-bold-italic = "Bold Italic";

      # Разрешить подделку отсутствующих стилей (болд обводкой, курсив
      # наклоном). true/false или выборочно: "no-bold,no-italic":
      font-synthetic-style = true;

      # ==================================================================
      # Шрифт: фичи (OpenType)
      # ==================================================================
      # Синтаксис: "+feat"/"feat" — включить, "-feat" — выключить,
      # "feat=2" — задать значение. У JetBrains Mono лигатуры кода (`calt`)
      # включены по умолчанию. Пример: [ "-calt" "zero" ] — без лигатур,
      # перечёркнутый ноль. Полный набор: fontdrop.info
      font-feature = [ ];

      # ==================================================================
      # Шрифт: размер
      # ==================================================================
      # Пункты; дробные допустимы (13.5). На Linux/GTK сверху применяется
      # масштаб GNOME (экран + «крупный текст»).
      font-size = 14;

      # ==================================================================
      # Шрифт: оси вариативного шрифта (variable font)
      # ==================================================================
      # Только для VF-шрифтов, формат "id=value" (оси: wght, slnt, ital,
      # opsz, wdth, GRAD). JetBrains Mono Nerd Font — статические
      # начертания, это no-op; шаблон на случай переезда на VF:
      # font-variation = "wght=400";
      # font-variation-bold = "wght=700";
      # font-variation-italic = "slnt=-8,wght=400";
      # font-variation-bold-italic = "slnt=-8,wght=700";

      # ==================================================================
      # Шрифт: маппинг кодпоинтов (принудительный шрифт для символов)
      # ==================================================================
      # Формат: "U+ABCD-U+DEFG,U+1234=Font Name". Примеры:
      #   [ "U+2500-U+257F=Noto Sans Mono CJK JP" ]   — псевдографика через CJK
      #   [ "U+1F300-U+1F9FF=Noto Color Emoji" ]      — эмодзи из шрифта
      font-codepoint-map = [ ];

      # Маппинг кодпоинтов в буфере обмена — НЕ про шрифт: подмена символов
      # при копировании ("U+2500=U+002D" ─→ -, "U+03A3=SUM" Σ→SUM).
      clipboard-codepoint-map = [ ];

      # ==================================================================
      # Шрифт: шейпинг и метрики
      # ==================================================================
      # Где разбивать шейпинг-прогоны: "cursor" (дефолт) расклеивает
      # лигатуры под курсором; "no-cursor" — лигатуры остаются склеенными.
      font-shaping-break = "cursor";

      # Тюнинг метрик: целое (+1/-1) или процент ("20%", "-15%"). Осторожно:
      # валидации почти нет, экстремальные значения ломают отрисовку.
      # Увеличить — сдвигает ВНИЗ, уменьшить — ВВЕРХ (кроме baseline: наоборот).
      # adjust-cell-width = 0;             # ширина ячейки
      # adjust-cell-height = 0;            # высота ячейки (шрифт центрируется)
      # adjust-font-baseline = 0;          # базовая линия текста
      # adjust-underline-position = 0;     # позиция подчёркивания
      # adjust-underline-thickness = 0;    # толщина подчёркивания
      # adjust-strikethrough-position = 0; # позиция зачёркивания
      # adjust-strikethrough-thickness = 0;
      # adjust-overline-position = 0;      # позиция надчёркивания
      # adjust-overline-thickness = 0;
      # adjust-cursor-thickness = 0;       # толщина bar/полого курсора
      # adjust-cursor-height = 0;          # высота курсора
      # adjust-box-thickness = 0;          # толщина псевдографики
      # adjust-icon-height = 0;            # высота nerd-иконок (1.2.0)

      # Метод ширины графем: "unicode" (дефолт, корректно, но может
      # рассинхронизировать курсор со старыми программами) | "legacy"
      # (wcswidth, макс. совместимость):
      # grapheme-width-method = "unicode";

      # Флаги FreeType (только Linux). Формат: "hinting,light" или "no-hinting".
      # Дефолт: hinting, autohint, light. Доступно: hinting, force-autohint,
      # monochrome, autohint, light.
      # freetype-load-flags = "hinting,autohint,light";

      # ==================================================================
      # Мышь
      # ==================================================================
      # Прятать курсор мыши при наборе текста:
      mouse-hide-while-typing = true;
      # Прокрутка к низу: "keystroke" (клавиша → вниз), "output" (вывод →
      # вниз). Дефолт "keystroke,no-output". Пример: "keystroke,output":
      # scroll-to-bottom = "keystroke";
      # Отправлять ли Shift в мышиный протокол (иначе Shift = расширение
      # выделения): true | false | always | never:
      # mouse-shift-capture = false;
      # Разрешить программам перехватывать мышь (false = мышь всегда ваша):
      # mouse-reporting = true;
      # Множитель прокрутки колесом: число или "precision:0.1,discrete:3"
      # (дефолт: 3 для колеса, 1 для тачпада):
      # mouse-scroll-multiplier = 3;
      # Фокус следует за мышью между сплитами (в пределах окна):
      # focus-follows-mouse = true;
      # Действие правого клика: context-menu | paste | copy | copy-or-paste |
      # ignore:
      # right-click-action = "context-menu";
      # Интервал двойного клика, мс (дефолт 500):
      # click-repeat-interval = 500;
      # Копировать выделение автоматически: true | false | clipboard
      # (и в selection, и в системный буфер; дефолт true на Linux):
      # copy-on-select = true;

      # ==================================================================
      # Скроллбэк и скроллбар
      # ==================================================================
      # Размер скроллбэка в байтах (на каждый терминал, в памяти, ленивая
      # аллокация). Дефолт 10 000 000:
      # scrollback-limit = 100000000;
      # Скроллбар: system (дефолт) | never:
      # scrollbar = "never";

      # ==================================================================
      # Ссылки
      # ==================================================================
      # Распознавание URL (открытие по Ctrl+клик):
      # link-url = true;
      # Превью ссылок: true | false | osc8 (только для OSC8-гиперссылок):
      # link-previews = false;

      # ==================================================================
      # Буфер обмена
      # ==================================================================
      # Доступ программ к буферу через OSC 52 (ask | allow | deny):
      # clipboard-read = "ask";
      # clipboard-write = "allow";
      # Обрезать хвостовые пробелы при копировании:
      clipboard-trim-trailing-spaces = true;
      # Подтверждение вставки «опасного» текста (с переводами строк):
      clipboard-paste-protection = true;
      # Bracketed-paste считать безопасным (дефолт true):
      # clipboard-paste-bracketed-safe = true;

      # ==================================================================
      # Команда / shell-интеграция
      # ==================================================================
      # Команда для новых терминалов (не задано = $SHELL). Можно с аргументами
      # ("fish --login"), префиксы "direct:"/"shell:". Задана явно, чтобы не
      # зависеть от $SHELL; логин-шелл пользователя — тоже fish
      # (hosts/lucienne/default.nix):
      command = "fish";
      # Команда только для первого окна при запуске:
      # initial-command = "fish";
      # Рабочая директория: абсолютный путь, "~/", "home" или "inherit":
      # working-directory = "home";
      # Новые окна/табы/сплиты наследуют директорию предыдущих (дефолт true):
      # window-inherit-working-directory = true;
      # tab-inherit-working-directory = true;
      # split-inherit-working-directory = true;
      # Наследовать размер шрифта новым окнам/табам (дефолт true):
      # window-inherit-font-size = true;

      # Автовстройка shell-интеграции: none | detect | bash | elvish | fish |
      # nushell | zsh:
      shell-integration = "fish";
      # Фичи интеграции (дефолт: все включены): cursor, sudo, title, ssh-env,
      # ssh-terminfo, path. Отключение — "no-cursor,no-title":
      # shell-integration-features = "cursor,sudo,title";

      # ==================================================================
      # Уведомления о завершении команд (1.3.0, нужна shell-интеграция)
      # ==================================================================
      # Когда слать: never | unfocused | always:
      # notify-on-command-finish = "unfocused";
      # Чем: bell (дефолт вкл) | notify (вкл. через "no-bell,notify"):
      # notify-on-command-finish-action = "no-bell,notify";
      # Минимальное время работы команды до уведомления (дефолт 5s):
      # notify-on-command-finish-after = "5s";

      # ==================================================================
      # Окно: рамки, отступы, размеры
      # ==================================================================
      # Отступы в пунктах; парой "8,4" можно задать разные стороны.
      window-padding-x = 8;
      window-padding-y = 8;
      # Распределять остаток места (не кратный ячейке) по всем сторонам:
      window-padding-balance = true;
      # Цвет зоны отступа: background | extend | extend-always:
      # window-padding-color = "background";

      # Декорации окна: none | auto | client | server (true=auto, false=none).
      # "auto" — самый «родной» вид под GNOME/Wayland:
      window-decoration = "auto";

      # Начальный размер окна в ячейках сетки (нужны ОБА значения):
      # window-width = 120;
      # window-height = 35;
      # Открыть новое окно развернутым:
      # maximize = false;
      # Полный экран: false | true (non-native* — только macOS):
      # fullscreen = false;
      # Создавать ли стартовое окно (false = только быстрый терминал):
      # initial-window = true;

      # Шрифт заголовков окон/табов (любой, не обязательно моно):
      # window-title-font-family = "Noto Sans";
      # Подзаголовок окна (только GTK): false | working-directory:
      # window-subtitle = "working-directory";
      # Тема оформления окна: auto | system | light | dark | ghostty
      # ("ghostty" — цвета из конфига, только Linux):
      # window-theme = "ghostty";
      # Цвета титлбара (только GTK, требуют window-theme = "ghostty"):
      # window-titlebar-background = "#1f1e1d";
      # window-titlebar-foreground = "#e8e6e3";

      # Позиция новых табов: current | end:
      # window-new-tab-position = "current";
      # Показ панели табов (только GTK): always | auto | never:
      # window-show-tab-bar = "auto";

      # Оверлей при изменении размера: always | never | after-first:
      # resize-overlay = "after-first";
      # resize-overlay-position = "center";  # 9 позиций
      # resize-overlay-duration = "750ms";

      # NOTE: window-save-state — только macOS, на Linux не работает,
      # поэтому закомментировано (в старом конфиге был "always"):
      # window-save-state = "always";

      # ==================================================================
      # GTK-специфика
      # ==================================================================
      # Полный GTK-титлбар вместо простого титлбара WM:
      gtk-titlebar = false;
      # Положение панели табов: top | bottom | hidden:
      # gtk-tabs-location = "top";
      # Прятать титлбар у развернутого окна (GTK):
      # gtk-titlebar-hide-when-maximized = false;
      # Стиль верхней/нижней панелей: flat | raised | raised-border:
      # gtk-toolbar-style = "flat";
      # Стиль титлбара: native | tabs (tabs экономит место по вертикали):
      # gtk-titlebar-style = "native";
      # Широкие табы в стиле GNOME (true) или по содержимому (false):
      # gtk-wide-tabs = true;
      # Свои CSS-файлы (твики UI; отладка: GTK_DEBUG=interactive ghostty):
      # gtk-custom-css = [ "~/.config/ghostty/gtk.css" ];
      # Один процесс на все окна: true | false | detect (дефолт):
      # gtk-single-instance = "detect";
      # Имя класса X11 WM_CLASS / Wayland app-id / DBus-имя (менять опасно —
      # ломает .desktop, DBus-активацию и systemd-сервис):
      # class = "com.mitchellh.ghostty";
      # Имя инстанса X11 (только X11):
      # x11-instance-name = "ghostty";

      # ==================================================================
      # Быстрый терминал (выпадающий; бинд: keybind = "...=toggle_quick_terminal")
      # ==================================================================
      # Позиция: top | bottom | left | right | center:
      # quick-terminal-position = "top";
      # Размер: "25%" или "300px", пара через запятую "50%,500px":
      # quick-terminal-size = "25%";
      # Слой окна (только Wayland): overlay | top | bottom | background:
      # gtk-quick-terminal-layer = "overlay";
      # Namespace для композитора/скриптов (Wayland):
      # gtk-quick-terminal-namespace = "ghostty-quick";
      # Кем получать ввод (Wayland): none | on-demand | exclusive:
      # quick-terminal-keyboard-interactivity = "on-demand";
      # Прятать при потере фокуса (дефолт false на Linux):
      # quick-terminal-autohide = true;

      # ==================================================================
      # Безопасность и протоколы
      # ==================================================================
      # Отвечать на CSI 21 t (запрос заголовка) — дыра в безопасности:
      # title-report = false;
      # Лимит памяти под картинки (kitty-протокол), байт; 0 = выключить
      # протокол. Дефолт 320MB:
      # image-storage-limit = 320000000;
      # Формат ответа на OSC 4/10/11: none | 8-bit | 16-bit:
      # osc-color-report-format = "16-bit";
      # Разрешить режим KAM (ANSI 2, блокировка клавиатуры) — не включать:
      # vt-kam-allowed = false;
      # Десктоп-уведомления из приложений (OSC 9/777):
      # desktop-notifications = true;
      # Прогресс-бары через ConEmu OSC 9;4:
      # progress-style = true;
      # Ответ на ENQ (0x05) от запущенной программы:
      # enquiry-response = "";
      # Бэкенд асинхронного IO (только Linux): auto | epoll | io_uring
      # (смена требует полного перезапуска):
      # async-backend = "auto";
      # TERM (не трогать: xterm-префикс включает modifyOtherKeys в vim):
      # term = "xterm-ghostty";

      # ==================================================================
      # Изоляция процессов (Linux + systemd)
      # ==================================================================
      # Каждый таб/сплит/окно в transient systemd scope: never | always |
      # single-instance (дефолт; медленнее старт на ~100мс, но OOM-килл
      # падает на конкретный процесс, а не на весь ghostty):
      # linux-cgroup = "single-instance";
      # Мягкий лимит памяти на процесс (MemoryHigh), байт:
      # linux-cgroup-memory-limit = 4294967296;
      # Жёсткий лимит числа процессов (TasksMax):
      # linux-cgroup-processes-limit = 512;
      # Падать ли при ошибке создания cgroup (false = игнорировать):
      # linux-cgroup-hard-fail = false;

      # ==================================================================
      # Звонок (bell)
      # ==================================================================
      # Фичи: system, attention (дефолт вкл), title (дефолт вкл), border,
      # audio (только macOS). Пример: "no-title,border":
      # bell-features = "attention,title";
      # Свой звук (macOS/GTK) и громкость 0.0..1.0 (дефолт 0.5):
      # bell-audio-path = "~/sounds/bell.ogg";
      # bell-audio-volume = 0.5;

      # ==================================================================
      # Внутренние уведомления ghostty (тосты, GTK)
      # ==================================================================
      # clipboard-copy и config-reload (дефолт оба true). Отключить:
      # "no-clipboard-copy" или false — всё:
      # app-notifications = "no-clipboard-copy";

      # ==================================================================
      # Шейдеры (GLSL, совместимо с Shadertoy; кривой шейдер = чёрный экран)
      # ==================================================================
      # custom-shader = [ "~/.config/ghostty/shaders/cursor_smear.glsl" ];
      # Анимация шейдера: true | false | always:
      # custom-shader-animation = true;

      # ==================================================================
      # Поведение при закрытии / выходе
      # ==================================================================
      # Подтверждать закрытие: true | false | always:
      confirm-close-surface = false;
      # Выходить после закрытия последнего окна (дефолт true на Linux):
      # quit-after-last-window-closed = true;
      # Задержка перед выходом (мин. 1s, только Linux):
      # quit-after-last-window-closed-delay = "5s";

      # ==================================================================
      # Переменные окружения и ввод
      # ==================================================================
      # env-переменные для запускаемых команд, формат "KEY=VALUE":
      # env = [ "EDITOR=nvim" "COLORTERM=truecolor" ];
      # Данные, отправляемые в PTY при старте ("raw:текст" или "path:файл"):
      # input = "raw:echo hi\\n";
      # Ждать нажатия клавиши после выхода команды (для скриптов):
      # wait-after-command = false;
      # Порог «ненормального» выхода в мс (ошибка при слишком быстром
      # падении):
      # abnormal-command-exit-runtime = 250;

      # ==================================================================
      # Командная палитра
      # ==================================================================
      # Свои записи: "title:Имя,description:Описание,action:Действие".
      # Пример: [ "title:Reset Font Style,action:csi:0m" ]
      command-palette-entry = [ ];

      # ==================================================================
      # Прочее
      # ==================================================================
      # Язык интерфейса. Смена требует полного перезапуска.
      language = "ru";
      # Доп. конфиг-файлы ("?"-префикс = не ругаться, если файла нет):
      # config-file = [ "~/.config/ghostty/extra.conf" ];

      # ------------------------------------------------------------------
      # macOS-only — НЕ РАБОТАЮТ на Linux, оставлено для справки
      # ------------------------------------------------------------------
      # macos-non-native-fullscreen = "false";  # true|false|visible-menu|padded-notch
      # macos-window-buttons = "visible";       # visible|hidden
      # macos-titlebar-style = "transparent";   # native|transparent|tabs|hidden
      # macos-titlebar-proxy-icon = "visible";
      # macos-dock-drop-behavior = "new-tab";   # new-tab|new-window
      # macos-option-as-alt = "false";          # true|false|left|right
      # macos-window-shadow = true;
      # macos-hidden = "never";                 # never|always
      # macos-auto-secure-input = true;
      # macos-secure-input-indication = true;
      # macos-applescript = true;
      # macos-icon = "official";                # official|blueprint|...|custom|custom-style
      # macos-shortcuts = "ask";                # ask|allow|deny
      # window-colorspace = "srgb";             # srgb|display-p3
      # window-vsync = true;                    # только macOS
      # window-step-resize = true;              # только macOS
      # window-position-x = 0;                  # только macOS (нужны оба + y)
      # window-position-y = 0;
      # font-thicken = true;                    # только macOS
      # font-thicken-strength = 0;              # 0..255, только macOS
      # undo-timeout = "5s";                    # undo только на macOS
      # auto-update = "check";                  # off|check|download, только macOS
      # auto-update-channel = "stable";         # stable|tip, только macOS
      # quick-terminal-screen = "main";         # main|mouse|macos-menu-bar
      # quick-terminal-animation-duration = 0.2;
      # quick-terminal-space-behavior = "move"; # move|remain

      # ------------------------------------------------------------------
      # Бинды. clearDefaultKeybinds = true стирает ВСЕ дефолты, поэтому
      # ниже — полный набор (за основу взяты дефолты ghostty 1.3.1/GTK,
      # список всех 85 действий: `ghostty +list-actions`, все дефолты:
      # `ghostty +list-keybinds`).
      # ------------------------------------------------------------------
      # Синтаксис: "МОДИФИКАТОРЫ+КЛАВИША=ДЕЙСТВИЕ:ПАРАМЕТР"
      #   модификаторы: shift|ctrl|alt|super (алиасы: control, opt, cmd)
      #   последовательности: ctrl+a>n=... (нажать ctrl+a, потом n)
      #   catch_all — «любая другая клавиша» (с модификаторами или без)
      #   физические клавиши (независимо от раскладки): KeyA, Digit1, f5...
      # Префиксы: performable: (съесть ввод только если действие можно
      # выполнить), unconsumed: (не съедать ввод, отправить и в программу),
      # all: (все поверхности), global: (системный хоткей; GNOME 48+ ок).
      # Цепочки действий: последующий "keybind = chain=ДЕЙСТВИЕ".
      # ------------------------------------------------------------------
      keybind = [
        # ---- Буфер обмена (в GNOME ctrl+shift+c/v заняты DE — но ghostty
        # всё равно получает их раньше в фокусе терминала; оставляем
        # привычные) ----
        "ctrl+shift+c=copy_to_clipboard:mixed" # копирование (mixed: выделение,
        # а если его нет — текущая под курсором ссылка/title)
        "ctrl+shift+v=paste_from_clipboard"
        "ctrl+shift+u=paste_from_selection"   # альтернативная вставка
        "ctrl+insert=copy_to_clipboard:mixed" # X11-классика
        "shift+insert=paste_from_selection"   # X11-классика
        "ctrl+shift+l=copy_url_to_clipboard"  # скопировать ссылку под курсором

        # ---- Размер шрифта ----
        "ctrl+equal=increase_font_size:1"     # ctrl++ и ctrl+=
        "ctrl+minus=decrease_font_size:1"
        "ctrl+zero=reset_font_size"

        # ---- Скроллинг ----
        "shift+page_up=scroll_page_up"
        "shift+page_down=scroll_page_down"
        "shift+home=scroll_to_top"
        "shift+end=scroll_to_bottom"

        # ---- Выделение ----
        "ctrl+shift+a=select_all"
        "shift+arrow_left=adjust_selection:left"  # донастроить выделение
        "shift+arrow_right=adjust_selection:right"
        "shift+arrow_up=adjust_selection:up"
        "shift+arrow_down=adjust_selection:down"

        # ---- Окна / табы ----
        "ctrl+shift+n=new_window"
        "ctrl+shift+t=new_tab"
        "ctrl+shift+w=close_tab:this"
        "ctrl+shift+q=close_window"          # дефолт quit — опасно, заменил
        "alt+digit_1=goto_tab:1"             # alt+1..9 — переход по табам
        "alt+digit_2=goto_tab:2"
        "alt+digit_3=goto_tab:3"
        "alt+digit_4=goto_tab:4"
        "alt+digit_5=goto_tab:5"
        "alt+digit_6=goto_tab:6"
        "alt+digit_7=goto_tab:7"
        "alt+digit_8=goto_tab:8"
        "alt+digit_9=last_tab"
        "ctrl+page_up=previous_tab"
        "ctrl+page_down=next_tab"
        "ctrl+shift+tab=previous_tab"
        "ctrl+tab=next_tab"

        # ---- Сплиты (делим экран) ----
        "ctrl+shift+o=new_split:right"       # вертикальный сплит
        "ctrl+shift+e=new_split:down"        # горизонтальный сплит
        "ctrl+alt+arrow_left=goto_split:left"
        "ctrl+alt+arrow_right=goto_split:right"
        "ctrl+alt+arrow_up=goto_split:up"
        "ctrl+alt+arrow_down=goto_split:down"
        "super+ctrl+arrow_left=resize_split:left,10"  # resize — но если super
        "super+ctrl+arrow_right=resize_split:right,10" # занят DE, см. ниже
        "super+ctrl+arrow_up=resize_split:up,10"
        "super+ctrl+arrow_down=resize_split:down,10"
        "ctrl+shift+enter=toggle_split_zoom" # развернуть сплит на всё окно

        # ---- Промпты и поиск (нужна shell-интеграция) ----
        "ctrl+shift+page_up=jump_to_prompt:-1"   # к предыдущему промпту
        "ctrl+shift+page_down=jump_to_prompt:1"  # к следующему
        "ctrl+shift+f=start_search"
        "escape=end_search"                  # выйти из поиска

        # ---- Прочее ----
        "ctrl+shift+j=write_screen_file:paste,plain"  # весь экран → файл
        "ctrl+shift+k=write_scrollback_file:paste,plain" # скроллбэк → файл
        "ctrl+shift+comma=reload_config"
        "ctrl+shift+period=toggle_command_palette"
        "ctrl+shift+i=inspector:toggle"      # терминальный инспектор
        "shift+escape=toggle_readonly"       # заморозить вывод
      ];
      # Примечания:
      #  - quick terminal (выпадающий терминал): раскомментируйте
      #    "ctrl+grave=toggle_quick_terminal" (ctrl+`)
      #  - «выйти из последовательности»: end_key_sequence
      #  - undo закрытия таба: "ctrl+shift+u=undo" (но u занят paste выше)
      #  - глобальный хоткей: "global:ctrl+grave=toggle_quick_terminal"
      #  - цепочка: "ctrl+shift+n=new_window" + "chain=goto_split:left"
      # Переназначение модификаторов (from=to): left_ctrl=right_alt и т.п.:
      # key-remap = [ ];
    };
  };
}
