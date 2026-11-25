_: {
  flake.nixvimModules.neovim = _: {
    plugins = {
      spider.enable = true;
    };
  };
}
