{ inputs, ... }:

{
  imports = [ ./nix.nix ];

  # Identify the user whose preferences nix-darwin manages.
  system.primaryUser = "leo";
  users.users.leo.home = "/Users/leo";

  # Enable the macOS application firewall on both machines.
  networking.applicationFirewall.enable = true;

  # Record the source revision in the resulting system when available.
  system.configurationRevision = inputs.self.rev or inputs.self.dirtyRev or null;

  # Explicitly migrated from 6 to 7 after checking the compatibility defaults.
  # This is not a package version and should not track release updates.
  system.stateVersion = 7;
}
