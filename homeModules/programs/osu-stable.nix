{ config, pkgs, inputs, ... }:
{
  home.packages = [
    (inputs.nix-gaming.packages.${pkgs.stdenv.hostPlatform.system}.osu-stable.override {
      location = "${config.home.homeDirectory}/.local/share/osu-stable";
      preCommands = ''
        export WINE_ENABLE_ABS_TABLET_HACK=2
      '';
    })
  ];
}
