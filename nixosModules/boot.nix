{ pkgs, config, ... }:
{
  boot = {
    plymouth = {
      enable = true;
      theme = "bgrt";
    };

    consoleLogLevel = 3;
    kernelParams = [
      "quiet"
      "rd.udev.log_level=3"
      "rd.systemd.show_status=auto"
    ];

    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };

    kernelPackages = pkgs.linuxPackages_zen;
    extraModulePackages = [
      config.boot.kernelPackages.gcadapter-oc-kmod
      (config.boot.kernelPackages.mwprocapture.overrideAttrs (old: {
        makeFlags = old.makeFlags ++ config.boot.kernelPackages.kernelModuleMakeFlags;
      }))
    ];
    kernelModules = [
      "gcadapter-oc"
    ];
  };
}
