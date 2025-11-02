{ pkgs, ... }:
''
  -- CORREÇÃO: 'nil' diz ao WezTerm para usar o shell de login padrão do sistema.
  config.default_prog = nil;

  -- Define um menu de shells para inicialização rápida (Nushell como principal).
  config.launch_menu = {
    {
      label = "Nushell",
      args = { "${pkgs.nushell}/bin/nu" },
    },
    {
      label = "Z Shell",
      args = { "${pkgs.zsh}/bin/zsh", "-l" },
    },
  };
''
