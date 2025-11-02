{ pkgs, ... }:

{
  # O Home Manager cuidará de instalar e registrar esses plugins.
  programs.nushell.plugins =  [
    pkgs.nushellPlugins.gstat
    pkgs.nushellPlugins.formats
    pkgs.nushellPlugins.query
    pkgs.nushellPlugins.highlight
  ];
}
