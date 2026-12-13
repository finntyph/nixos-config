{ pkgs, ... }:

{
  programs.yazi = {
    enable = true;
    enableZshIntegration = true;
    
    # 1. Install the compress plugin from nixpkgs
    plugins = {
      inherit (pkgs.yaziPlugins) compress;
    };

    # 2. Provide underlying CLI archivers so Yazi can access them in PATH
    extraPackages = with pkgs; [
      zip
      p7zip
      gnutar
      zstd
      xz
    ];

    # 3. Bind a key (e.g., 'c' -> 'a' for "compress archive")
    keymap = {
      mgr.prepend_keymap = [
        {
          on = [ "c" "a" ];
          run = "plugin compress";
          desc = "Archive selected files";
        }
      ];
    };
  };
}
