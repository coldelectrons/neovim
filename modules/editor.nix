# Core editing behaviour: options, leader key, clipboard, filetype fixes and key discovery.
_: {
  flake.nixvimModules.neovim =
    { lib, ... }:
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
        maplocalleader = " ";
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
        statuscolumn = "%!v:lua.require'Snacks.statuscolumn'.get()";
      };

      # TODO: how does this work
      # # empty over SSH so OSC52 yank works; system clipboard otherwise.
      # clipboard.__raw = ''vim.env.SSH_CONNECTION and "" or "unnamedplus"'';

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
            # {
            #   __unkeyed-1 = "<leader>a";
            #   group = "AI";
            # }
            # {
            #   __unkeyed-1 = "<leader>c";
            #   group = "Code";
            # }
            # {
            #   __unkeyed-1 = "<leader>G";
            #   group = "Git";
            # }
            # {
            #   __unkeyed-1 = "<leader>o";
            #   group = "GitHub";
            # }
            # {
            #   __unkeyed-1 = "<leader>p";
            #   group = "Preview";
            # }
            # {
            #   __unkeyed-1 = "<leader>w";
            #   group = "Windows";
            # }
            # {
            #   __unkeyed-1 = "<leader>s";
            #   group = "Search and replace";
            # }
            # {
            #   __unkeyed-1 = "<leader>x";
            #   group = "Problems";
            # }
          ];
        };
      };

      # tmux-navigator: Ctrl+h/j/k/l moves between Neovim splits and tmux panes as if they were one grid
      # plugins.tmux-navigator.enable = true;

      # mini.pairs: types the closing bracket or quote for you
      plugins.mini-pairs.enable = true;

      extraConfigLua = ''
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
        vim.opt.completeopt:append("popup")

        vim.o.exrc = true -- loads ./{.nvim.lua|.nvimrc|.exrc} -- See `:h exrc`
      '';
    };
}
