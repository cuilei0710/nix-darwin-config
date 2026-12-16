{
  description = "nix-darwin system flake";

  inputs = {
    # Keep nixpkgs, nix-darwin, and Home Manager on the same release.
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-26.11";
    nix-darwin.url = "github:nix-darwin/nix-darwin/nix-darwin-26.11";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
    home-manager.url = "github:nix-community/home-manager/release-26.11";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    # Use unstable only for packages explicitly selected in Home Manager.
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };

  outputs =
    inputs@{ nix-darwin, ... }:

    let
      # Apply the same system and user configuration to both Macs.
      commonModules = [
        ./modules/system
        ./modules/defaults
        ./modules/home-manager
      ];
    in
    {
      darwinConfigurations = {
        # Build with: darwin-rebuild build --flake .#Leis-Mac-mini
        "Leis-Mac-mini" = nix-darwin.lib.darwinSystem {
          modules = commonModules ++ [
            ./hosts/mac-mini.nix
          ];

          # Make the pinned inputs available to the modules.
          specialArgs = { inherit inputs; };
        };

        # Build with: darwin-rebuild build --flake .#Leis-MacBook-Pro
        "Leis-MacBook-Pro" = nix-darwin.lib.darwinSystem {
          modules = commonModules ++ [
            ./hosts/macbook-pro.nix
          ];

          # Make the pinned inputs available to the modules.
          specialArgs = { inherit inputs; };
        };
      };
    };
}
