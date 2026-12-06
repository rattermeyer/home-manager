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
    pkgs.lazyworktree
    pkgs.pre-commit
    pkgs.git-bug
    pkgs.git-lfs
    pkgs.git-ignore
    pkgs.gitui
    pkgs.git-standup
    pkgs.git-secrets
    pkgs.better-commits
    pkgs.gh
  ];
  programs.git = {
    enable = true;
    settings = {
        init.defaultBranch = "main";
        credential.helper = "store";
	gpg.format = "ssh";
	commit.gpgsign = "true";
        delta = {
          side-by-side = false;
        };
    };
    ignores = [
      "*~"
      "*.swp"
      ".env"
    ];
    lfs.enable = true;
  };
  programs.lazyworktree = {
    enable = true;
    enableZshIntegration = true;
    settings = {
      worktree_dir = "~/.local/share/worktrees";
      layout = "top";
    };
  };
}
