_: {
  flake.nixvimModules.neovim = _: {
    plugins = {
      navic = {
        enable = true;
        settings = {
          highlight = true;
          separator = "  ";

          lsp = {
            autoAttach = true;

            preference = [ "nixd" ];
          };
        };
      };
    };
  };
}
