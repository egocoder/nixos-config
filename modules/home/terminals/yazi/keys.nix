# modules/home/terminals/yazi/keys.nix
# Define `programs.yazi.keymap`
{
  # Mapeamentos para o modo 'manager' (navegação principal)
  manager = {
    # Navegação básica (setas são padrão, mas pode remapear tipo vim)
    # keymap = [
    #   { on = [ "j" ]; run = "arrow_down"; desc = "Move cursor down"; }
    #   { on = [ "k" ]; run = "arrow_up"; desc = "Move cursor up"; }
    #   { on = [ "h" ]; run = "leave"; desc = "Go back to parent directory"; }
    #   { on = [ "l" ]; run = "enter"; desc = "Enter directory / open file"; }
    # ];

    prepend_keymap = [
      # Atalhos adicionais
      { on = [ "H" ]; run = "hidden toggle"; desc = "Toggle hidden files"; } # Shift+H
      { on = [ "ctrl+s" ]; run = "shell"; desc = "Open shell here"; }
      { on = [ "ctrl+f" ]; run = "filter"; desc = "Filter files"; }
      { on = [ "ctrl+d" ]; run = "delete"; desc = "Delete selected"; }
      { on = [ "y" ]; run = "yank"; desc = "Yank selection path"; }
      { on = [ "X" ]; run = "extract"; desc = "Extract archive"; } # Shift+X (requer plugin 'ouch')
      { on = [ "Z" ]; run = "compress"; desc = "Compress selection"; } # Shift+Z (requer plugin 'ouch')

      # Adicionar mais atalhos aqui
    ];
  };

  # Mapeamentos para outros modos (input, select, task, etc.) podem ser adicionados
  # Exemplo:
  # input = {
  #   prepend_keymap = [
  #     { on = [ "ctrl+c" ]; run = "close --permanently"; desc = "Cancel input"; }
  #   ];
  # };
}
