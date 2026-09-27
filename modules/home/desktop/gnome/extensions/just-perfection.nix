# Just Perfection — тонкая настройка элементов GNOME Shell: что показывать,
# что прятать, размеры и поведение. Самый «влиятельный» из расширений:
# часть настроек «Параметров» он перекрывает, поэтому при «не применяется»
# смотреть сначала сюда.
#
# Значения ниже сверены со схемой v36. Читаются они так:
#   - большинство ключей — bool «видимость элемента» (панель, дашборд,
#     часы, календарь…). Значение = дефолту GNOME — просто явная фиксация;
#   - числовые «*-size» — размер элемента, 0 = «не трогать» (дефолт темы);
#     менять стоит поштучно: panel-size 0 → 24 уменьшит панель и т.п.;
#   - осмысленные enum/bool-переключатели (не дефолты) помечены ниже.
{ pkgs, ... }:

{
  home.packages = with pkgs.gnomeExtensions; [ just-perfection ];

  dconf.settings."org/gnome/shell/extensions/just-perfection" = {
    # --- Видимость элементов (true = показывать, false = спрятать) ---
    panel = true; # верхняя панель
    panel-in-overview = true; # панель не исчезает в Обзоре (дефолт GNOME — false)
    dash = true; # док в Обзоре
    dash-app-running = true; # точки «приложение запущено» на иконках дашборда
    dash-separator = false; # разделитель дашборда убран
    show-apps-button = false; # кнопка «Показать приложения» скрыта (дефолт true)
    activities-button = false; # кнопка «Обзор» скрыта (дефолт true) — Super уже открывает
    clock-menu = true;
    calendar = true;
    events-button = true; # кнопка «События» в календаре
    world-clock = true;
    weather = true; # погода в календаре (в v36 ключ weather, не weather-button)
    search = true;
    osd = true; # всплывающие индикаторы громкости/яркости
    ripple-box = true; # анимация-рябь в углу Обзора
    accessibility-menu = true;
    keyboard-layout = true; # индикатор раскладки в панели
    power-icon = true; # кнопка питания в меню системы
    quick-settings = true; # шторка быстрых настроек
    quick-settings-do-not-disturb = true; # кнопка «Не беспокоить» в шторке
    background-menu = true; # меню по правому клику на рабочем столе
    window-menu = true;
    window-menu-take-screenshot-button = true;
    window-picker-icon = true; # кнопка выбора окна в Обзоре
    window-preview-caption = true; # подписи предпросмотра окон
    window-preview-close-button = true; # крестик на предпросмотре
    workspace = true; # переключатель рабочих столов в Обзоре
    workspaces-in-app-grid = true;
    workspace-popup = true; # всплывашка при переносе окна на другой стол
    screen-recording-indicator = true; # индикатор записи экрана
    panel-notification-icon = true;

    # --- Позиции (enum) ---
    # 0 = центр, 1 = справа, 2 = слева (сверено со схемой)
    clock-menu-position = 0; # часы по центру
    osd-position = 0;
    top-panel-position = 0;

    # --- Размеры (0 = дефолт темы, не трогать) ---
    panel-size = 0;
    panel-button-padding-size = 0;
    panel-indicator-padding-size = 0;
    panel-icon-size = 0;
    dash-icon-size = 0;
    controls-manager-spacing-size = 0;
    alt-tab-window-preview-size = 0; # 0 = дефолт (масштаб 0..512)
    looking-glass-height = 0;
    looking-glass-width = 0;
    max-displayed-search-results = 0;
    workspace-background-corner-size = 0;

    # --- Поведение ---
    startup-status = 1; # при старте сессии сразу Обзор (0 = рабочий стол)
    support-notifier-type = 0; # не показывать просьбы о поддержке (0=никогда, 1=при релизах)
    double-super-to-appgrid = true; # двойное Super открывает сетку приложений
    window-demands-attention-focus = false; # не красть фокус у «требующих внимания» окон
    workspace-wrap-around = false; # без циклического перехода между столами
    theme = false; # не подменять тему (цвет задаётся GNOME, см. settings.nix)
    accent-color-icon = false; # не красить иконку расширений в акцентный цвет
    invert-calendar-column-items = false;
  };
}
