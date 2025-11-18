{ pkgs, ... }:

{
  programs.fish.interactiveShellInit = ''
    set -g fish_greeting
    fish_vi_key_bindings
  '';

  programs.fish.plugins = with pkgs.fishPlugins; [
    {
      name = "fzf-fish";
      src = fzf-fish.src;
    }
    {
      name = "done";
      src = done.src;
    }
    {
      name = "bass";
      src = bass.src;
    }
    {
      name = "grc";
      src = grc.src;
    }
    {
      name = "autopair";
      src = autopair.src;
    }
  ];

  programs.zoxide.enableFishIntegration = true;
  programs.atuin.enableFishIntegration = true;
  programs.direnv.enableFishIntegration = true;
  programs.direnv.nix-direnv.enable = true;
}
