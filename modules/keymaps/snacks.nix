{
  flake.nixvimModules.neovim = {

    # which-key groups
    extraConfigLua = ''
      require("which-key").add({
        { "<leader>u", group = "ui" },
        { "<leader>f", group = "find" },
        { "<leader>s", group = "search" },
        { "<leader>G", group = "Git" },
      })
    '';

    # snacks toggles via :map, in Post so the Snacks global (set by snacks's own setup) already exists
    extraConfigLuaPost = ''
      Snacks.toggle.option("spell", { name = "Spelling" }):map("<leader>us")
      Snacks.toggle.option("wrap", { name = "Wrap" }):map("<leader>uw")
      Snacks.toggle.option("relativenumber", { name = "Relative Number" }):map("<leader>ur")
      Snacks.toggle.line_number():map("<leader>ul")
      Snacks.toggle
        .option("conceallevel", { off = 0, on = vim.o.conceallevel > 0 and vim.o.conceallevel or 2, name = "Conceal Level" })
        :map("<leader>uc")
      Snacks.toggle.diagnostics():map("<leader>ud")
      Snacks.toggle({
        name = "Diagnostic Virtual Lines",
        get = function() return vim.diagnostic.config().virtual_lines ~= false end,
        set = function(state) vim.diagnostic.config({ virtual_lines = state }) end,
      }):map("<leader>uv")
      Snacks.toggle.treesitter():map("<leader>uT")
      Snacks.toggle.inlay_hints():map("<leader>uh")
      Snacks.toggle.indent():map("<leader>ug")
      Snacks.toggle.zen():map("<leader>uz")
      -- Snacks.toggle.notifier.hide():map("<leader>un")
      Snacks.toggle({
        name = "Git Signs",
        get = function() return require("gitsigns.config").config.signcolumn end,
        set = function(state) require("gitsigns").toggle_signs(state) end,
      }):map("<leader>uG")
      Snacks.toggle({
        name = "Mini Pairs",
        get = function() return not vim.g.minipairs_disable end,
        set = function(state) vim.g.minipairs_disable = not state end,
      }):map("<leader>up")
      Snacks.toggle
        .option("showtabline", { off = 0, on = vim.o.showtabline > 0 and vim.o.showtabline or 2, name = "Tabline" })
        :map("<leader>uA")
      Snacks.toggle.zoom():map("<leader>wm"):map("<leader>uZ")
      -- Snacks.toggle({
      --   name = "Minuet autocomplete",
      --   get = function() return require("minuet.config").config.signcolumn end,
      --   set = function(state) require("gitsigns").toggle_signs(state) end,
      -- }):map("<leader>uM")
    '';
    # TODO: make Minuet toggle show up in Snacks toggles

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
        # TODO: add "x" mode to allow searching from selection?
        # snacks calls live-grep `grep`.
        n__pick = key: desc: src: {
          inherit key;
          mode = "n";
          action.__raw = ''function() require("snacks.picker").${src}() end'';
          options.desc = desc;
        };
        n_ipick = key: desc: src: {
          inherit key;
          mode = [
            "n"
            "i"
          ];
          action.__raw = ''function() require("snacks.picker").${src}() end'';
          options.desc = desc;
        };
        n__pickX = key: desc: src: {
          inherit key;
          mode = "n";
          action.__raw = ''function() require("snacks.picker").${src} end'';
          options.desc = desc;
        };
        _x_pick = key: desc: src: {
          inherit key;
          mode = "x";
          action.__raw = ''function() require("snacks.picker").${src}({layout={preset="select"}}) end'';
          options.desc = desc;
        };
        nx_pick = key: desc: src: {
          inherit key;
          mode = [
            "n"
            "x"
          ];
          action.__raw = ''function() require("snacks.picker").${src}({layout={preset="select"}}) end'';
          options.desc = desc;
        };
        n__pickall = key: desc: src: {
          inherit key;
          mode = "n";
          action.__raw = ''function() require("snacks.picker").${src}({hidden = true, ignored = true}) end'';
          options.desc = desc;
        };
        n__pickRoot = key: desc: src: {
          inherit key;
          mode = "n";
          action.__raw = ''function() require("snacks.picker").${src}({ cwd = Root() }) end'';
          options.desc = desc;
        };
        n__pickCwd = key: desc: src: {
          inherit key;
          mode = "n";
          action.__raw = ''function() require("snacks.picker").${src}({ cwd = vim.fn.getcwd() }) end'';
          options.desc = desc;
        };
      in
      [
        # scratch
        # (n_ipick "<c-x>" "scratch delete" "scratch_delete")
        # (n_ipick "<c-n>" "scratch new" "scratch_new")
        # Top pickers and explorer
        # (lua "<leader>e" "Explorer Snacks (root dir)" "Snacks.explorer({ cwd = Root() })")
        # (lua "<leader>E" "Explorer Snacks (cwd)" "Snacks.explorer({ cwd = vim.fn.getcwd() })")
        # (lua "<leader>fe" "Explorer Snacks (root dir)" "Snacks.explorer({ cwd = Root() })")
        # (lua "<leader>fE" "Explorer Snacks (cwd)" "Snacks.explorer({ cwd = vim.fn.getcwd() })")
        # (n__pick "<leader>e" "explorer" "explorer")
        (n__pick "<leader>f<space>" "Find smart" "smart")
        (n__pick "<leader>," "buffers" "buffers")
        (n__pick "<leader>." "toggle scratch buffer" "scratch")
        (n__pick "<leader>S" "scratch select" "scratch.select")
        (n__pick "<leader>n" "notifications" "notifications")
        (n__pick "<leader>:" "command history" "command_history")
        # find
        (n__pick "<leader>fb" "buffers" "buffers")
        (n__pickCwd "<leader>fc" "find files (cwd)" "files")
        (n__pick "<leader>ff" "find files" "files")
        (n__pickall "<leader>fF" "find all files (cwd)" "files")
        (n__pickCwd "<leader>fg" "git find files" "git_files")
        (n__pickX "<leader>ft" "find todo" ''todo_comments({ keywords = { "TODO", "FIXME" }})'')
        (_x_pick "<leader>fs" "find spelling suggestions" "spelling")
        (n__pickRoot "<leader>fF" "find files (Root Dir)" "files")
        (n__pick "<leader>fp" "projects" "projects")
        (n__pick "<leader>fr" "recent" "recent")
        # git
        (lua "<leader>GG" "Lazygit" "Snacks.lazygit()")
        (n__pickCwd "<leader>Gf" "Git find files" "git_files")
        (n__pickCwd "<leader>Gb" "Git branches" "git_branches")
        (n__pickCwd "<leader>Gc" "Git commits" "git_log")
        (n__pickCwd "<leader>Gs" "Git status" "git_status")
        (n__pickCwd "<leader>GS" "Git Stashes" "git_stash")
        (n__pickCwd "<leader>Gl" "Git log" "git_log")
        (n__pickCwd "<leader>Gll" "Git log line" "git_log_line")
        (n__pickCwd "<leader>Gd" "Git diff (hunks)" "git_diff")
        (n__pickCwd "<leader>Glf" "Git log file" "git_log_file")
        # grep
        # (nx_pick "<leader>fw" "grep word in current buffer" "grep_word")
        (n__pick "<leader>sb" "buffer lines" "lines")
        (n__pick "<leader>sB" "Grep Open Buffers" "grep_buffers")
        (n__pick "<leader>fw" "Find Live grep" "grep")
        (n__pickCwd "<leader>fw" "Live Grep (cwd)" "grep")
        (n__pickX "<leader>fW" "Find Live grep (All files)" "grep({hidden = true, ignored = true})")
        # search
        (n__pick "<leader>s/" "search history" "search_history")
        (n__pick "<leader>sa" "autocmds" "autocmds")
        (n__pick "<leader>sb" "fzf in current buffer" "lines")
        (n__pick "<leader>sc" "command history" "command_history")
        (n__pick "<leader>sC" "Commands" "commands")
        (n__pick "<leader>sd" "diagnostics" "diagnostics")
        (n__pick "<leader>sD" "Diagnostics buffer" "diagnostics_buffer")
        (n__pick "<leader>sh" "help pages" "help")
        (n__pick "<leader>sH" "Highlights" "highlights")
        (nx_pick "<leader>si" "icons" "icons")
        (n__pick "<leader>sj" "jumps" "jumps")
        (n__pick "<leader>sk" "keymaps" "keymaps")
        (n__pick "<leader>sl" "location list" "loclist")
        (n__pick "<leader>sm" "marks" "marks")
        (n__pick "<leader>sM" "Man Pages" "man")
        (n__pick "<leader>sr" "registers" "registers")
        (n__pick "<leader>sp" "plugin specs" "lazy")
        (n__pick "<leader>sq" "quickfix list" "qflist")
        (n__pick "<leader>sR" "Resume" "resume")
        (n__pick "<leader>su" "undo history" "undo")
        # lsp
        (n__pick "gd" "goto definition" "lsp_definitions")
        (n__pick "gD" "goto declaration" "lsp_declarations")
        (n__pick "gr" "references" "lsp_references")
        (n__pick "gI" "goto Implementation" "lsp_implementations")
        (n__pick "gy" "goto type definition" "lsp_type_definitions")
        (n__pick "<leader>ss" "LSP Symbols" "lsp_symbols")
        (n__pick "<leader>sS" "LSP Workspace Symbols" "lsp_workspace_symbols")
        (n__pick "gai" "goto c[a]lls [i]incoming" "lsp_incoming_calls")
        (n__pick "gao" "goto c[a]lls [o]outgoing" "lsp_outgoing_calls")
      ];
  };
}
