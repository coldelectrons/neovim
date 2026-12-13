{
  flake.nixvimModules.neovim = {

    # which-key groups
    extraConfigLua = ''
      require("which-key").add({
        -- expand: live-list the open buffers in the <leader>b menu
        { "<leader>b", group = "buffer", expand = function() return require("which-key.extras").expand.buf() end },
      })
    '';

    extraConfigLuaPost = ''
      -- re-sort bufferline after a session restore adds buffers en masse
      vim.api.nvim_create_autocmd({ "BufAdd", "BufDelete" }, {
        callback = function()
          vim.schedule(function() pcall(nvim_bufferline) end)
        end,
      })
    '';

    keymaps =
      let
        lua = key: desc: body: {
          inherit key;
          mode = "n";
          action.__raw = "function() ${body} end";
          options.desc = desc;
        };
        cmd = key: desc: command: {
          inherit key;
          mode = "n";
          action = command;
          options = {
            silent = true;
            inherit desc;
          };
        };
      in
      [
        (cmd "H" "Prev Buffer" "<cmd>BufferLineCyclePrev<cr>")
        (cmd "L" "Next Buffer" "<cmd>BufferLineCycleNext<cr>")
        (cmd "[b" "Prev Buffer" "<cmd>BufferLineCyclePrev<cr>")
        (cmd "]b" "Next Buffer" "<cmd>BufferLineCycleNext<cr>")
        (cmd "[B" "Move buffer prev" "<cmd>BufferLineMovePrev<cr>")
        (cmd "]B" "Move buffer next" "<cmd>BufferLineMoveNext<cr>")
        (lua "<leader>bd" "Delete Buffer" "Snacks.bufdelete()")
        (lua "<leader>bo" "Delete Other Buffers" "Snacks.bufdelete.other()")
        (lua "<leader>bi" "Delete Invisible Buffers" "Snacks.bufdelete.invisible()")
        (cmd "<leader>bb" "Switch to Other Buffer" "<cmd>e #<cr>")
        (cmd "<leader>`" "Switch to Other Buffer" "<cmd>e #<cr>")
        (cmd "<leader>bD" "Delete Buffer and Window" "<cmd>bd<cr>")
        (cmd "<leader>bp" "Toggle Pin" "<cmd>BufferLineTogglePin<cr>")
        (cmd "<leader>bP" "Delete Non-Pinned Buffers" "<cmd>BufferLineGroupClose ungrouped<cr>")
        (cmd "<leader>br" "Delete Buffers to the Right" "<cmd>BufferLineCloseRight<cr>")
        (cmd "<leader>bl" "Delete Buffers to the Left" "<cmd>BufferLineCloseLeft<cr>")
        (cmd "<leader>bj" "Pick Buffer" "<cmd>BufferLinePick<cr>")
      ];
  };
}
