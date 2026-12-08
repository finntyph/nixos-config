{ pkgs, ... }:

{
  programs.helix = {
    enable = true;
    defaultEditor = true;

    settings = {
      theme = "matugen";
      editor = {
        line-number = "relative";
        cursorline = true;
        true-color = true;
        lsp.display-messages = true;
      };
    };

    # Example LSPs available globally to Helix
    extraPackages = with pkgs; [
      nixd
      nil
    ];
  };
}
