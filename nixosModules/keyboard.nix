{ config, ... }:
let
  xkb = config.services.xserver.xkb;
in
{
  services.xserver.xkb = {
    extraLayouts.mtgap-custom = {
      description = "MTGAP (custom)";
      languages = [ "eng" ];
      symbolsFile = ./mtgap-custom.xkb;
    };
    layout = "mtgap-custom,us";
    options = "caps:backspace,grp:alts_toggle";
  };

  # TTYs
  console.useXkbConfig = true;

  # login screen
  services.displayManager.noctalia-greeter.settings.keyboard = {
    inherit (xkb) layout options;
  };

  # default for other Wayland compositors
  environment.sessionVariables = {
    XKB_DEFAULT_LAYOUT = xkb.layout;
    XKB_DEFAULT_OPTIONS = xkb.options;
  };
}
