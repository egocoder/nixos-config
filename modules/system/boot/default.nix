{ ... }:
{
  imports = [
    ./efi.nix   # EFI boot manager (for modern UEFI systems)
    # ./grub.nix  # Uncomment if you need GRUB (legacy or multi-boot)
  ];
}
