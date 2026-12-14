{
  ...
}:
let
  inputs = import ./.tack { };
in
{
  _module.args = { inherit inputs; };

  imports = [
    ./hardware-configuration.nix
    <home-manager/nixos>
    inputs.mango.nixosModules.mango

    inputs.stylix.nixosModules.stylix
    ./nixosModules
  ];

  system.stateVersion = "27.05";
}
