{ pkgs, ... }:

{
  programs.helix.extraPackages = with pkgs; [
    nil
    nixd
    nixpkgs-fmt
  ];

  programs.helix.languages = {
    language = [
      {
        name = "nix";
        scope = "source.nix";
        injection-regex = "nix";
        file-types = [ "nix" ];
        shebangs = [];
        comment-token = "#";
        language-servers = [ "nil" "nixd" ];
        indent = { tab-width = 2; unit = " "; };
        formatter = { command = "nixpkgs-fmt"; };
      }
    ]; 

    grammar = [
      {
        name = "nix";
        source = {
          git = "https://github.com/nix-community/tree-sitter-nix";
          rev = "1b69cf1fa92366eefbe6063c184e5d2ece5f187d";
        };
      }
    ];
  };
}
