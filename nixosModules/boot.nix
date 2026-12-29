{ pkgs, config, ... }:
{
  boot = {
    plymouth.enable = true;

    consoleLogLevel = 3;
    kernelParams = [
      "quiet"
      "rd.udev.log_level=3"
      "rd.systemd.show_status=auto"
    ];

    loader = {
      limine = {
        enable = true;
        maxGenerations = 3;
      };
      efi.canTouchEfiVariables = true;
      timeout = 3;
    };

    # zen kernel with mwprocapture override so it can build lol
    kernelPackages = pkgs.linuxPackages_zen.extend (final: prev: {
      mwprocapture = prev.mwprocapture.overrideAttrs (old: {
        makeFlags = old.makeFlags ++ final.kernelModuleMakeFlags;
      });
    });
    extraModulePackages = [
      config.boot.kernelPackages.gcadapter-oc-kmod
    ];
    kernelModules = [
      "gcadapter-oc"
    ];
  };
}
