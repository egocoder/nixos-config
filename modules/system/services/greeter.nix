{ pkgs, username, ... }:

let
  tuigreetBin = "${pkgs.tuigreet}/bin/tuigreet";

  waylandSessionsDir = "${pkgs.hyprland}/share/wayland-sessions";
in
{

  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = ''
          ${tuigreetBin} \
            --time \
            --remember \
            --remember-session \
            --sessions ${waylandSessionsDir}
        '';

        user = "greeter";
      };
    };
  };

  users.users.${username}.extraGroups = [ "greeter" ];

  systemd.services.greetd.serviceConfig = {
    Type = "idle";             # Inicia o serviço apenas quando o TTY está ocioso
    StandardInput = "tty";     # Conecta a entrada padrão ao TTY
    StandardOutput = "tty";    # Conecta a saída padrão ao TTY
    StandardError = "journal"; # Redireciona erros para o journal (evita spam na tela)
    # Configurações para garantir controle limpo do TTY pelo greetd
    TTYReset = true;
    TTYVHangup = true;
    TTYVTDisallocate = true;
  };
}
