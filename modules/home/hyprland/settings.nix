{ ... }:
{
  wayland.windowManager.hyprland.settings = {
    "$mainMod" = "SUPER";
    "$term" = "wezterm";
    "$files" = "$term -e sh -c 'yazi'";
    "$menu" = "sh -c 'wofi --show drun'";
    "$editor" = "$term -e sh -c 'hx'";

    general = {
      layout = "dwindle";
      gaps_in = 6;
      gaps_out = 6;
      border_size = 1;
      resize_on_border = true;
    };

    decoration = {
      active_opacity = 1.0;
      inactive_opacity = 1.0;
      fullscreen_opacity = 1.0;
      rounding = 0;
      blur = {
        enabled = false;
        size = 6;
        passes = 3;
        new_optimizations = true;
        ignore_opacity = true;
      };

      shadow = {
        enabled = false;
        range = 12;
        render_power = 3;
        offset = "0 2";
      };


      dim_inactive = false;
      dim_strength = 0.1;
    };

    dwindle = {
      pseudotile = true;
      preserve_split = true;
      special_scale_factor = 1;
    };

    master = {
      new_status = "master";
      new_on_top = 1;
      mfact = 0.5;
    };

    input = {
      kb_layout = "br";
      kb_variant = "abnt2";
      repeat_rate = 50;
      repeat_delay = 300;
      numlock_by_default = true;
      follow_mouse = 1;
      touchpad = {
        disable_while_typing = true;
        natural_scroll = true;
        "tap-to-click" = true;
      };
      sensitivity = 0;
    };

    gestures = {
      workspace_swipe_distance = 300;
      workspace_swipe_invert = true;
      workspace_swipe_create_new = true;
    };
    gesture = [
      "3, horizontal, workspace"
    ];

    misc = {
      disable_hyprland_logo = true;
      disable_splash_rendering = true;
      vfr = true;
      enable_swallow = true;
      swallow_regex = "^(wezterm|alacritty)$";
    };

    binds = {
      workspace_back_and_forth = true;
      allow_workspace_cycles = true;
    };

    xwayland.force_zero_scaling = true;
  };
}
