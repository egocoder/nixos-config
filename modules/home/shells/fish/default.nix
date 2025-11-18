{ ... }:

{
  imports = [
    ./aliases.nix
    ./config.nix
    ./functions.nix
    ./abbreviations.nix
  ];

  programs.fish.enable = true;
}
