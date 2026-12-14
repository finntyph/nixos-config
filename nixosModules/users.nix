{ inputs, pkgs, ... }:
{
  programs.zsh.enable = true;

  users.users.finn = {
    isNormalUser = true;
    shell = pkgs.zsh;
    extraGroups = [
      "wheel"
      "input"
      "audio"
      "video"
      "dialout"
      "libvirtd"
    ];
  };

  home-manager = {
    backupFileExtension = "backup";
    overwriteBackup = true;
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = { inherit inputs; };
    users.finn = ../homeModules;
  };
}
