_: {
  flake.nixvimModules.neovim = _: {
    plugins = {
      navbuddy = {
        enable = true;
        settings = {
          lsp = {
            auto_attach = true;
          };
        };
      };
    };
  };
}
