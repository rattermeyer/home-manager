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
      pkgs.vimPlugins.editorconfig-nvim
      pkgs.vimPlugins.fugit2-nvim
      pkgs.vimPlugins.gitignore-nvim
      pkgs.vimPlugins.go-nvim
      pkgs.vimPlugins.markdown-nvim
      pkgs.vimPlugins.multicursor-nvim
      pkgs.vimPlugins.nvim-java
      pkgs.vimPlugins.nvim-surround
      pkgs.vimPlugins.nvim-web-devicons
      pkgs.vimPlugins.neo-tree-nvim
      pkgs.vimPlugins.outline-nvim
      pkgs.vimPlugins.plantuml-nvim
      pkgs.vimPlugins.telescope-nvim
      pkgs.vimPlugins.telescope-fzf-native-nvim
      pkgs.vimPlugins.telescope-file-browser-nvim
      pkgs.vimPlugins.toggleterm-nvim
      pkgs.vimPlugins.typescript-nvim
      pkgs.vimPlugins.which-key-nvim
      pkgs.vimPlugins.fugitive

    ];
    #extraConfig = ''
    #  colorscheme tokyonight
    #'';
  };
}

