{ pkgs, ... }:
{
  services.easyeffects.enable = true;
  systemd.user.services.easyeffects.Unit.X-SwitchMethod = "keep-old";

  # Set hardware capture gain at login (relies on system hardware.alsa.enablePersistence
  # instead of a competing per-user alsactl restore service).
  # Tip: replace `-c 0` with your card name from `/proc/asound/cards` if card indices swap.
  systemd.user.services.mic-gain = {
    Unit = {
      Description = "Set hardware mic capture gain";
      After = [
        "pipewire.service"
        "wireplumber.service"
      ];
    };
    Service = {
      Type = "oneshot";
      ExecStart = "${pkgs.alsa-utils}/bin/amixer -c 0 sset Capture 2";
    };
    Install.WantedBy = [ "default.target" ];
  };
}
