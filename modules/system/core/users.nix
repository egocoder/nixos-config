{ pkgs, username, ... }:

{
  programs.zsh.enable = true;
  programs.fish.enable = true;

  users.users.${username} = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "docker" "kvm" ];
    shell = pkgs.fish;
  };

  security.sudo-rs.wheelNeedsPassword = true;

  security.sudo-rs.enable = true;
}
