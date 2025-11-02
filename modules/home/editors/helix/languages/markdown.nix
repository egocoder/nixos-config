{ pkgs, ... }:

{
  programs.helix.extraPackages = with pkgs; [
    marksman
    markdown-oxide
  ];

  programs.helix.languages = {
    language = [
      {
        name = "markdown";
        scope = "source.md";
        file-types = [ "md" "livemd" "markdown" "mdx" ];
        roots = [ ".marksman.toml" ];
        language-servers = [ "marksman" "markdown-oxide" ];
        indent = { tab-width = 2; unit = " "; };
      }
      {
        name = "markdown-rustdoc";
        scope = "source.markdown-rustdoc";
        grammar = "markdown";
        file-types = [];
        indent = { tab-width = 2; unit = " "; };
      }
      {
        name = "markdown.inline";
        scope = "source.markdown.inline";
        file-types = [];
        grammar = "markdown_inline";
      }
    ];
    grammar = [
      {
        name = "markdown";
        source = {
          git = "https://github.com/tree-sitter-grammars/tree-sitter-markdown";
          rev = "62516e8c78380e3b51d5b55727995d2c511436d8";
          subpath = "tree-sitter-markdown";
        };
      }
      {
        name = "markdown_inline";
        source = {
          git = "https://github.com/tree-sitter-grammars/tree-sitter-markdown";
          rev = "62516e8c78380e3b51d5b55727995d2c511436d8";
          subpath = "tree-sitter-markdown-inline";
        };
      }
    ];
  };
}
