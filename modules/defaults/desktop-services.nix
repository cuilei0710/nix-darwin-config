{ ... }:

{
  # Keep Finder metadata off network shares and USB volumes.
  system.defaults.desktopservices = {
    DSDontWriteNetworkStores = true;
    DSDontWriteUSBStores = true;
  };
}
