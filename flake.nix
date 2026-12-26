{
  description = "finn's NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    umbriel = {
      url = "github:noctalia-dev/umbriel";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    veadotube = {
      url = "github:koffydrop/veadotube-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    snes = {
      url = "git+https://git.sr.ht/~mulfok/snes-flakes";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # keeps its own nixpkgs so its binary cache matches
    nix-gaming.url = "github:fufexan/nix-gaming";

    # local files that live outside the repo
    wallpaper = {
      url = "file+file:///data/shared/Pictures/wallpapers/pokemon-village.jpg";
      flake = false;
    };
    veadotube-zip = {
      url = "file+file:///home/finn/nixos-config/pkgs/veadotube-mini.zip";
      flake = false;
    };
  };

  outputs =
    inputs@{ nixpkgs, ... }:
    {
      nixosConfigurations.typh = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        modules = [ ./configuration.nix ];
      };
    };
}
