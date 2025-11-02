{ pkgs, ... }:

{
  programs.helix.extraPackages = with pkgs; [
    ty
    ruff
    (python3.withPackages (ps: with ps; [
      jedi-language-server
      python-lsp-server
    ]))
  ];

  programs.helix.languages = {
    language = [
      {
        name = "python";
        scope = "source.python";
        injection-regex = "py(thon)?";
        file-types = [
          "py" "pyi" "py3" "pyw" "pyl" "rpy" "cpy" "ipy" "pyt"
          { glob = ".python_history"; }
          { glob = ".python-startup"; }
          { glob = ".pythonrc"; }
          { glob = "SConstruct"; }
          { glob = "SConscript"; }
        ];
        shebangs = [ "python" "uv" ];
        roots = [ "pyproject.toml" "setup.py" "poetry.lock" "pyrightconfig.json" ];
        comment-token = "#";
        language-servers = [ "ty" "ruff server" "jedi" "pylsp" ];
        indent = { tab-width = 2; unit = " "; };
      }
    ];
    grammar = [
      {
        name = "python";
        source = {
          git = "https://github.com/tree-sitter/tree-sitter-python";
          rev = "4bfdd9033a2225cc95032ce77066b7aeca9e2efc";
        };
      }
    ];
  };
}
