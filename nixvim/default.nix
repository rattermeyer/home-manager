{ pkgs, lib, nixvim, ... }:
{
  imports = [
    # For Home Manager
    nixvim.homeModules.default
    ./plugins
    ./options.nix
  ];

  programs.nixvim = {
    enable = true;
    # Reuse the host's pkgs instance instead of building a second one from
    # nixvim's pinned nixpkgs: keeps `config.allowUnfree` and halves eval.
    nixpkgs.useGlobalPackages = true;
    viAlias = true;
    vimAlias = true;

    luaLoader.enable = true;
    defaultEditor = true;
  };
}
