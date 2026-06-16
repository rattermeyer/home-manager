{
  config,
  pkgs,
  lib,
  ...
}:
{
  home.packages = [
    # Git related stuff
    pkgs.lazygit
    pkgs.pre-commit
    pkgs.git-bug
    pkgs.git-lfs
    pkgs.git-ignore
    pkgs.gitui
    pkgs.git-standup
    pkgs.git-secrets
    pkgs.better-commits
  ];
  programs.git = {
    enable = true;
    settings = {
        user = {
	    name = "Richard Attermeyer";
            email = "richard.attermeyer@gmail.com";
	};
        init.defaultBranch = "main";
        credential.helper = "store";
        user.signkey = "23FAAEF94DD2561171593617239BFA2C2937DD25";
        delta = {
          side-by-side = true;
        };
    };
    ignores = [
      "*~"
      "*.swp"
      ".env"
    ];
    lfs.enable = true;
  };
}
