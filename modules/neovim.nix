{
  config,
  pkgs,
  lib,
  ...
}:
{
  home.packages = [
  ];
  programs.neovim = {
    enable = true;
    plugins = [
      pkgs.vimPlugins.aerial-nvim
      {
        plugin = pkgs.vimPlugins.tokyonight-nvim;
        config = "colorscheme tokyonight";
      }
      pkgs.vimPlugins.dracula-nvim
      pkgs.vimPlugins.fugit2-nvim
      pkgs.vimPlugins.gitignore-nvim
      pkgs.vimPlugins.go-nvim
      pkgs.vimPlugins.markdown-nvim
      pkgs.vimPlugins.multicursor-nvim
      {
        plugin = pkgs.vimPlugins.toggleterm-nvim;
	config = ''lua require("toggleterm").setup()'';
      }
      pkgs.vimPlugins.nvim-java
      {
        plugin = pkgs.vimPlugins.nvim-surround;
        config = ''lua require("nvim-surround").setup()'';
      }
      pkgs.vimPlugins.nvim-web-devicons
      pkgs.vimPlugins.neo-tree-nvim
      pkgs.vimPlugins.plantuml-nvim
      pkgs.vimPlugins.telescope-nvim
      pkgs.vimPlugins.telescope-fzf-native-nvim
      pkgs.vimPlugins.telescope-file-browser-nvim
      pkgs.vimPlugins.typescript-nvim
      pkgs.vimPlugins.which-key-nvim
      pkgs.vimPlugins.fugitive
      # not working (?)
      {
        plugin = pkgs.vimPlugins.outline-nvim;
	config = ''lua require("outline").setup({})'';
      }


    ];
  };
}

