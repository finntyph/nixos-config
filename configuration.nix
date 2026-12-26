{ inputs, ... }:
{
  imports = [
    ./hardware-configuration.nix
    ./nixosModules
    inputs.stylix.nixosModules.stylix
    inputs.home-manager.nixosModules.home-manager
    inputs.umbriel.nixosModules.default
  ];

  nixpkgs.config.allowUnfree = true;

  system.stateVersion = "27.05";
}
