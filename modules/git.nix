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
    user.name = "Richard Attermeyer";
    user.email = "richard.attermeyer@gmail.com";
    ignores = [
      "*~"
      "*.swp"
      ".env"
    ];
    lfs.enable = true;
    extraConfig = {
      init.defaultBranch = "main";
      credential.helper = "store";
      user.signkey = "23FAAEF94DD2561171593617239BFA2C2937DD25";
    };
  };
}
