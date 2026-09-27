# Пользовательские хоткеи: запуск приложений (media-keys) и удобные
# переключатели рабочих столов (wm/keybindings), которых нет в дефолте GNOME.
#
# Механика media-keys: org/gnome/settings-daemon/plugins/media-keys хранит
# два уровня — список путей custom-keybindings и подпапки customN с тройкой
# name/command/binding. При добавлении/удалении привязки менять надо ОБА
# уровня: забыть путь в списке — хоткей не заведётся; забыть подпапку —
# dconf ругается на сироту. Пути — часть ключа, переименовывать нельзя
# (GNOME идентифицирует привязку по пути).
#
# Синтаксис биндинга: <Super>, <Alt>, <Ctrl>, <Shift>; клавиши — Return,
# Tab, F1…, Above_Tab (клавиша над Tab, `~`), KP_* (нумпад).
#
# Нюансы, о которые обычно спотыкаются:
#   - command выполняется gnome-session'ом: PATH системный
#     (/run/current-system/sw/bin) + home-профиль; $HOME и ~ в команде
#     надёжнее не использовать (раскрываются не всегда);
#   - Super+клавиша перехватывается Shell раньше окон — на них вешают
#     только глобальные действия;
#   - вм-биндинги (workspace, close) живут в keyboard.nix, потому что это
#     тот же файл org/gnome/desktop/wm/keybindings — дублировать их тут
#     нельзя (второе определение перезапишет первое).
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

  # Переключение на стол 1..4 по номеру — дефолт GNOME задаёт только
  # switch-to-workspace-1 = Super+Home, что малоудобно; здесь — классика
  # оконных менеджеров Super+N (N — строка клавиатуры, не нумпад).
  # Симметричный перенос активного окна — Super+Shift+N.
  dconf.settings."org/gnome/desktop/wm/keybindings" = {
    switch-to-workspace-1 = [ "<Super>1" ];
    switch-to-workspace-2 = [ "<Super>2" ];
    switch-to-workspace-3 = [ "<Super>3" ];
    switch-to-workspace-4 = [ "<Super>4" ];

    move-to-workspace-1 = [ "<Super><Shift>1" ];
    move-to-workspace-2 = [ "<Super><Shift>2" ];
    move-to-workspace-3 = [ "<Super><Shift>3" ];
    move-to-workspace-4 = [ "<Super><Shift>4" ];
  };
}
