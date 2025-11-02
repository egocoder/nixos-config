{ pkgs, ... }:

{
  programs.helix.extraPackages = with pkgs; [
    rust-analyzer
    lldb
  ];

  programs.helix.languages = {
    language = [
      {
        name = "rust";
        scope = "source.rust";
        injection-regex = "rs|rust";
        file-types = [ "rs" ];
        roots = [ "Cargo.toml" "Cargo.lock" ];
        shebangs = [ "rust-script" "cargo" ];
        auto-format = true;
        language-servers = [ "rust-analyzer" ];
        persistent-diagnostic-sources = [ "rustc" "clippy" ];
        indent = { tab-width = 2; unit = " "; };
        auto-pairs = {
          "'" = "'";
          "\"" = "\"";
          "(" = ")";
          "{" = "}";
          "[" = "]";
        };
        debugger = {
          name = "lldb-dap";
          transport = "stdio";
          command = "lldb-dap";
          templates = [
            {
              name = "binary";
              request = "launch";
              completion = [ { name = "binary"; completion = "filename"; } ];
              args = { program = "{0}"; };
            }
            {
              name = "binary (terminal)";
              request = "launch";
              completion = [ { name = "binary"; completion = "filename"; } ];
              args = { program = "{0}"; runInTerminal = true; };
            }
            {
              name = "attach";
              request = "attach";
              completion = [ { name = "pid"; completion = "pid"; } ];
              args = { pid = "{0}"; };
            }
            {
              name = "gdbserver attach";
              request = "attach";
              completion = [
                { name = "lldb connect url"; default = "connect://localhost:3333"; }
                { name = "file"; completion = "filename"; }
                { name = "pid"; }
              ];
              args = {
                attachCommands = [ "platform select remote-gdb-server" "platform connect {0}" "file {1}" "attach {2}" ];
              };
            }
          ];
        };
      }
      {
        name = "rust-format-args";
        scope = "source.rust-format-args";
        file-types = [];
        injection-regex = "rust-format-args";
      }
      {
        name = "rust-format-args-macro";
        scope = "source.rust-format-args-macro";
        file-types = [];
        grammar = "rust";
      }
    ];
    grammar = [
      {
        name = "rust";
        source = {
          git = "https://github.com/tree-sitter/tree-sitter-rust";
          rev = "261b20226c04ef601adbdf185a800512a5f66291";
        };
      }
      {
        name = "rust-format-args";
        source = {
          git = "https://github.com/nik-rev/tree-sitter-rust-format-args";
          rev = "84ffe550e261cf5ea40a0ec31849ba2443bae99f";
        };
      }
    ];
  };
}
