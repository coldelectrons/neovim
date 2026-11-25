_: {
  flake.nixvimModules.neovim = _: {
    plugins = {
      nvim-autopairs = {
        enable = true;

        settings = {
          disable_filetype = ["TelescopePrompt"];
          check_ts = true; # tree_sitter
          map_cr = true; # TEST: buggy?
          fast_wrap = { };
        };
      };
    };
  };
}
