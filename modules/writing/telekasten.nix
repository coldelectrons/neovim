_: {
  flake.nixvimModules.neovim = _: {
    plugins.telekasten = {
      enable = true;
      settings = {
        home = {
          __raw = "vim.fn.expand(\"~/Sync/zk/\")";
        };
      };
    };
    # which-key groups
    extraConfigLua = ''
      require("which-key").add({
        { "<leader>z", group = "telekasten" },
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
        (cmd "<leader>zf" "find notes" "<cmd>Telekasten find_notes<CR>")
        (cmd "<leader>zt" "find tags" "<cmd>ZkTags { excludeHrefs = { 'node_modules' } }<cr>")
        (cmd "<leader>zd" "find daily notes" "<cmd>Telekasten find_daily_notes<cr>")
        (cmd "<leader>zg" "search notes" "<cmd>Telekasten search_notes<cr>")
        (cmd "<leader>zz" "follow link" "<cmd>Telekasten follow_link<cr>")
        (cmd "<leader>zT" "go to note for today" "<cmd>Telekasten goto_today<cr>")
        (cmd "<leader>zW" "go to note for this week" "<cmd>Telekasten goto_thisweek<cr>")
        (cmd "<leader>zw" "find weekly notes" "<cmd>Telekasten find_weekly_notes<cr>")
        (cmd "<leader>zn" "new note" "<cmd>Telekasten new_note<cr>")
        (cmd "<leader>zN" "new templated note" "<cmd>Telekasten new_templated_note<cr>")
        (cmd "<leader>zy" "yank notelink" "<cmd>Telekasten yank_notelink<cr>")
        (cmd "<leader>zc" "show calendar" "<cmd>Telekasten show_calendar<cr>")
        (cmd "<leader>zC" "SHOW CALENDAR" "<cmd>CalendarT<cr>")
        (cmd "<leader>zi" "paste image and link from clipboard" "<cmd>Telekasten paste_img_and_link<cr>")
        (cmd "<leader>zt" "toggle todo" "<cmd>Telekasten toggle_todo<cr>")
        (cmd "<leader>zb" "show backlinks" "<cmd>Telekasten show_backlinks<cr>")
        (cmd "<leader>zF" "find friends" "<cmd>Telekasten find_friends<cr>")
        (cmd "<leader>zI" "insert image link" "<cmd>Telekasten insert_img_link<cr>")
        (cmd "<leader>zp" "preview image" "<cmd>Telekasten preview_img<cr>")
        (cmd "<leader>zm" "browse media" "<cmd>Telekasten browse_media<cr>")
        (cmd "<leader>zs" "show tags" "<cmd>Telekasten show_tags<cr>")
        (cmd "<leader>zv" "switch vault" "<cmd>Telekasten switch_vault<cr>")
        (cmd "<leader>zZ" "command palette panel" "<cmd>Telekasten panel<cr>")
      ];
  };
}
