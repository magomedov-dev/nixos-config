{ pkgs, ... }:

{
  home.packages = with pkgs.gnomeExtensions; [ vitals ];

  dconf.settings."org/gnome/shell/extensions/vitals" = {
    alphabetize = true;
    fixed-widths = true;
    hide-icons = false;
    hide-zeros = false;
    hot-sensors = [
      "_memory_usage_"
      "_processor_usage_"
      "__temperature_avg__"
    ];
    icon-style = 1;
    menu-centered = false;
    position-in-panel = 0;
    position-is-panel = 0;
    show-battery = false;
    show-fan = false;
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
