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
      pkgs.vimPlugins.coc-nvim
      pkgs.vimPlugins.coc-cmake
      pkgs.vimPlugins.coc-clangd
      pkgs.vimPlugins.coc-yaml
      pkgs.vimPlugins.dracula-nvim
      pkgs.vimPlugins.fugit2-nvim
      pkgs.vimPlugins.gitignore-nvim
      pkgs.vimPlugins.go-nvim
      pkgs.vimPlugins.lualine-nvim
	  # TODO: evaluate git-prompt-lualine-nvim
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
      pkgs.vimPlugins.telescope-live-grep-args-nvim
      pkgs.vimPlugins.telescope-ast-grep-nvim
      pkgs.vimPlugins.nvim-treesitter
      pkgs.vimPlugins.nvim-treesitter-textobjects
      pkgs.vimPlugins.nvim-treesitter-parsers.cmake
      pkgs.vimPlugins.nvim-treesitter-parsers.cpp
      pkgs.vimPlugins.typescript-nvim
      pkgs.vimPlugins.which-key-nvim
      pkgs.vimPlugins.fugitive
      pkgs.vimPlugins.vim-sneak
      # not working (?)
      {
        plugin = pkgs.vimPlugins.outline-nvim;
	config = ''lua require("outline").setup({})'';
      }
    ];
    extraConfig = ''
      set number
      set cursorline
      syntax on
    '';
    extraLuaConfig = ''
      vim.g.mapleader = " "

      vim.keymap.set("n", "<leader>st", function()
        local token = vim.fn.expand("<cword>")
        require("telescope.builtin").live_grep({
          default_text = token,
        })
      end, { desc = "Search project for token under cursor" })
    '';
    programs.neovim = {
      enable = true;
    };
  };
}

