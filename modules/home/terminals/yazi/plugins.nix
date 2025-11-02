# modules/home/terminals/yazi/plugins.nix
# Define `programs.yazi.plugins`
{ pkgs, ... }: {

  programs.yazi.plugins = with pkgs.yaziPlugins; {
    # --- Essenciais / Qualidade de Vida ---
    full-border = full-border; # Bordas mais bonitas
    smart-enter = smart-enter; # Comportamento unificado para 'enter'
    # auto-cd = auto-cd; # (Opcional) Muda o diretório do shell ao sair do Yazi

    # --- Pré-visualização ---
    # glow = glow; # Preview de Markdown (útil para READMEs)
    # rich-preview = rich-preview; # Usa 'rich' para previews mais coloridos (pode ser lento)
    # bat = bat; # Usa 'bat' para syntax highlighting no preview (alternativa ao padrão)
    lsar = lsar; # Preview de conteúdo de arquivos (zip, tar, etc.)
    ouch = ouch; # Extração/Compressão e preview de arquivos (funciona com lsar)

    # --- Git / Desenvolvimento (Relevante para Rust) ---
    git = git; # Mostra status do Git nos arquivos
    lazygit = lazygit; # Integração com lazygit (TUI para Git)
    # gitui = gitui; # Integração alternativa com gitui
    vcs-files = vcs-files; # Destaca arquivos modificados pelo Git

    # --- Outros Úteis ---
    # fzf = fzf; # Integração com fzf para busca
    # zoxide = zoxide; # Integração com zoxide para navegação rápida
    wl-clipboard = wl-clipboard; # Suporte a clipboard no Wayland
    # x11-clipboard = x11-clipboard; # Suporte a clipboard no X11
    # recycle-bin = recycle-bin; # Mover para lixeira em vez de deletar permanentemente
    # sudo = sudo; # Executar comandos como root
  };
}
