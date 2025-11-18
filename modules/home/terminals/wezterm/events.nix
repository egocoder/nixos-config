{ ... }:
''
  wezterm.on("user-var-changed", function(window, pane, name, value)
    local overrides = window:get_config_overrides() or {}
    if name == "ZEN_MODE" then
      local incremental = value:find("+")
      local number_value = tonumber(value)
      if incremental ~= nil then
        while number_value > 0 do
          window:perform_action(wezterm.action.IncreaseFontSize, pane)
          number_value = number_value - 1
        end
        overrides.enable_tab_bar = false
      elseif number_value < 0 then
        window:perform_action(wezterm.action.ResetFontSize, pane)
        overrides.font_size = nil
        overrides.enable_tab_bar = true
      else
        overrides.font_size = number_value
        overrides.enable_tab_bar = false
      end
    end
    window:set_config_overrides(overrides)
  end)

  wezterm.on("update-status", function(window, pane)
    if window:leader_is_active() then
      types.leader.icon = types.leader.on
    else
      types.leader.icon = types.leader.off
    end

    local tty = pane:get_tty_name()
    if tty then
      config.term = "wezterm"
    else
      config.term = "xterm-256color"
    end
  end)

  wezterm.on("toggle-tabbar", function(window, _)
    local overrides = window:get_config_overrides() or {}
    overrides.enable_tab_bar = not overrides.enable_tab_bar
    window:set_config_overrides(overrides)
  end)

  wezterm.on("get-pane-domain", function(window, pane)
    local domain = pane:get_domain_name()
    window:toast_notification("WezTerm", "Current Pane Domain: " .. domain, nil, 3000)
  end)

  wezterm.on("bell", function(_, pane)
    wezterm.log_info("the bell was rung in pane " .. pane:pane_id() .. "!")
  end)
''
