{ ... }:
{
  # Vendored verbatim instead of programs.zellij.settings: the TOML->KDL
  # generator drops the `plugins`/`load_plugins` blocks and the comments.
  xdg.configFile = {
    "zellij/config.kdl".source = ./zellij/config.kdl;
    "zellij/layouts/aide.kdl".source = ./zellij/layouts/aide.kdl;
    "zellij/layouts/demo.kdl".source = ./zellij/layouts/demo.kdl;
    "zellij/layouts/thirds.kdl".source = ./zellij/layouts/thirds.kdl;
  };
}
