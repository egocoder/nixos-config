{ pkgs, ... }:
''
  config.font = wezterm.font_with_fallback(types.rootiest_font)
  config.font_size = 12.0
  config.cell_width = 1.0
  config.line_height = 1.0
  config.bold_brightens_ansi_colors = "BrightAndBold"
  config.freetype_load_flags = "DEFAULT"
  config.freetype_load_target = "Normal"
  config.default_cursor_style = "BlinkingBar"
  config.initial_cols = 180
  config.initial_rows = 38
  config.unicode_version = 14
  config.use_resize_increments = true
  config.custom_block_glyphs = true
  config.use_cap_height_to_scale_fallback_fonts = true

  config.animation_fps = 120
  config.cursor_blink_rate = 800
  config.cursor_blink_ease_in = "EaseIn"
  config.cursor_blink_ease_out = "EaseOut"
  config.max_fps = 170
  config.enable_wayland = true

  config.visual_bell = {
    fade_in_function = "EaseIn",
    fade_in_duration_ms = 150,
    fade_out_function = "EaseOut",
    fade_out_duration_ms = 150,
  }
  config.audible_bell = "SystemBeep"
  config.term = "wezterm"
  config.enable_kitty_keyboard = true
  config.front_end = "WebGpu"
  config.webgpu_power_preference = "LowPower"
  config.scrollback_lines = 20000
  config.exit_behavior_messaging = "Brief"
  config.exit_behavior = "CloseOnCleanExit"

  config.hyperlink_rules = {
    {
      regex = "\\((\\w+://\\S+)\\)",
      format = "$1",
      highlight = 1,
    },
    {
      regex = "\\[(\\w+://\\S+)\\]",
      format = "$1",
      highlight = 1,
    },
    {
      regex = "\\{(\\w+://\\S+)\\}",
      format = "$1",
      highlight = 1,
    },
    {
      regex = "<(\\w+://\\S+)>",
      format = "$1",
      highlight = 1,
    },
    {
      regex = "\\b\\w+@[\\w-]+(\\.[\\w-]+)+\\b",
      format = "mailto:$0",
    },
    {
      regex = "\\w+://[^\\s\\]})(]+",
      format = "$0",
    },
  }

  table.insert(config.hyperlink_rules, {
    regex = [["([a-zA-Z0-9_\-]+/[a-zA-Z0-9_\-\.]+)"]],
    format = "https://www.github.com/$1",
    highlight = 1,
  })

  table.insert(config.hyperlink_rules, {
    regex = [[\b([A-Z]+-\d+)\b]],
    format = "https://jira.YOUR_JIRA.com/browse/$1",
    highlight = 1,
  })

  if MYOS == "win" then
    config.default_prog = { "pwsh.exe" }
    config.term = "xterm-256color"
    config.front_end = "OpenGL"
    config.prefer_egl = true
    config.window_background_opacity = 0
    config.win32_system_backdrop = "Mica"
    config.use_fancy_tab_bar = false
    config.window_decorations = "INTEGRATED_BUTTONS|RESIZE"
  elseif MYOS == "mac" then
    config.default_prog = { "zsh" }
  else
    config.default_prog = { "${pkgs.fish}/bin/fish" }
  end

  if ISNIX == true then
    config.front_end = "WebGpu"
  end

  config.launch_menu = {
    {
      label = "Fish",
      args = { "${pkgs.fish}/bin/fish", "-l" },
    },
    {
      label = "Z Shell",
      args = { "${pkgs.zsh}/bin/zsh", "-l" },
    },
    {
      label = "Nushell",
      args = { "${pkgs.nushell}/bin/nu" },
    },
    {
      label = "bottom",
      args = { "${pkgs.bottom}/bin/bottom" },
    },
    {
      label = "bottom split",
      args = { "wezterm", "cli", "split-pane", "--", "${pkgs.bottom}/bin/bottom" },
    },
  }
''
