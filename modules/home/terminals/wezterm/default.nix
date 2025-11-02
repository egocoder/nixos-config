# modules/home/terminals/wezterm/default.nix
{ lib, pkgs, ... }:

let
  # "Crescimento sem caos":
  # Lista clara de todos os módulos Lua para montar.
  # Fácil de adicionar, remover ou reordenar partes.
  luaModuleFiles = [
    ./core.nix
    ./ui.nix
    ./keys.nix
    ./mouse.nix
    ./user.nix
  ];

  # Módulos que são funções Nix e precisam ser importados
  luaDomains = (import ./domains.nix { inherit pkgs; });

  # Concatena os arquivos estáticos
  staticLua = lib.concatMapStringsSep "\n\n" builtins.readFile luaModuleFiles;
in
{
  # "Módulo Simples":
  # Este módulo habilita o WezTerm e anexa a configuração
  # extra, que será combinada com a config do Stylix.
  programs.wezterm = {
    enable = true;

    # "Significado Claro":
    # O extraConfig contém APENAS as regras de comportamento,
    # não o tema. O tema vem do Stylix.
    extraConfig = ''
      -- === Início das Configurações Extras (Nix) ===
      -- Filosofia: Módulos simples de comportamento.
      -- O tema é injetado separadamente pelo Stylix.
      local wezterm = require("wezterm")
      local act = wezterm.action

      ${staticLua}

      ${luaDomains}
      -- === Fim das Configurações Extras (Nix) ===
    '';
  };
}
