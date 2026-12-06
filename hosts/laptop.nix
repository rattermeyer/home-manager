{
  home.username = "richard";
  home.homeDirectory = "/home/richard";

  # Commit identity is per-machine: a work config overrides this with its own
  # address and signing key instead of inheriting the personal one.
  programs.git.settings.user = {
    name = "Richard Attermeyer";
    email = "richard.attermeyer@gmail.com";
    signingkey = "~/.ssh/id_ed25519_signing.pub";
  };
}
