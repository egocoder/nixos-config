{ ... }:
{
  imports = [
    ./appimage.nix
    ./initrd.nix
    ./kernel.nix
    ./locale.nix
    ./options.nix
    ./zram.nix
    ./home-manager.nix
    ./nh.nix
    ./nix.nix
    ./users.nix
    ./packages.nix
    ./env.nix
    ./fonts.nix
    ./mime.nix
  ];
}
