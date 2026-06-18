{ pkgs, lib, ... }:
let
  nixvim = import (builtins.fetchGit {
    url = "https://github.com/nix-community/nixvim";
    # If you are not running an unstable channel of nixpkgs, select the corresponding branch of Nixvim.
    ref = "nixos-25.11";
  });
in
{
  imports = [
    # For Home Manager
    nixvim.homeModules.nixvim
    ./plugins
    ./options.nix
  ];

  programs.nixvim = {
    enable = true;
    viAlias = true;
    vimAlias = true;

    luaLoader.enable = true;
    defaultEditor = true;
  };
}
