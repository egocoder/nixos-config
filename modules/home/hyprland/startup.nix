{ pkgs, config, ... }:

{
  # Philosophy: Simple module for Hyprland startup applications.
  # Clear meaning: Only defines exec-once commands.
  # Growth without chaos: Easy to add/remove items from the list.

  wayland.windowManager.hyprland.settings = {
    # List of commands to execute once on Hyprland startup
    exec-once = [
      # Environment setup
      "${pkgs.dbus}/bin/dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP"

      # Wallpaper (O daemon do swww é iniciado pelo service.swww)
      # Nós apenas setamos a imagem após ele iniciar.
      "sleep 1 && ${pkgs.swww}/bin/swww img ${config.home.homeDirectory}/Pictures/Wallpapers/wallpaper-01.png"

      # System Tray / Applets
      "${pkgs.networkmanagerapplet}/bin/nm-applet --indicator"
      # "${pkgs.blueman}/bin/blueman-applet" # Uncomment if you use Bluetooth

      # Notification Daemon
      "${pkgs.swaynotificationcenter}/bin/swaync"

      # Idle Daemon (for screen locking)
      "${pkgs.hypridle}/bin/hypridle"

      # --- REMOVIDOS ---
      # Os comandos abaixo são redundantes, pois já são gerenciados
      # pelos módulos 'services.swww' e 'services.wl-clip-persist'.
      #
      # "${pkgs.swww}/bin/swww-daemon --format xrgb"
      # "${pkgs.swww}/bin/swww init"
      # "${pkgs.wl-clipboard}/bin/wl-paste --type text --watch ${pkgs.cliphist}/bin/cliphist store"
      # "${pkgs.wl-clipboard}/bin/wl-paste --type image --watch ${pkgs.cliphist}/bin/cliphist store"
    ];
  };
}
