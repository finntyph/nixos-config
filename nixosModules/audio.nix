{ pkgs, ... }:
{
  # ALSA mixer tools (alsamixer, amixer, alsactl)
  environment.systemPackages = with pkgs; [ alsa-utils ];

  # Persist ALSA mixer state (restored at boot, stored at shutdown)
  hardware.alsa.enablePersistence = true;

  # PipeWire sound server (required by EasyEffects)
  services.pipewire = {
    enable = true;
    pulse.enable = true;

    wireplumber.extraConfig."51-alsa-soft-mixer" = {
      "monitor.alsa.rules" = [
        {
          matches = [ { "device.name" = "~alsa_card.*"; } ];
          actions.update-props = {
            "api.alsa.soft-mixer" = true;
          };
        }
      ];
    };

    # Note: Fixed 128-sample quantum gives lowest latency (great for osu!),
    # at the cost of higher idle CPU wakeups for general audio.
    extraConfig.pipewire."92-low-latency" = {
      "context.properties" = {
        "default.clock.rate" = 48000;
        "default.clock.quantum" = 128;
        "default.clock.min-quantum" = 128;
        "default.clock.max-quantum" = 128;
      };
    };

    extraConfig.pipewire-pulse."92-low-latency" = {
      "pulse.properties" = {
        "pulse.min.req" = "128/48000";
        "pulse.default.req" = "128/48000";
        "pulse.max.req" = "128/48000";
        "pulse.min.quantum" = "128/48000";
        "pulse.max.quantum" = "128/48000";
      };

      "stream.properties" = {
        "node.latency" = "128/48000";
        "resample.quality" = 1;
      };
    };
  };

  security.rtkit.enable = true;
}
