{ pkgs, inputs, ... }:
{
  environment.systemPackages = [
      inputs.snes.packages."x86_64-linux".sni
      inputs.snes.packages."x86_64-linux".snitch
      pkgs.fuzzel
      pkgs.git
      pkgs.grim
      pkgs.perl
      pkgs.slurp
      pkgs.sway-contrib.grimshot
      pkgs.ungoogled-chromium
      pkgs.virt-manager
      pkgs.wget
    ];
    
  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  programs.gamemode.enable = true;

  programs.nix-ld = {
    enable = true;
  };
}
