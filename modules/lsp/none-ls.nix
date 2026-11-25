_: {
  flake.nixvimModules.neovim = { lib, ... }: {
    plugins.none-ls = {
      enable = true;

      sources = {
        diagnostics = {
          deadnix.enable = true;
        };
      };
    };
  };
}
