{ ... }:

{
  imports = [
    ./aliases.nix
    ./configs.nix
    ./env.nix
    ./plugins.nix
  ];

  # Habilita o Nushell no Home Manager
  programs.nushell.enable = true;

  # --- Integrações Declarativas de Ferramentas ---
  # (Movido do seu antigo zsh/default.nix)
  #programs.fzf.enableNushellIntegration = true;
  programs.zoxide.enableNushellIntegration = true;
  programs.atuin.enableNushellIntegration = true;
  programs.direnv.enableNushellIntegration = true;
  programs.direnv.nix-direnv.enable = true;
}
