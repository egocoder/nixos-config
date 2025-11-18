{ lib, pkgs, config, ... } @ args:

let
  luaUtils = (import ./utils.nix) args;
  luaCore = (import ./core.nix) args;
  luaUi = (import ./ui.nix) args;
  luaKeys = (import ./keys.nix) args;
  luaMouse = (import ./mouse.nix) args;
  luaEvents = (import ./events.nix) args;
in
{
  options.weztermPlugins = lib.mkOption {
    type = lib.types.attrs;
    default = {};
    description = "Paths para plugins do WezTerm baixados declarativamente.";
  };

  imports = [ ./plugins.nix ];

  config = {
    programs.wezterm = {
      enable = true;
      package = pkgs.wezterm;

      extraConfig = ''
        local wezterm = require("wezterm")
        local mux = wezterm.mux
        local act = wezterm.action

        local config = {}
        if wezterm.config_builder then
          config = wezterm.config_builder()
        end

        local types = {}
        local funcs = {}

        local os_string = wezterm.target_triple:lower()
        local myos = ""
        if os_string:find("windows") then
          myos = "win"
        else
          if os_string:find("darwin") then
            myos = "mac"
          else
            myos = "linux"
          end
        end

        local is_nix = os.getenv("IN_NIX_SHELL")
        local nix = false
        if is_nix == "true" then
          nix = true
        end

        ISNIX = nix
        MYOS = myos

        ${luaUtils}
        ${luaCore}
        ${luaUi}
        ${luaKeys}
        ${luaMouse}
        ${luaEvents}

        return config
      '';
    };
  };
}
