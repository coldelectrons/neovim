_: {
  flake.nixvimModules.neovim = _: {
    plugins.tiny-glimmer.enable = true;
    # plugins.specs.enable = true; # WARN: no license or non-free
    # plugins.persistence.enable = true;

  };
}
