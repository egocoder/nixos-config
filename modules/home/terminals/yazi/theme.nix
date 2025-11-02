# modules/home/terminals/yazi/theme.nix
# Define `programs.yazi.theme`
# É uma função para potencialmente acessar `config` (ex: cores do Stylix)
{ config, lib, ... }:
let
  # Exemplo: Acessando cores do Stylix (se Stylix estiver habilitado)
  # Se não usar Stylix, defina as cores manualmente aqui.
  colors = config.lib.stylix.colors or {
    # Cores fallback caso Stylix não esteja ativo
    base00 = "000000"; # Fundo
    base05 = "dddddd"; # Texto normal
    base08 = "ff5370"; # Vermelho
    base0B = "c3e88d"; # Verde
    base0C = "89ddff"; # Ciano
    base0D = "82aaff"; # Azul
    base0E = "c792ea"; # Magenta
  };
  hex = c: "#${c}";
in
{
  # Configurações do Gerenciador (cores, bordas)
  manager = {
    # Estilo da borda (rounded, sharp, none)
    border_style = "rounded";
    # Cor da borda normal
    border_fg = hex colors.base0D;
    # Cor da borda focada
    border_focused_fg = hex colors.base0C;

    # Cor do item selecionado (texto e fundo)
    selected_fg = hex colors.base0C; # Ciano
    selected_bg = hex colors.base00; # Fundo padrão (inverte)
    # selected_bg = "#222222"; # Ou um cinza escuro

    # Cor do texto do arquivo/pasta normal
    file_fg = hex colors.base05;
    # Cor do texto da pasta
    dir_fg = hex colors.base0D; # Azul
  };

  # Configurações da Barra de Status
  status = {
    # Separador entre os elementos da statusline
    separator = " | ";
    # Cores
    prefix_fg = hex colors.base0E; # Magenta
    indicator_fg = hex colors.base0B; # Verde
    info_fg = hex colors.base0C; # Ciano
  };

  # Configurações do Painel de Preview
  preview = {
    # Habilitar syntax highlighting (requer ueberzugpp ou similar)
    syntax_highlight = true;
    # Cor da borda
    border_fg = hex colors.base08; # Vermelho (para destacar)
  };

  # Adicione outras seções do tema conforme necessário (input, select, etc.)
  # Veja a documentação do Yazi para todas as opções
}
