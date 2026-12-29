{ ... }:
{
  # AMD GPU drivers
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  # MWProCapture drivers
  hardware.mwProCapture.enable = true;
  
  hardware.bluetooth.enable = true;
  services.upower.enable = true;
  services.power-profiles-daemon.enable = true;

  # Shared data partition
  fileSystems."/data" = {
    device = "/dev/disk/by-uuid/c9a698ba-66e8-4310-abc9-4499c99f66c8";
    fsType = "btrfs";
    options = [ "noatime" "compress=zstd" "nofail" ];
  };

  # Secondary media drive (device/fsType inherited from hardware-configuration.nix)
  fileSystems."/home/finn/media".options = [
    "users"
    "nofail"
    "exec"
  ];
}
