{ lib, pkgs, config, ... } @ args: # Captura todos os args para passar adiante se necessário
{
  # --- Yazi Terminal File Manager ---
  # Simple module. Clear meaning. Growth without chaos.

  programs.yazi = {
    enable = true;
    enableZshIntegration = true; # Para `yazi .` funcionar no Zsh
    # enableBashIntegration = true; # Descomente se usar Bash
    # enableNushellIntegration = true; # Descomente se usar Nushell

    # --- Configurações Modulares ---
    # Importa as configurações de arquivos separados para clareza.
    # Usamos 'import' para arquivos que retornam attrsets diretamente.
    # Usamos '(import ...) args' para arquivos que são funções e podem precisar dos argumentos do módulo.
    settings = import ./core.nix;
    theme = (import ./theme.nix) args; # theme.nix é uma função que pode usar 'config' para cores do Stylix
    keymap = import ./keys.nix;

    # Plugins são gerenciados via 'imports' para permitir merge adequado.
  };

  # Importa a definição dos plugins. Isso garante que o attrset `programs.yazi.plugins`
  # seja definido corretamente, mesmo que outros módulos também o definam.
  imports = [ ./plugins.nix ];
}
