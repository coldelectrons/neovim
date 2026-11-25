_: {
  flake.nixvimModules.neovim = _: {
    plugins.flash = {
      enable = true;

      lazyLoad.settings.event = "DeferredUIEnter";

      settings = {
        modes = {
          char = {
            jump_labels = true;
          };
        };
        search = {
          exclude = [
            "notify"
            "cmp_menu"
            "noice"
            "flash_prompt"
            # "NeogitStatus"
            {
              __raw = ''
                function(win)
                  -- exclude non-focusable windows
                  return not vim.api.nvim_win_get_config(win).focusable
                end
              '';
            }
          ];
        };
      };
      luaConfig.post =
        # lua
        ''
          local flash = require("flash")
          vim.keymap.set({"n", "x", "o"}, "s", function() flash.jump()              end, { desc = "Flash" })
          vim.keymap.set({"n", "x", "o"}, "S", function() flash.treesitter()        end, { desc = "Flash Treesitter" })
          vim.keymap.set({"o"},           "r", function() flash.remote()            end, { desc = "Flash Remote" })
          vim.keymap.set({"o", "x"},      "R", function() flash.treesitter_search() end, { desc = "Flash Search" })
          vim.keymap.set({"c"},       "<C-s>", function() flash.toggle()            end, { desc = "Toggle Flash Search" })
        '';
    };
    keymaps = [
      {
        mode = [ "n" "x" "o" ];
        key = "<leader>Fs";
        action = "<cmd>lua flash.jump()<cr>";
        options.desc = "Flash jump";
      }
      {
        mode = [ "n" "x" "o" ];
        key = "<leader>FS";
        action = "<cmd>lua flash.treesitter()<cr>";
        options.desc = "Flash treesitter";
      }
    {
      key = "<leader>Fr";
      action = ''<cmd>lua require("flash").remote()<cr>'';
      mode = [ "o" ];
      options.desc = "Remote Flash";
    }
    {
      key = "<leader>FR";
      action.__raw = ''function() require("flash").treesitter_search() end'';
      mode = [
        "o"
      ];
      options.desc = "Treesitter Search";
    }
    {
      key = "<leader>Fl";
      action.__raw = ''
        function()
          require("flash").jump {
            search = { mode = 'search', max_length = 0 },
            label = { after = { 0, 0 } },
            pattern = '^',
          }
        end
      '';
      mode = [
        "n"
        "x"
        "o"
      ];
      options.desc = "Flash Line";
    }
    ];
  };
}
