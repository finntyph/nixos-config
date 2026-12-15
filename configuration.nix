{ config, ... }:
let
  inputs = import ./.tack { };

  pkgs = import inputs.nixpkgs-unstable.outPath {
    inherit (config.nixpkgs.hostPlatform) system;
    config.allowUnfree = true;
  };
in
{
  nixpkgs.pkgs = pkgs;

  _module.args = { inherit inputs; };

  imports = [
    ./hardware-configuration.nix
    ./nixosModules
    inputs.mango.nixosModules.mango
    inputs.stylix.nixosModules.stylix
    inputs.home-manager.nixosModules.home-manager
  ];

  system.stateVersion = "27.05";
}
