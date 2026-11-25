# Core editing behaviour: options, leader key, clipboard, filetype fixes and key discovery.
_: {
  flake.nixvimModules.neovim = { lib, ...}:
  let
    inherit (lib.nixvim) mkRaw;
  in
  {
    # `vi` and `vim` also open this Neovim
    viAlias = true;
    vimAlias = true;

    # Leader keys
    globals = {
      mapleader = " "; # Space starts every custom shortcut
      maplocalleader = "\\";
      tex_flavor = "latex"; # Treat .tex files as LaTeX, not plain TeX
    };

    # Editor options
    opts = {
      number = true;
      relativenumber = true; # Numbers count from the cursor, so jumps like 5j are easy to read
      ruler = true;
      signcolumn = "yes"; # Always keep the sign gutter so git/diagnostic marks don't shift the text
      cursorline = true;
      # colorcolumn = [ "100" "-1" ];
      wrap = true; # Soft-wrap long lines
      linebreak = true; # Wrap at word boundaries
      breakindent = true; # Wrapped lines keep their indentation
      expandtab = true;
      shiftwidth = 2;
      tabstop = 2;
      ignorecase = true;
      smartcase = true; # Search becomes case-sensitive only when the pattern has capitals
      splitright = true;
      splitbelow = true;
      scrolloff = 8;
      undofile = true; # Undo history survives closing the file
      updatetime = 250; # Faster hover/blame refresh
      confirm = true; # Ask to save instead of refusing to quit
      foldlevelstart = 99; # Open files with every fold expanded
      termguicolors = true;
      mouse = "a";
      laststatus = 3;
      winborder = "rounded";
    };

    # Yank and paste through the Wayland system clipboard
    clipboard = {
      register = "unnamedplus";
      providers.wl-copy.enable = true;
    };

    # Filetypes Neovim detects wrongly or not at all
    filetype = {
      filename = {
        "poetry.lock" = "toml";
      };
    };

      # ## enable lazy loading
      plugins.lz-n = {
        enable = true;
      };
      plugins.lzn-auto-require.enable = true;

    # which-key: after pressing a prefix like <Space>, g or z, shows every key that can follow and what it does
    plugins.which-key = {
      enable = true;
      settings = {
        preset = "modern";
        spec = [
          {
            __unkeyed-1 = "<leader>a";
            group = "AI";
          }
          {
            __unkeyed-1 = "<leader>b";
            group = "Buffers";
          }
          {
            __unkeyed-1 = "<leader>c";
            group = "Code";
          }
          {
            __unkeyed-1 = "<leader>f";
            group = "Find";
          }
          {
            __unkeyed-1 = "<leader>G";
            group = "Git";
          }
          {
            __unkeyed-1 = "<leader>o";
            group = "GitHub";
          }
          {
            __unkeyed-1 = "<leader>p";
            group = "Preview";
          }
          {
            __unkeyed-1 = "<leader>w";
            group = "Windows";
          }
          {
            __unkeyed-1 = "<leader>s";
            group = "Search and replace";
          }
          {
            __unkeyed-1 = "<leader>u";
            group = "Toggles";
          }
          {
            __unkeyed-1 = "<leader>x";
            group = "Problems";
          }
        ];
      };
    };

    # tmux-navigator: Ctrl+h/j/k/l moves between Neovim splits and tmux panes as if they were one grid
    plugins.tmux-navigator.enable = true;

    # mini.pairs: types the closing bracket or quote for you
    plugins.mini-pairs.enable = true;

    keymaps = [
      {
        mode = "n";
        key = "<Esc>";
        action = "<cmd>nohlsearch<CR>";
        options.desc = "Clear search highlight";
      }
      {
        mode = "n";
        key = "<leader>bd";
        action = "<cmd>bdelete<CR>";
        options.desc = "Delete buffer";
      }
      {
        mode = "n";
        key = "<leader>bn";
        action = "<cmd>:bnext<cr>";
        options = {
          silent = true;
          desc = "Next buffer";
        };
      }
      {
        mode = "n";
        key = "<leader>bp";
        action = "<cmd>:bprevious<cr>";
        options = {
          silent = true;
          desc = "Previous buffer";
        };
      }
      {
        mode = "n";
        key = "<leader>uw";
        action = "<cmd>set wrap!<CR>";
        options.desc = "Toggle line wrap";
      }
      {
        mode = "n";
        key = "<leader>qr";
        action = "<cmd>restart<cr>";
        options = {
          desc = "quick restart";
        };
      }
      {
        mode = "n";
        key = "<leader>qw";
        action = "<cmd>wa<cr>";
        options = {
          desc = "quick write all";
        };
      }
      {
        mode = "n";
        key = "<leader>qq";
        action = "<cmd>qa<cr>";
        options = {
          desc = "quick quit all";
        };
      }
      {
        mode = "n";
        key = "<leader>ch";
        action = "<cmd>noh<cr>";
        options = {
          silent = true;
          desc = "Clear highlight";
        };
      }
      {
        mode = "n";
        key = "<leader>cs";
        action = ''<cmd>let @/=""<cr>'';
        options = {
          silent = true;
          desc = "Clear search";
        };
      }
      {
        mode = "n";
        key = "<A-Up>";
        action = ''<C-\\><C-N><C-w>k'';
        options = {
          silent = true;
          desc = "window move, upward";
        };
      }
      {
        mode = "n";
        key = "<A-Down>";
        action = ''<C-\\><C-N><C-w>j'';
        options = {
          silent = true;
          desc = "window move, down";
        };
      }
      {
        mode = "n";
        key = "<A-Left>";
        action = ''<C-\\><C-N><C-w>h'';
        options = {
          silent = true;
          desc = "window move, left";
        };
      }
      {
        mode = "n";
        key = "<A-Right>";
        action = ''<C-\\><C-N><C-w>l'';
        options = {
          silent = true;
          desc = "window move, right";
        };
      }
      {
        mode = "i";
        key = "<A-j>";
        action = ''<Esc>:m .+1<CR>==gi'';
        options = {
          silent = true;
          desc = "move current line/block upward";
        };
      }
      {
        mode = "i";
        key = "<A-k>";
        action = ''<Esc>:m .-2<CR>==gi'';
        options = {
          silent = true;
          desc = "move current line/block downward";
        };
      }
      {
        mode = "n";
        key = "<A-j>";
        action = ''<Esc>:m .+1<CR>==gi'';
        options = {
          silent = true;
          desc = "move current line/block upward";
        };
      }
      {
        mode = "n";
        key = "<A-k>";
        action = ''<Esc>:m .-2<CR>==gi'';
        options = {
          silent = true;
          desc = "move current line/block downward";
        };
      }
      {
        mode = "n";
        key = "<C-h>";
        action = ''<C-w>h'';
        options = {
          silent = true;
          desc = "better window movement";
        };
      }
      {
        mode = "n";
        key = "<C-j>";
        action = ''<C-w>j'';
        options = {
          silent = true;
          desc = "better window movement";
        };
      }
      {
        mode = "n";
        key = "<C-k>";
        action = ''<C-w>k'';
        options = {
          silent = true;
          desc = "better window movement";
        };
      }
      {
        mode = "n";
        key = "<C-l>";
        action = ''<C-w>l'';
        options = {
          silent = true;
          desc = "better window movement";
        };
      }
      {
        mode = "n";
        key = "<C-Up>";
        action = '':resize -2<CR>'';
        options = {
          silent = true;
          desc = "resize with arrows";
        };
      }
      {
        mode = "n";
        key = "<C-Down>";
        action = '':resize +2<CR>'';
        options = {
          silent = true;
          desc = "resize with arrows";
        };
      }
      {
        mode = "n";
        key = "<C-Left>";
        action = '':vertical resize -2<CR>'';
        options = {
          silent = true;
          desc = "resize with arrows";
        };
      }
      {
        mode = "n";
        key = "<C-Right>";
        action = '':vertical resize +2<CR>'';
        options = {
          silent = true;
          desc = "resize with arrows";
        };
      }
      {
        mode = "n";
        key = "<leader>ws";
        action = ''<C-W>s'';
        options = {
          silent = true;
          desc = "window [s]plit horizontally";
        };
      }
      {
        mode = "n";
        key = "<leader>wv";
        action = ''<C-W>v'';
        options = {
          silent = true;
          desc = "Window split [v]ertically";
        };
      }
      {
        mode = "n";
        key = "<leader>wc";
        action = ''<C-W>c'';
        options = {
          silent = true;
          desc = "Window split close";
        };
      }
      {
        mode = "n";
        key = "<leader>uw";
        action = ''<cmd>set wrap!<cr>'';
        options = {
          desc = "ui toggle [w]rap";
        };
      }
      {
        mode = "n";
        key = "<leader>ul";
        action = ''<cmd>set nu!<cr>'';
        options = {
          desc = "ui toggle [l]ine-nr";
        };
      }
      {
        mode = "n";
        key = "<leader>ur";
        action = ''<cmd>set rnu!<cr>'';
        options = {
          desc = "ui toggle [r]elative-line-nr";
        };
      }
      {
        mode = "n";
        key = "<leader>uc";
        action = mkRaw ''
          function()
            vim.opt_local.cursorcolumn = not vim.o.cursorcolumn
            end
        '';
        options = {
          desc = "ui toggle [c]ursorcolumn";
        };
      }
      {
        mode = "n";
        key = "<leader>uC";
        action = mkRaw ''
          function()
            vim.opt_local.cursorline = not vim.o.cursorline
            vim.opt_local.cursorcolumn = not vim.o.cursorcolumn
          end
        '';
        options = {
          desc = "ui toggle [C]ursor{Line+Column}";
        };
      }
      {
        mode = "n";
        key = "<leader>us";
        action = mkRaw ''
          function()
            vim.o.scrolloff = vim.o.scrolloff ~= 999 and 999 or 10
          end
        '';
        options = {
          desc = "ui toggle [s]crolloff";
        };
      }
      {
        mode = "n";
        key = "U";
        action = ''<C-r>'';
        options = {
          desc = "[U]N-undo (redo)";
        };
      }
      # QOL
      {
        mode = "n";
        key = "<C-c>";
        action = ''gcc'';
        options = {
          remap = true;
          desc = "comment toggle";
        };
      }
      {
        mode = "x";
        key = "<C-c>";
        action = ''gc'';
        options = {
          remap = true;
          desc = "comment toggle";
        };
      }
      {
        mode = "n";
        key = "<M-f>";
        action = ''zR'';
        options = {
          remap = true;
          desc = "open all folds";
        };
      }
      {
        mode = "n";
        key = "<leader>m";
        action = ''<cmd>mes<cr>'';
        options = {
          silent = true;
          desc = "[m]essages";
        };
      }
      {
        mode = "s";
        key = "<C-v>";
        action = ''<C-o>P'';
        options = {
          remap = true;
          desc = "S-mode Paste";
        };
      }
      {
        mode = "s";
        key = "<C-c>";
        action = ''<C-o>y'';
        options = {
          remap = true;
          desc = "S-mode yank";
        };
      }
      {
        mode = "s";
        key = "<C-x>";
        action = ''<C-o>d'';
        options = {
          remap = true;
          desc = "S-mode cut";
        };
      }
      {
        mode = "x";
        key = "<leader>y";
        action = ''"yy'';
        options = {
          desc = ''V-mode yank to "y'';
        };
      }
      {
        mode = "x";
        key = "<leader>p";
        action = ''"yp'';
        options = {
          desc = ''V-mode paste from "y'';
        };
      }
      {
        mode = "x";
        key = "<leader>d";
        action = ''"yd'';
        options = {
          desc = ''V-mode delete to "y'';
        };
      }
      {
        mode = "n";
        key = "<leader>p";
        action = ''"yp'';
        options = {
          desc = ''N-mode paste from "y'';
        };
      }
      {
        mode = [ "x" "n" ];
        key = "<leader>P";
        action = ''_dd<Esc>P'';
        options = {
          desc = ''delete->paste, no yank'';
        };
      }
    ];

    extraConfigLua = ''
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


      require("vim._core.ui2").enable({
        msg = { -- Options related to the message module.
          ---@type string|table<string, 'cmd'|'msg'|'pager'> Default message target
          ---or table mapping |ui-messages| kinds, triggers and IDs to a target.
          ---Table keys are are matched as a Lua pattern to the message ID. 'default'
          ---mapping applies to any omitted kind: { default = 'cmd', progress = 'msg' }.
          targets = "cmd",
          cmd = { -- Options related to messages in the cmdline window.
            -- Maximum height (rows if >=1, or % of 'lines' if <1) of messages expanded
            -- beyond 'cmdheight'; 0.999 for full height.
            height = 0.5,
          },
          dialog = { -- Options related to dialog window.
            height = 0.5, -- Maximum height.
          },
          msg = { -- Options related to msg window.
            height = 0.5, -- Maximum height.
            timeout = 4000, -- Time a message is visible in the message window.
          },
          pager = { -- Options related to message window.
            height = 0.999, -- Maximum height.
          },
        },
      })

      local progress = vim.ui.progress_status()
      vim.o.completeopt:append("popup")

      vim.o.exrc = true -- loads ./{.nvim.lua|.nvimrc|.exrc} -- See `:h exrc`
    '';
  };
}
