{ pkgs, ... }:
{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    extraPackages = with pkgs; [
      nil
      nixfmt
      ripgrep
      fd
    ];

    plugins = with pkgs.vimPlugins; [
      nvim-treesitter.withAllGrammars
      telescope-nvim
    ];

    initLua = ''
      			vim.opt.tabstop = 4
      			vim.opt.shiftwidth = 0     -- 0 means "use tabstop"
      			vim.opt.softtabstop = -1   -- -1 means "use shiftwidth"
      			vim.opt.expandtab = false

      			-- stop the Python ftplugin from forcing spaces
      			vim.g.python_recommended_style = 0
      		'';
  };
}
