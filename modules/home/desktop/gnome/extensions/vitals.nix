# Vitals — системные датчики (память/CPU/температура/сеть) в верхней панели.
# Датчики в панели показываются только из hot-sensors; остальные доступы
# через меню расширения. Имена сенсоров — внутренние ключи расширения:
#   _memory_usage_, _processor_usage_, __temperature_avg__,
#   а также _system_load_1m_, __network-rx_max__, _battery_charge_ и т.п.
# (полный список — в sensors.js расширения; неверное имя молча не показывается).
#
# Значения enum сверены со схемой расширения (v76):
#   position-in-panel: 0=left 1=center 2=right 3=far left… (0 — левый край);
#   icon-style:        0=original 1=updated;
#   update-time:       секунды между опросами (5 с — разумный компромисс
#                      между живостью и нагрузкой на sysfs).
{ pkgs, ... }:

{
  home.packages = with pkgs.gnomeExtensions; [ vitals ];

  dconf.settings."org/gnome/shell/extensions/vitals" = {
    alphabetize = true; # сортировать датчики в меню по алфавиту
    fixed-widths = true; # фиксированная ширина — цифры не «прыгают»
    hide-icons = false;
    hide-zeros = false; # показывать и нулевые значения
    hot-sensors = [
      # то, что видно прямо в панели
      "__temperature_avg__"
      "_memory_usage_"
      "_processor_usage_"
    ];
    icon-style = 1;
    menu-centered = false; # меню прижато к элементу панели, не к центру экрана
    position-in-panel = 0; # левый край панели (дефолт 2 — правый)
    show-battery = false;
    show-fan = false; # вентиляторы у 15s-eq2135ur не читаются — шум убран
    show-memory = true;
    show-network = true;
    show-storage = false;
    show-system = false;
    show-temperature = true;
    show-voltage = false;
    update-time = 5;
    use-higher-precision = false;
  };
}
