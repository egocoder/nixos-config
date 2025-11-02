{ lib, ... }:

{
  imports = [
    ./the-weaver.nix
  ];

  programs.starship = {
    enable = true;
   #enableZshIntegration = true;
    enableNushellIntegration = true;
  };
}
