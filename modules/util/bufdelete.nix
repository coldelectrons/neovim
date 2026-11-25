_: {
  flake.nixvimModules.neovim = _: {
    plugins = {
      snacks = {
        enable = true;

        settings = {
          bufdelete.enabled = true;
        };
      };
    };

    keymaps = [
      {
        mode = "n";
        key = "<leader>bd";
        action = ''<cmd>lua Snacks.bufdelete.delete()<cr>'';
        options = {
          desc = "Close (delete) buffer";
        };
      }
      {
        mode = "n";
        key = "<leader>bc";
        action = ''<cmd>lua Snacks.bufdelete.other()<cr>'';
        options = {
          desc = "Close all buffers but current";
        };
      }
      {
        mode = "n";
        key = "<leader>bC";
        action = ''<cmd>lua Snacks.bufdelete.all()<cr>'';
        options = {
          desc = "Close all buffers";
        };
      }
    ];
  };
}
