{ pkgs, deviceName, ... }:

{
  # Install git-annex for managing large files.
  home.packages = [ pkgs.unstable.git-annex ];

  programs.git = {
    # Manage Git and its user configuration through Home Manager.
    enable = true;

    settings = {
      # Normalize line endings and optimize file status checks.
      core = {
        autocrlf = "input";
        quotepath = false;
        untrackedCache = true;
      };

      # Name new repositories' first branch main.
      init.defaultBranch = "main";

      # Identify commits by the machine that created them.
      user = {
        email = "cuilei0710@qq.com";
        name = "Penelope Liones (${deviceName})";
      };

      # Remove stale remote-tracking branches.
      fetch.prune = true;

      # Disable parallel index loading to reduce CPU spikes.
      index.threads = 1;

      # Manage large files with git-annex using manual LAN synchronization.
      annex = {
        largefiles = "largerthan=10mb";
        supportunlocked = false;
        autocommit = false;
      };
    };
  };
}
