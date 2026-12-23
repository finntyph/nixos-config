{ inputs, ... }:
{
  nix = {
    nixPath = [
      "nixpkgs=${inputs.nixpkgs-unstable.outPath}"
      "nixos-config=/home/finn/nixos-config/configuration.nix"
    ];
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      auto-optimise-store = true;

      substituters = [ "https://nix-gaming.cachix.org" ];
      trusted-public-keys = [ "nix-gaming.cachix.org-1:nbjlureqMbRAxR1gJ/f3hxemL9svXaZF/Ees8vCUUs4=" ];
    };
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 14d";
    };
  };

  programs.tack.enable = true;
}
