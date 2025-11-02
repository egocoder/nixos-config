{ pkgs, ... }:

{
  programs.helix.settings = {
    editor = {
      line-number = "relative";
      scrolloff = 8;
      mouse = false;

      search = {
        smart-case = true;
        wrap-around = true;
      };

      lsp = {
        enable = true;
        display-messages = true;
        display-inlay-hints = true;
      };

      auto-completion = true;
      auto-format = true;
      completion-trigger-len = 1;

      bufferline = "always";

      trim-trailing-whitespace = true;

      gutters = [
        "line-numbers"
        "spacer"
        "diagnostics"
        "spacer"
        "diff" ];

      statusline = {
        left = ["mode" "spinner" ];

        center = ["file-base-name" "file-modification-indicator" ];

        right = [
          "version-control"
          "diagnostics"
          "position"
        ];

        separator = " | ";

        mode = {
          normal = "NORMAL";
          insert = "INSERT";
          select = "SELECT";
        };
      };

        clipboard-provider = {
          custom = {
            yank = {
              command = "${pkgs.wl-clipboard-rs}/bin/wl-copy";
            };
            paste = {
              command = "${pkgs.wl-clipboard-rs}/bin/wl-paste";
              args = [ "--no-newline" ];
            };
          };
        };

    };
  };
}
