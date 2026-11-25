_: {
  flake.nixvimModules.neovim = { config, lib, ... }:
  let
    cfg = config.plugins;
  in
  {
    plugins = {
      comment = {
        enable = true;
        # settings = { }; # TODO:
      };

      todo-comments = {
        enable = true;
        settings = {
          signs = true;
        highlight = {
          multiline = true;
          pattern = ''.*<(KEYWORDS)\s*:'';
          before = "fg";
        };
        search = {
          pattern = ''\b(KEYWORDS):'';
        };
        mergeKeywords = true;
        keywords = {
          FIX = {
            icon = " ";
            color = "error";
            alt = [
              "FIXME"
              "BUG"
              "FIXIT"
              "ISSUE"
              "WTF"
              "WTAF"
              "WTH"
            ];
          };
          TODO = {
            icon = " ";
            color = "todo";
          };
          HACK = {
            icon = " ";
            color = "error";
            alt = [
              "DRAGONS"
              "HAX"
            ];
          };
          WARN = {
            icon = " ";
            color = "warning";
            alt = [
              "WARNING"
            ];
          };
          PERF = {
            icon = " ";
            color = "info";
            alt = [
              "OPTIM"
              "PERFORMANCE"
              "OPTIMIZE"
            ];
          };
          NOTE = {
            icon = " ";
            color = "hint";
            alt = [
              "INFO"
            ];
          };
        };
        };
      };
    };
    keymaps = [
      # lib.mkIf cfg.trouble.enable {
      #   mode = [ "n" ];
      #   key = "<leader>TT";
      #   options.desc = "Toggle: [T]rouble todo";
      #   action = "<cmd>Trouble todo toggle<cr>";
      # }
      # lib.mkIf cfg.telescope.enable {
      #   mode = [ "n" ];
      #   key = "<leader>tT";
      #   options.desc = "[t]odo-comments";
      #   action = "<cmd>Telescope todo-comments<cr>";
      # }
      lib.mkIf cfg.snacks.picker.enable {
        mode = [ "n" ];
        key = "<leader>ft";
        options.desc = "Find [t]odo-comments";
        action = ''<cmd>lua require("Snacks.picker").todo-comments({keywords={"TODO","FIX","FIXME","WTF"}})<cr>'';
      }
    ];
  };
}
