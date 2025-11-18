# modules/home/bars/waybar/style.nix
{ config, ... }:

let
  # Atalho para as cores do Stylix (ex: "base00", "base08", "base0B", etc.)
  colors = config.lib.stylix.colors;
  # Atalho para as fontes do Stylix
  fonts = config.stylix.fonts;

  # Helper para transparência
  rgba = hex: alpha: "rgba(${builtins.substring 0 2 hex}, ${builtins.substring 2 4 hex}, ${builtins.substring 4 6 hex}, ${toString alpha})";
in
''
  * {
    /* Usa a fonte definida no Stylix */
    font-family: "${fonts.sansSerif.name}";
    font-size: 13px;
    border: none;
    border-radius: 0;
  }

  window#waybar {
    /* Usa a cor de fundo do Stylix com 93% de opacidade */
    background-color: ${rgba colors.base00 0.93};
    /* Usa a cor de texto principal do Stylix */
    color: #${colors.base05};
    transition-property: background-color;
    transition-duration: .5s;
  }

  window#waybar.hidden {
    opacity: 0.2;
  }

  button {
    padding: 5px;
  }

  button:hover {
    background: inherit;
    padding: 5px;
  }

  #workspaces button {
    padding: 0 5px;
    background-color: transparent;
    color: #${colors.base05}; /* Texto principal */
  }

  #workspaces button:hover {
    background: #${colors.base01}; /* Fundo UI sutil */
  }

  #workspaces button.focused {
    background-color: #${colors.base02}; /* Fundo de seleção */
  }

  #workspaces button.urgent {
    background-color: #${colors.base08}; /* Vermelho (Frayed Thread) */
  }

  #workspaces button.active {
    background-color: #${colors.base0D}; /* Azul (Weaver's Indigo) */
  }

  #mode {
    background-color: #${colors.base02};
  }

  /* Estilo base para todos os módulos */
  #clock,
  #battery,
  #cpu,
  #memory,
  #disk,
  #temperature,
  #backlight,
  #network,
  #pulseaudio,
  #wireplumber,
  #custom-media,
  #tray,
  #mode,
  #idle_inhibitor,
  #scratchpad,
  #power-profiles-daemon,
  #mpd {
    padding: 0 10px;
    color: #${colors.base05};
    background-color: transparent;
  }

  #window,
  #workspaces {
    margin: 0;
  }

  #battery.charging,
  #battery.plugged {
    color: #${colors.base0B}; /* Verde (Verdant Fate) */
  }

  #battery.critical:not(.charging) {
    color: #${colors.base08}; /* Vermelho (Frayed Thread) */
  }

  #network.disconnected {
    color: #${colors.base08}; /* Vermelho */
  }

  #pulseaudio.muted {
    color: #${colors.base0F}; /* Cinza (Stone of Truth) */
  }

  #temperature.critical {
    background-color: #${colors.base08}; /* Vermelho */
    color: #${colors.base00};
  }
''
