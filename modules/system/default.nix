{ inputs, ... }:

{
  imports = [
    ./networking.nix
    ./nix.nix
  ];

  # Identify the user whose preferences nix-darwin manages.
  system.primaryUser = "leo";
  users.users.leo.home = "/Users/leo";

  # Record the source revision in the resulting system when available.
  system.configurationRevision = inputs.self.rev or inputs.self.dirtyRev or null;

  # Keep this at the version used when the hosts were first configured.
  # Changing it can alter compatibility defaults; it does not upgrade packages.
  system.stateVersion = 6;
}
