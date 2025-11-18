{ config, pkgs, ... }:

{
  programs.waybar = {
    enable = true;
    package = pkgs.waybar;

    settings = (import ./waybar/settings.nix) { inherit config; };
    style = (import ./waybar/style.nix) { inherit config; };

    systemd = {
      enable = true;
    };
  };

  systemd.user.targets.hyprland-session = {
    Unit.Description = "Hyprland Session";
    Unit.BindsTo = [ "graphical-session.target" ];
  };
}
