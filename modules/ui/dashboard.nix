_: {
  flake.nixvimModules.neovim = _: {
    plugins.dashboard = {
      enable = true;

        settings = {
          change_to_vcs_root = true;
          shortcut_type = "letter";

          hide = {
            statusline = true;
            tabline = true;
          };

          config = {
            disable_move = true;

            header = [
              ""
              ""
              "┏━┓╻  ╻ ╻┏━┓╻ ╻╻  ╺┳╸┏━┓┏━┓"
              "┣━┛┃  ┃ ┃┗━┓┃ ┃┃   ┃ ┣┳┛┣━┫"
              "╹  ┗━╸┗━┛┗━┛┗━┛┗━╸ ╹ ╹┗╸╹ ╹"
              ""
            ];

            footer = [ "" ];

            mru = {
              cwd_only = true;
              icon = " ";
              label = "Recent Files";
              limit = 10;
            };

            packages.enable = false;

            project = {
              enable = true;

              action = "e ";
              icon = "󰉋 ";
              label = "Projects";
              limit = 8;
            };

            shortcut = [
              {
                icon = " ";
                desc = "File ";
                key = "f";
                action = "Snacks.picker.files()";
              }
              {
                icon = " ";
                desc = "Recent ";
                key = "r";
                action = "Snacks.picker.recent()";
              }
            ];
          };
        };
      };
  };
}
