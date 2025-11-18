{ config, pkgs, lib, username, stateVersion, ... }:
{
  imports = [
    ./bars
    ./editors
    ./git
    ./hyprland
    ./packages
    ./services
    ./ssh
    ./shells
    ./terminals
    ./stylix
   # ./obsidian
    ./media
    ./media.nix
  ];

  config = {
    home = {
      username = username;
      homeDirectory = "/home/${username}";
      stateVersion = stateVersion;
    };
  };
}
