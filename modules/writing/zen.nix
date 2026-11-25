_: {
  flake.nixvimModules.neovim = _: {
    plugins = {
      snacks = {
        enable = true;

        settings = {
          zen.enabled = true;
        };
      };
    };

    keymaps = [
      {
        mode = "n";
        key = "<leader>uz";
        action = ''<cmd>lua require("Snacks").zen()<CR>'';
        options = {
          desc = "ui toggle zen mode";
        };
      }
    ];
  };
}
