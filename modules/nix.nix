_: {
  flake.nixvimModules.neovim = _: {
    plugins = {
      direnv.enable = true;
      nix.enable = true;
      nix-develop.enable = true;
    };
  };
}
