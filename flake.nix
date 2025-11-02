{
  description = "A modular, minimal, and scalable NixOS configuration by Weaver.";

  inputs = {
    nixpkgs.url      = "github:nixos/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    stylix.url       = "github:danth/stylix";
    nixvim.url       = "github:nix-community/nixvim";
    nur.url          = "github:nix-community/NUR";
    hyprland.url     = "github:hyprwm/Hyprland";
  };

  outputs = inputs @ { self, nixpkgs, home-manager, stylix, hyprland, nur, ... }:
    let
      system       = "x86_64-linux";
      stateVersion = "25.05";
      config = if builtins.pathExists ./config.nix
        then import ./config.nix
        else throw "ERROR: config.nix not found.";

      homeManagerModules = [
        ./modules/home/home.nix
        stylix.homeModules.stylix
        # Apply NUR overlay and allow unfree packages for home-manager.
        {
          nixpkgs.overlays = [ nur.overlays.default ];
          nixpkgs.config.allowUnfree = true;
          home.stateVersion = stateVersion;
        }
      ];

      getSpecialArgs = { inputs, stateVersion, config }: {
        inherit inputs stateVersion;
        inherit (config) hostname username gpuVendor;
        userConfig = config.user;
      };

    in
    {
      # --- NixOS System Configuration (Integrated Home Manager) ---
      # To build this: `sudo nixos-rebuild switch --flake .#loom`
      nixosConfigurations.loom = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = getSpecialArgs { inherit inputs stateVersion config; };
        modules = [
          ./modules/system/system.nix
          ./hosts/${config.hostname}/configuration.nix

          stylix.nixosModules.stylix
          nur.modules.nixos.default

          # Home Manager integration module for NixOS
          home-manager.nixosModules.home-manager
          {
            home-manager.backupFileExtension = "backup";
            home-manager.useGlobalPkgs = false;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = getSpecialArgs { inherit inputs stateVersion config; };
            home-manager.users.${config.username} = {
              # Reuse the shared home configuration.
              imports = homeManagerModules;
            };
          }

          # Hyprland package from flake input
          {
            programs.hyprland.package = hyprland.packages.${system}.hyprland;
            programs.hyprland.portalPackage = hyprland.packages.${system}.xdg-desktop-portal-hyprland;
            #hardware.graphics.package = hyprland.inputs.nixpkgs.legacyPackages.${system}.mesa;
            #hardware.graphics.package32 = hyprland.inputs.nixpkgs.legacyPackages.${system}.pkgsi686Linux.mesa;
          }
        ];
      };

      # --- Home Manager Standalone Configuration ---
      # To build this: `home-manager switch --flake .#weaver`
      homeConfigurations.weaver = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages.${system};
        extraSpecialArgs = getSpecialArgs { inherit inputs stateVersion config; };
        # Reuse the same shared home configuration.
        modules = homeManagerModules;
      };
    };
}
