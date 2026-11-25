_: {
  flake.nixvimModules.neovim = _: {
    plugins.tiny-glimmer.enable = true;
    plugins.specs = {
      enable = true;
    };
    plugins.persistence.enable = true;

  };
}
