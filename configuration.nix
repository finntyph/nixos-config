{
  config,
  lib,
  pkgs,
  ...
}:
let
  inputs = import ./.tack { };
in
{
  _module.args = { inherit inputs; };

  imports = [
    ./hardware-configuration.nix
    inputs.home-manager.nixosModules.default
    inputs.mango.nixosModules.mango
    ./nixosModules
  ];

  system.stateVersion = "27.05";
}
