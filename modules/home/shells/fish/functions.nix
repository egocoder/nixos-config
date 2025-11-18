{ pkgs, ... }:

{
  programs.fish.functions = {
    psg = "ps aux | grep -v grep | grep -i $argv";

    nix-grep = ''
      nix search nixpkgs $argv
    '';
  };
}
