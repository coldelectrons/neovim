_: {
  flake.nixvimModules.neovim = { config, lib, ... }: {
    plugins = {
      snacks = {
        enable = true;

        settings = {
          picker = {
            actions = {
              calculate_file_truncate_width.__raw = ''
                function(self)
                    local width = self.list.win:size().width
                    self.opts.formatters.file.truncate = width - 6
                end
              '';
            };
            win = {
              list = {
                on_buf.__raw = ''
                  function(self)
                      self:execute 'calculate_file_truncate_width'
                  end
                '';
              };
              preview = {
                on_buf.__raw = ''
                  function(self)
                      self:execute 'calculate_file_truncate_width'
                  end
                '';
                on_close.__raw = ''
                  function(self)
                      self:execute 'calculate_file_truncate_width'
                  end
                '';
              };
            };
            layouts = {
              select = {
                layout = {
                  relative = "cursor";
                  width = 70;
                  min_width = 0;
                  row = 1;
                };
              };
            };
          };
        };
      };
    };

    keymaps = [
      {
        mode = "n";
        key = "<leader>f<space>";
        action = ''<cmd>lua require("Snacks.picker").smart()<cr>'';
        options = {
          desc = "Find Smart (picker)";
        };
      }
      {
        mode = "n";
        key = "<leader>:";
        action = ''<cmd>lua require("Snacks.picker").command_history()<cr>'';
        options = {
          desc = "Command History";
        };
      }
      {
        mode = "n";
        key = "<leader>fa";
        action = ''<cmd>lua require("Snacks.picker").autocmds()<cr>'';
        options = {
          desc = "Find autocmds";
        };
      }
      {
        mode = "n";
        key = "<leader>fb";
        action = ''<cmd>lua require("Snacks.picker").buffers()<cr>'';
        options = {
          desc = "Find buffers";
        };
      }
      {
        mode = "n";
        key = "<leader>fc";
        action = ''<cmd>lua require("Snacks.picker").commands()<cr>'';
        options = {
          desc = "Find commands";
        };
      }
      # {
      #   mode = "n";
      #   key = "<leader>fC";
      #   action.__raw = ''
      #     function()
      #       require("snacks.picker").files {
      #         prompt_title = "Config Files",
      #         cwd = vim.fn.stdpath("config"),
      #       }
      #     end
      #   '';
      #   options = {
      #     desc = "Find config files";
      #     silent = true;
      #   };
      # }
      # {
      #   mode = "n";
      #   key = "<leader>e";
      #   action = ''<cmd>lua Snacks.explorer()<cr>'';
      #   options = {
      #     desc = "File Explorer";
      #   };
      # }
      {
        mode = "n";
        key = "<leader>ff";
        action = ''<cmd>lua require("Snacks.picker").files()<cr>'';
        options = {
          desc = "Find files";
        };
      }
      {
        mode = "n";
        key = "<leader>fF";
        action = ''<cmd>lua require("Snacks.picker").files({hidden = true, ignored = true})<cr>'';
        options = {
          desc = "Find files (All files)";
        };
      }
      {
        mode = "n";
        key = "<leader>fh";
        action = ''<cmd>lua require("Snacks.picker").help()<cr>'';
        options = {
          desc = "Find help tags";
        };
      }
      {
        mode = "n";
        key = "<leader>fk";
        action = ''<cmd>lua require("Snacks.picker").keymaps()<cr>'';
        options = {
          desc = "Find keymaps";
        };
      }
      {
        mode = "n";
        key = "<leader>fm";
        action = ''<cmd>lua require("Snacks.picker").man()<cr>'';
        options = {
          desc = "Find man pages";
        };
      }
      {
        mode = "n";
        key = "<leader>fr";
        action = ''<cmd>lua require("Snacks.picker").recent()<cr>'';
        options = {
          desc = "Find [r]ecent files";
        };
      }
      {
        mode = "n";
        key = "<leader>fS";
        action = ''<cmd>lua require("Snacks.picker").smart()<cr>'';
        options = {
          desc = "Find Files Smart (Frecency)";
        };
      }
      {
        mode = "n";
        key = "<leader>fp";
        action = ''<cmd>lua require("Snacks.picker").projects()<cr>'';
        options = {
          desc = "Find projects";
        };
      }
      {
        mode = "n";
        key = "<leader>fq";
        action = ''<cmd>lua require("Snacks.picker").qflist()<cr>'';
        options = {
          desc = "Find quickfix";
        };
      }
      {
        mode = "n";
        key = "<leader>fR";
        action = ''<cmd>lua require("Snacks.picker").registers()<cr>'';
        options = {
          desc = "Find [R]egisters";
        };
      }
      {
        mode = "n";
        key = "<leader>fs";
        action = ''<CMD>lua require("Snacks.picker").spelling({layout = { preset = "select" }})<CR>'';
        options = {
          desc = "Find spelling suggestions";
        };
      }
      # Moved to todo-comments module since lazy loading wasn't working
      # (lib.mkIf (!config.plugins.todo-comments.lazyLoad.enable) {
      #   mode = "n";
      #   key = "<leader>ft";
      #   action = ''<cmd>lua require("Snacks.picker").todo_comments({ keywords = { "TODO", "FIX", "FIXME" }})<cr>'';
      #   options = {
      #     desc = "Find TODOs";
      #   };
      # })
      {
        mode = "n";
        key = "<leader>fu";
        action = ''<cmd>lua require("Snacks.picker").undo()<cr>'';
        options = {
          desc = "Find Undo History";
        };
      }
      {
        mode = "n";
        key = "<leader>fw";
        action = ''<cmd>lua require("Snacks.picker").grep()<cr>'';
        options = {
          desc = "Find Live grep";
        };
      }
      {
        mode = "n";
        key = "<leader>fW";
        action = ''<cmd>lua require("Snacks.picker").grep({hidden = true, ignored = true})<cr>'';
        options = {
          desc = "Find Live grep (All files)";
        };
      }
      {
        mode = "n";
        key = "<leader>f,";
        action = ''<cmd>lua require("Snacks.picker").icons({layout = { preset = "select" }})<cr>'';
        options = {
          desc = "Find icons";
        };
      }
      {
        mode = "n";
        key = "<leader>f'";
        action = ''<cmd>lua require("Snacks.picker").marks()<cr>'';
        options = {
          desc = "Find marks";
        };
      }
      {
        mode = "n";
        key = "<leader>f/";
        action = ''<cmd>lua require("Snacks.picker").lines()<cr>'';
        options = {
          desc = "Fuzzy find in current buffer";
        };
      }
      {
        mode = "n";
        key = "<leader>f?";
        action = ''<cmd>lua require("Snacks.picker").grep_buffers()<cr>'';
        options = {
          desc = "Fuzzy find in open buffers";
        };
      }
      {
        mode = "n";
        key = "<leader>f<CR>";
        action = ''<cmd>lua require("Snacks.picker").resume()<cr>'';
        options = {
          desc = "Resume find";
        };
      }
      # {
      #   mode = "n";
      #   key = "<leader>uC";
      #   action = ''<cmd>lua require("Snacks.picker").colorschemes()<cr>'';
      #   options = {
      #     desc = "Colorschemes";
      #   };
      # }
      # {
      #   mode = "n";
      #   key = "<leader>TX";
      #   action = ''<cmd>lua require("Snacks.profiler").toggle()<cr>'';
      #   options = {
      #     desc = "Toggle Snacks Neovim profiler";
      #   };
      # }
    ];
  };
}
