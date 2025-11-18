{ pkgs }:

let
  fontStack = {
    monospace = {
      name = "JetBrainsMono Nerd Font Mono";
      package = pkgs.nerd-fonts.jetbrains-mono;
    };
    sansSerif = {
      name = "JetBrainsMono Nerd Font Mono";
      package = pkgs.nerd-fonts.jetbrains-mono;
    };
    serif = {
      name = "JetBrainsMono Nerd Font Mono";
      package = pkgs.nerd-fonts.jetbrains-mono;
    };
  };

  extraFonts = with pkgs; [
    material-design-icons
    noto-fonts-color-emoji
    noto-fonts-color-emoji
    maple-mono.NF
    monaspace
    victor-mono
    nerd-fonts.hack
    nerd-fonts.monaspace
    roboto
    cascadia-code
    nerd-fonts.jetbrains-mono
    nerd-fonts.fira-code
    monocraft
    iosevka
    miracode
    nerd-fonts.gohufont
    nerd-fonts.inconsolata
    nerd-fonts.iosevka
    nerd-fonts.iosevka-term-slab
    nerd-fonts.symbols-only
    nerd-fonts.terminess-ttf
    nerd-fonts.victor-mono
    nerd-fonts.iosevka-term
    noto-fonts-emoji-blob-bin
  ];

in
{
  stack = fontStack;
  packages = [
    fontStack.monospace.package
    fontStack.sansSerif.package
    fontStack.serif.package
  ] ++ extraFonts;
}
