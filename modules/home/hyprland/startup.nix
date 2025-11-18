{ pkgs, config, ... }:

{
  wayland.windowManager.hyprland.settings = {
    exec-once = [

      "waybar"
      # Environment setup
      "${pkgs.dbus}/bin/dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP"

      # --- O MÓDULO DE WALLPAPER CORRETO ---
      # 1. Inicia o "daemon" (o serviço)
      "${pkgs.swww}/bin/swww-daemon"

      # 2. Espera 1s e envia o "cliente" (a imagem)
      "sleep 1 && ${pkgs.swww}/bin/swww img ${config.home.homeDirectory}/Pictures/Wallpapers/wallpaper-05.png"
      # (ou mude para o seu 'meu-novo-wallpaper.png' se quiser)

      # --- Outros Serviços ---
      "${pkgs.networkmanagerapplet}/bin/nm-applet --indicator"
      "${pkgs.swaynotificationcenter}/bin/swaync"
      "${pkgs.hypridle}/bin/hypridle"

      # --- ADEUS, MÓDULO FANTASMA ---
      # Os comandos abaixo foram removidos ou corrigidos.
      # O 'swww init' estava errado, e os 'wl-paste'
      # agora são gerenciados pelo services.wl-clip-persist.
    ];
  };
}
