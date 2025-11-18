{ pkgs, ... }:

{
  home.packages = with pkgs; [
    libnotify
    xdg-desktop-portal-gtk
    libGL
    libGLU
    xorg.libX11
    xorg.libXext
    xorg.libXi
    xorg.libXrandr
    xorg.libXcursor
    xorg.libXinerama
  ];
}
