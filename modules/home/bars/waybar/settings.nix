{ config, ... }:
[
{
  "height" = 30;
  "spacing" = 10;
  "modules-left" = [
    "hyprland/workspaces"
    "hyprland/mode"
    "hyprland/scratchpad"
    "custom/media"
    "hyprland/window"
  ];
  "modules-center" = [ ];
  "modules-right" = [
    "pulseaudio"
    "network"
    "battery"
    "battery#bat2"
    "clock"
  ];

  "hyprland/workspaces" = {
    "disable-scroll" = false;
    "all-outputs" = true;
    "warp-on-scroll" = false;
  };

  "keyboard-state" = {
    "numlock" = true;
    "capslock" = true;
    "format" = "{name} {icon}";
    "format-icons" = {
      "locked" = "";
      "unlocked" = "";
    };
  };

  "sway/mode" = {
    "format" = "<span style=\"italic\">{}</span>";
  };

  "hyprland/scratchpad" = {
    "format" = "{icon} {count}";
    "show-empty" = false;
    "format-icons" = [ "" "" ];
    "tooltip" = true;
    "tooltip-format" = "{app}: {title}";
  };

  "tray" = {
    "spacing" = 10;
  };

  "clock" = {
    "tooltip-format" = "<big>{:%Y %B}</big>\n<tt><small>{calendar}</small></tt>";
    "format-alt" = "{:%Y-%m-%d}";
  };

  "battery" = {
    "states" = {
      "warning" = 25;
      "critical" = 10;
    };
    "format" = "<span font='12'>{icon}</span> {capacity}%";
    "format-full" = "<span font='12'>{icon}</span> {capacity}%";
    "format-charging" = "<span font='12'>󰂄</span>  {capacity}%";
    "format-plugged" = "<span font='12'></span>  {capacity}%";
    "format-warning" = "<span font='12' color'yellow'>󰁼</span>  {capacity}%";
    "format-critical" = "<span font='12' color='red'>󰁼</span>  {capacity}%";
    "format-icons" = [ "󰂎" "󰁼" "󰁿" "󰂁" "󰁹" ];
  };

  "battery#bat2" = {
    "bat" = "BAT2";
  };

  "network" = {
    "format-wifi" = "  {essid}";
    "format-ethernet" = "󰈀   Ethernet";
    "tooltip-format" = "{ifname} via {gwaddr} 󰈀";
    "format-linked" = "{ifname} (No IP) ";
    "format-disconnected" = "Disconnected ⚠";
    "format-alt" = "{ifname}: {ipaddr}/{cidr}";
  };

  "pulseaudio" = {
    "format" = "{icon}    {volume}%";
    "format-muted" = "  {volume}%";
    "format-source" = "";
    "format-source-muted" = "";
    "format-icons" = {
      "headphone" = "";
      "hands-free" = "";
      "headset" = "";
      "phone" = "";
      "portable" = "";
      "car" = "";
      "default" = [ "" "" "" ];
    };
    "on-click" = "pavucontrol";
  };

  "custom/media" = {
    "format" = "{icon} {}";
    "return-type" = "json";
    "max-length" = 40;
    "format-icons" = {
      "spotify" = "";
      "default" = "🎜";
    };
    "escape" = true;
    "exec" = "${config.home.homeDirectory}/.config/waybar/mediaplayer.py 2> /dev/null";
  };
}
]
