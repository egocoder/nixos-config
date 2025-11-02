{ config, ... }:

{
  # Usa `programs.nushell.settings` para configurar o $env.config declarativamente.
  programs.nushell.settings = {
    show_banner = false;

    # Configurações de histórico
    history = {
      file_format = "sqlite";
      max_size = 10000; # Igual ao seu zsh.history.size
    };

    # Melhora as conclusões
    completions = {
      quick = true;
      partial = true;
      algorithm = "fuzzy";
    };

    # --- Integração com Stylix ---
    # Puxa as cores do seu tema 'weaver-void' para o Nushell.
   # color_config = config.lib.stylix.formats.nushell.colorConfig;
  };
}
