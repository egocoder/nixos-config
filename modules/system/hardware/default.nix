{ ... }:

{
  imports = [
    ./audio.nix     # Configure PipeWire for audio handling
    ./cpu.nix
    ./graphics.nix  # Manage GPU drivers and rendering stack
    ./mobile.nix
  ];
}
