{ ... }:
{
  imports = [
    ./settings.nix
    ./animations
    ./binds
    ./env
    ./rules
    ./startup.nix
    #./devices.nix
  ];

  wayland.windowManager.hyprland = {
    enable = true;
    systemd.enable = false;
  };
}
