{ pkgs, ... }:

{
  networking.hostName = "laptop";

  # NVIDIA Prime hybrid graphics offloading
  hardware.nvidia.prime = {
    offload = {
      enable = true;
      enableOffloadCmd = true;
    };

    # Make sure to use the correct Bus ID values for your system!
    nvidiaBusId = "PCI:1:0:0";
    amdgpuBusId = "PCI:7:0:0";
  };

  # Power saving
  powerManagement.enable = true;
  services.power-profiles-daemon.enable = true;

  # Suspend-then-hibernate on lid close: firmware has no S3, and s2idle
  # drains battery (~2%/h). Disk swap holds the hibernate image (S4).
  # NOTE: zram (common.nix, priority 100) stays the preferred paging
  # swap; this disk swapfile exists for the hibernation image.
  swapDevices = [
    {
      device = "/var/swapfile";
      size = 40960; # MiB (40 GiB); RAM is 38 GiB, hibernate image_size ~16 GiB
    }
  ];
  services.logind.settings.Login = {
    HandleLidSwitch = "suspend-then-hibernate";
    HandleLidSwitchExternalPower = "suspend-then-hibernate";
  };
  # After 20 min suspended (lid already closed), transition to hibernate
  # so s2idle drain (~2%/h) stops. Short closes resume instantly.
  systemd.sleep.settings.Sleep.HibernateDelaySec = "20min";

  environment.systemPackages = with pkgs; [
    heroic
  ];
}