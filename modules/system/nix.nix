{ pkgs, inputs, ... }:

{
  # Share one package set between the system and Home Manager.
  nixpkgs = {
    # Both hosts use Apple silicon.
    hostPlatform = "aarch64-darwin";

    # Permit packages with unfree licenses when explicitly selected.
    config.allowUnfree = true;

    # Expose the unstable package set as pkgs.unstable.
    # Import it for the same platform and with the same package policy.
    overlays = [
      (final: _prev: {
        unstable = import inputs.nixpkgs-unstable {
          inherit (final.stdenv.hostPlatform) system;
          inherit (final) config;
        };
      })
    ];
  };

  nix = {
    # Use the Lix 2.96 series; the pinned stable alias still selects 2.95.
    package = pkgs.lixPackageSets.lix_2_96.lix;

    # Enable the CLI features required by this flake configuration.
    settings.experimental-features = [
      "nix-command"
      "flakes"
    ];

    # Register unstable using the existing flake input.
    registry.nixpkgs-unstable.flake = inputs.nixpkgs-unstable;

    # Manage package sources through flake inputs instead of channels.
    channel.enable = false;

    # Remove unreferenced store paths automatically each week.
    gc.automatic = true;

    # Deduplicate identical files in the Nix store automatically.
    optimise.automatic = true;
  };
}
