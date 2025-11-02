# modules/home/terminals/yazi/core.nix
# Define `programs.yazi.settings`
{
  # Configurações do Gerenciador de Arquivos (manager -> mgr no TOML)
  manager = {
    sort_by = "natural"; # Ordenação "natural" (ex: file1, file2, file10)
    sort_dir_first = true; # Pastas primeiro
    show_hidden = true; # Mostrar arquivos ocultos
    # Linewrap = false; # Descomente se não quiser que nomes longos quebrem linha
  };

  # Configurações de Pré-visualização
  preview = {
    # Tamanho máximo do painel de preview
    max_width = 1000;
    max_height = 2000;
    # Quebra de linha no preview de texto
    wrap = "yes"; # Use "no" se preferir rolagem horizontal
    # Posição do preview (top, right, bottom, left)
    position = "right";
    # Proporção do preview (ex: 1/3 da tela)
    ratio = "1/3";
  };

  # Outras configurações podem ser adicionadas aqui conforme a documentação do Yazi
  # Exemplo:
  # log = {
  #   enabled = false;
  # };
}
