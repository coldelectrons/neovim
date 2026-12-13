{
  flake.nixvimModules.neovim = {

    # which-key groups
    extraConfigLua = ''
      require("which-key").add({
        { "<leader>u", group = "ui toggles/controls" },
        { "<leader>w", group = "window toggles/controls" },
      })
    '';

    extraConfigLuaPost = ''
      if vim.g.neovide then
        vim.keymap.set('n', '<C-s>', ':w<CR>') -- Save
        vim.keymap.set('v', '<C-c>', '"+y') -- Copy
        vim.keymap.set('n', '<C-v>', '"+P') -- Paste normal mode
        vim.keymap.set('v', '<C-v>', '"+P') -- Paste visual mode
        vim.keymap.set('c', '<C-v>', '<C-R>+') -- Paste command mode
        vim.keymap.set('i', '<C-v>', '<ESC>l"+Pli') -- Paste insert mode
        vim.keymap.set({ "n", "v" }, "<C-=>", ":lua vim.g.neovide_scale_factor = vim.g.neovide_scale_factor + 0.1<CR>")
        vim.keymap.set({ "n", "v" }, "<C-->", ":lua vim.g.neovide_scale_factor = vim.g.neovide_scale_factor - 0.1<CR>")
        vim.keymap.set({ "n", "v" }, "<C-0>", ":lua vim.g.neovide_scale_factor = 1<CR>")
      end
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
        # (lua "<leader>un" "Dismiss All Notifications" "Snacks.notifier.hide()")
        # (lua "<leader>ui" "Inspect Pos" "vim.show_pos()")
        # (lua "<leader>uI" "Inspect Tree" "vim.treesitter.inspect_tree()")
        # (cmd "<leader>ur" "Redraw / Clear hlsearch / Diff Update"
        #   "<cmd>nohlsearch<bar>diffupdate<bar>normal! <C-L><cr>"
        # )
        # FIXME these are untested and so far unused by me
        # (cmd "<A-Up>" "window move, upward" "<C-\\><C-N><C-w>k")
        # (cmd "<A-Down>" "window move, down" "<C-\\><C-N><C-w>j")
        # (cmd "<A-Left>" "window move, left" "<C-\\><C-N><C-w>h")
        # (cmd "<A-Right>" "window move, right" "<C-\\><C-N><C-w>l")
        # {
        #   mode = "i";
        #   key = "<A-j>";
        #   action = "<Esc>:m .+1<CR>==gi";
        #   options = {
        #     silent = true;
        #     desc = "move current line/block upward";
        #   };
        # }
        # {
        #   mode = "i";
        #   key = "<A-k>";
        #   action = "<Esc>:m .-2<CR>==gi";
        #   options = {
        #     silent = true;
        #     desc = "move current line/block downward";
        #   };
        # }
        (cmd "<A-j>" "move current line/block upward" "<Esc>:m .+1<CR>==gi")
        (cmd "<A-k>" "move current line/block downward" "<Esc>:m .-2<CR>==gi")
        (cmd "<C-h>" "better window movement, left" "<C-w>h")
        (cmd "<C-j>" "better window movement, down" "<C-w>j")
        (cmd "<C-k>" "better window movement, up" "<C-w>k")
        (cmd "<C-l>" "better window movement, right" "<C-w>l")
        (cmd "<C-Up>" "resize with arrows" ":resize -2<CR>")
        (cmd "<C-Down>" "resize with arrows" ":resize +2<CR>")
        (cmd "<C-Left>" "resize with arrows" ":vertical resize -2<CR>")
        (cmd "<C-Right>" "resize with arrows" ":vertical resize +2<CR>")
        (cmd "<leader>ws" "window [s]plit horizontally" "<C-W>s")
        (cmd "<leader>wv" "Window split [v]ertically" "<C-W>v")
        (cmd "<leader>wc" "Window split close" "<C-W>c")
        (cmd "<leader>ul" "ui toggle [l]ine-nr" "<cmd>set nu!<cr>")
        (cmd "<leader>ur" "ui toggle [r]elative-line-nr" "<cmd>set rnu!<cr>")
        (lua "<leader>uc" "ui toggle [c]ursorcolumn" "vim.opt_local.cursorcolumn = not vim.o.cursorcolumn")
        (lua "<leader>uC" "ui toggle [C]ursor{Line+Column}" ''
          vim.opt_local.cursorline = not vim.o.cursorline
          vim.opt_local.cursorcolumn = not vim.o.cursorcolumn
        '')
        (lua "<leader>us" "ui toggle [s]crolloff" "vim.o.scrolloff = vim.o.scrolloff ~= 999 and 999 or 10")
        # {
        #   key = "U";
        #     desc = "[U]N-undo (redo)";
        #   action = "<C-r>";
        # }
        # QOL
        # {
        #   key = "<C-c>";
        #     desc = "comment toggle";
        #   action = "gcc";
        # }
        # {
        #   mode = "x";
        #   key = "<C-c>";
        #     desc = "comment toggle";
        #   action = "gc";
        # }
        # {
        #   mode = "n";
        #   key = "<M-f>";
        #   action = "zR";
        #   options = {
        #     remap = true;
        #     desc = "open all folds";
        #   };
        # }
        # {
        #   mode = "n";
        #   key = "<leader>m";
        #   action = "<cmd>mes<cr>";
        #   options = {
        #     silent = true;
        #     desc = "[m]essages";
        #   };
        # }
        # {
        #   mode = "s";
        #   key = "<C-v>";
        #   action = "<C-o>P";
        #   options = {
        #     remap = true;
        #     desc = "S-mode Paste";
        #   };
        # }
        # {
        #   mode = "s";
        #   key = "<C-c>";
        #   action = "<C-o>y";
        #   options = {
        #     remap = true;
        #     desc = "S-mode yank";
        #   };
        # }
        # {
        #   mode = "s";
        #   key = "<C-x>";
        #   action = "<C-o>d";
        #   options = {
        #     remap = true;
        #     desc = "S-mode cut";
        #   };
        # }
        # {
        #   mode = "x";
        #   key = "<leader>y";
        #   action = ''"yy'';
        #   options = {
        #     desc = ''V-mode yank to "y'';
        #   };
        # }
        # {
        #   mode = "x";
        #   key = "<leader>p";
        #   action = ''"yp'';
        #   options = {
        #     desc = ''V-mode paste from "y'';
        #   };
        # }
        # {
        #   mode = "x";
        #   key = "<leader>d";
        #   action = ''"yd'';
        #   options = {
        #     desc = ''V-mode delete to "y'';
        #   };
        # }
        # {
        #   mode = "n";
        #   key = "<leader>p";
        #   action = ''"yp'';
        #   options = {
        #     desc = ''N-mode paste from "y'';
        #   };
        # }
        # {
        #   mode = [
        #     "x"
        #     "n"
        #   ];
        #   key = "<leader>P";
        #   action = "_dd<Esc>P";
        #   options = {
        #     desc = "delete->paste, no yank";
        #   };
        # }
      ];
  };
}
