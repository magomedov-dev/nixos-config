{ pkgs, ... }:

{
  home.packages = with pkgs.gnomeExtensions; [ just-perfection ];

  dconf.settings."org/gnome/shell/extensions/just-perfection" = {
    accent-color-icon = false;
    accessibility-menu = true;
    activities-button = false;
    alt-tab-window-preview-size = 0;
    background-menu = true;
    calendar = true;
    clock-menu = true;
    clock-menu-position = 0;
    controls-manager-spacing-size = 0;
    dash = true;
    dash-app-running = true;
    dash-icon-size = 0;
    dash-separator = false;
    double-super-to-appgrid = true;
    events-button = true;
    invert-calendar-column-items = false;
    keyboard-layout = true;
    looking-glass-height = 0;
    looking-glass-width = 0;
    max-displayed-search-results = 0;
    osd = true;
    osd-position = 0;
    panel = true;
    panel-button-padding-size = 0;
    panel-icon-size = 0;
    panel-in-overview = true;
    panel-indicator-padding-size = 0;
    panel-notification-icon = true;
    panel-size = 0;
    power-icon = true;
    quick-settings = true;
    quick-settings-do-not-disturb = true;
    ripple-box = true;
    screen-recording-indicator = true;
    search = true;
    show-apps-button = false;
    startup-status = 1;
    support-notifier-type = 0;
    theme = false;
    top-panel-position = 0;
    window-demands-attention-focus = false;
    window-menu = true;
    window-menu-take-screenshot-button = true;
    window-picker-icon = true;
    window-preview-caption = true;
    window-preview-close-button = true;
    workspace = true;
    workspace-background-corner-size = 0;
    workspace-popup = true;
    workspace-wrap-around = false;
    workspaces-in-app-grid = true;
    world-clock = true;
  };
}
