{
  description = "Richard's home-manager configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    unstable.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixvim = {
      url = "github:nix-community/nixvim/nixos-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      unstable,
      home-manager,
      nixvim,
      ...
    }:
    let
      mkHome =
        { system ? "x86_64-linux", modules }:
        let
          pkgs = import nixpkgs {
            inherit system;
            config.allowUnfree = true;
          };
        in
        home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          extraSpecialArgs = {
            inherit nixvim;
            unstable = unstable.legacyPackages.${system};
          };
          modules = [ self.homeModules.default ] ++ modules;
        };
    in
    {
      # Machine-agnostic modules: no username, home directory or git identity.
      # A private config imports this and adds its own host specifics.
      homeModules.default = ./home.nix;

      lib = { inherit mkHome; };

      # Named after $USER: the home-manager CLI auto-detects a flake.nix at
      # ~/.config/home-manager and looks up `homeConfigurations."$USER"`, so a
      # bare `home-manager switch` resolves it. `--flake .#richard` also works.
      homeConfigurations.richard = mkHome { modules = [ ./hosts/laptop.nix ]; };
    };
}
