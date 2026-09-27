# Пользовательские хоткеи запуска приложений (custom keybindings GNOME).
#
# Механика: org/gnome/settings-daemon/plugins/media-keys хранит два уровня —
# список путей custom-keybindings и подпапки customN с тройкой
# name/command/binding. При добавлении/удалении привязки менять надо ОБА
# уровня: забыть путь в списке — хоткей не заведётся; забыть подпапку —
# dconf ругается на сироту. Пути — часть ключа, переименовывать нельзя
# (GNOME идентифицирует привязку по пути).
#
# Здесь Super+Return — терминал (ghostty), Super+f — браузер (zen),
# Super+e — файлы (nautilus). Синтаксис биндинга: <Super>, <Alt>, <Ctrl>,
# <Shift>, клавиши — Return, plus, F1… и т.п.
#
# Нюансы, о которые обычно спотыкаются:
#   - command выполняется как строка шелла (g_spawn_command_line_async), но
#     $HOME и ~ НЕ раскрываются на некоторых версиях — надёжнее абсолютные
#     пути или команды без переменных;
#   - запускает gnome-session, поэтому PATH — системный (/run/current-system
#     /sw/bin); команды из home-профиля доступны, т.к. тот в том же PATH;
#   - биндинги Super+клавиша перехватываются Shell раньше окон — на них
#     нельзя вешать то, что должно работать «только внутри приложения».
#
# Не путать с keyboard.nix (раскладка и вм-биндинги вроде close/Super+q)
# и с mutter'овским overlay-key (одиночное Super — Обзор, настраивается
# отдельно, здесь не трогается).
{ ... }:

{
  dconf.settings = {
    "org/gnome/settings-daemon/plugins/media-keys" = {
      custom-keybindings = [
        "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/"
        "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom1/"
        "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom2/"
      ];
    };

    "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0" = {
      name = "Terminal";
      command = "ghostty --working-directory=$HOME";
      binding = "<Super>Return";
    };

    "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom1" = {
      name = "Browser";
      command = "zen";
      binding = "<Super>f";
    };

    "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom2" = {
      name = "Nautilus";
      command = "nautilus";
      binding = "<Super>e";
    };
  };
}
