{ pkgs, ... }:

{
  # Load the user programs managed by Home Manager.
  imports = [
    ./modules/home-manager/programs/git.nix
    ./modules/home-manager/programs/vim.nix
    ./modules/home-manager/programs/zed.nix
    ./modules/home-manager/programs/zsh.nix
  ];

  # Install these tools in the user's profile on both Macs.
  home.packages = with pkgs; [
    gh
    nixd
    nixfmt

    # Use unstable for these packages; the others use the stable release.
    unstable.bun
    unstable.mole-cleaner
  ];

  # Initially configured at 26.05; explicitly moved to 26.11.
  # Changing it can alter compatibility defaults; it does not upgrade packages.
  home.stateVersion = "26.11";
}
