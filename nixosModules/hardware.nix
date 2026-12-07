{ ... }:
{
  # AMD GPU drivers
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  hardware.bluetooth.enable = true;
  services.upower.enable = true;
  services.power-profiles-daemon.enable = true;

  # Secondary media drive (device/fsType inherited from hardware-configuration.nix)
  fileSystems."/home/finn/media".options = [
    "users"
    "nofail"
    "exec"
  ];
}
