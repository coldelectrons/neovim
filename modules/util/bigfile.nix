_: {
  flake.nixvimModules.neovim = _: {
    plugins = {
      snacks = {
        enable = true;

        settings = {
          bigfile = {
            enabled = true;
            size = 1024 * 1024; # 1MB
          };
        };
      };
    };
  };
}
