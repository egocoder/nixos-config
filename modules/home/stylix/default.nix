{ pkgs, ... }:

let
  typography = import ../../lib/typography.nix { inherit pkgs; };
in
{
  imports = [ ./gtk.nix ];

  stylix = {
    enable = true;
    base16Scheme = ./weaver-void.yaml;

    image = null;

   # opacity.terminal = 0.95;

    # --- Typography ---
    fonts = typography.stack // {
      sizes = {
        applications = 12;
        desktop = 12;
        terminal = 12;
      };
    };

    # --- Application Targets ---
    targets = {
      gtk.enable = true;
      qt.enable = true;
      helix.enable = true;
      hyprland.enable = true;
      wezterm.enable = false;
      firefox = {
        enable = true;
        profileNames = [ "default" ];
      };
      librewolf = {
        enable = false;
        profileNames = [ "default" ];
      };
    };
  };
}
