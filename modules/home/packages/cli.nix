{ pkgs, ... }:

{
  home.packages = with pkgs; [
    bat
    bc
    bottom
    brightnessctl
    cliphist
    eza
    ffmpeg
    ffmpegthumbnailer
    skim
    fzf
    git-graph
    grimblast
    hyprpicker
    ntfs3g
    mediainfo
    fastfetch
    microfetch
    playerctl
    ripgrep
    showmethekey
    silicon
    udisks
    ueberzugpp
    unzip
    fd
    w3m
    xh
    wtype
    yt-dlp
    zip
    tree
    unrar
  ];
}
