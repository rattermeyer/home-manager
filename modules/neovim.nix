{
  config,
  pkgs,
  lib,
  ...
}:
let
  nixvim = import (
    builtins.fetchGit {
      url = "https://github.com/nix-community/nixvim";
      ref = "main";
    }
  );
in
{
  imports = [
    nixvim.homeModules.nixvim
  ];

  programs.nixvim = {
    enable = true;
    opts = {
      number = true;
      shiftwidth = 2;
      completeopt = [
        "menu"
        "menuone"
        "noselect"
      ];
      termguicolors = true;
    };
    nixpkgs.buildPlatform = {
      system = "x86_64-linux";
    };
    nixpkgs.hostPlatform = {
      system = "x86_64-linux";
    };
    colorschemes.tokyonight.enable = true;
    plugins.lightline.enable = true;
    plugins.nvim-surround.enable = true;
    plugins.airline.enable = true;
    plugins.neo-tree.enable = true;
    plugins.aerial.enable = true;
    plugins.fugitive.enable = true;
    plugins.fugit2.enable = true;
    plugins.toggleterm.enable = true;
    plugins.nix.enable = true;

  };
}
