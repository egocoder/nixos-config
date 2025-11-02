{
  imports = [
    ./settings.nix
    ./languages
  ];

  programs.helix = {
    enable = true;
    defaultEditor = true;

    settings.theme = "stylix";
  };
}
