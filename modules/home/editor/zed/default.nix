{ ... }:
let
  languagesSettings = import ./languages.nix;
  lspSettings = import ./lsp.nix;
  themesSettings = import ./themes.nix;
in
{
  programs.zed-editor = {
    enable = true;

    themes = themesSettings;

    extensions = [
      "nix"
      "toml"
      "yaml"
      "python"
      "sql"
      "dockerfile"
      "docker-compose"
    ];

    userSettings = {
      theme = {
        # Тема объявлена в ./themes.nix (зеркало modules/home/theme/gruvbox-material-hard.nix).
        dark = "Gruvbox Material Hard";
        light = "Gruvbox Material Hard";
        mode = "system";
      };
      icon_theme = "Material Icon Theme";
      title_bar = {
        show_sign_in = false;
        show_menus = false;
        show_user_picture = false;
        show_user_menu = false;
        show_onboarding_banner = false;
      };
      tab_bar = {
        show_nav_history_buttons = false;
        show_tab_bar_buttons = false;
      };
      toolbar = {
        quick_actions = false;
        agent_review = false;
        breadcrumbs = false;
        code_actions = false;
        selections_menu = false;
      };
      project_panel = {
        default_width = 300;
        hide_root = true;
        auto_fold_dirs = false;
        scrollbar = {
          show = "never";
        };
        indent_guides = {
          show = "never";
        };
      };
      outline_panel = {
        default_width = 300;
        indent_guides = {
          show = "never";
        };
      };
      scrollbar = {
        axes = {
          horizontal = false;
        };
      };
      gutter = {
        min_line_number_digits = 0;
        folds = false;
        runnables = false;
      };
      indent_guides = {
        enabled = false;
      };
      ui_font_family = "JetBrainsMono Nerd Font";
      ui_font_size = 17;
      buffer_font_family = "JetBrains Nerd Font";
      buffer_font_size = 18;
      agent_ui_font_size = 17;
      agent_buffer_font_size = 17;
      agent = {
        default_width = 600;
      };
      cursor_shape = "bar";
      cursor_blink = false;
      selection_highlight = false;
      drag_and_drop_selection = {
        enabled = false;
      };
      current_line_highlight = "none";
      terminal = {
        shell = {
          program = "fish";
        };
      };
      load_direnv = "shell_hook";
    }
    // languagesSettings
    // lspSettings;
  };
}
