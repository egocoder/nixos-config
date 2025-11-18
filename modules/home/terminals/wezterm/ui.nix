{ config, ... }:
let
  colors = config.lib.stylix.colors;
  hex = c: "#${c}";
in
''
  config.window_decorations = "NONE"
  config.enable_tab_bar = true
  config.use_fancy_tab_bar = false
  config.show_new_tab_button_in_tab_bar = false
  config.tab_bar_at_bottom = false

  config.window_padding = {
    left = 0,
    right = 0,
    top = 0,
    bottom = 0,
  }

  config.status_update_interval = 500
''
