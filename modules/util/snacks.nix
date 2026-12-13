_: {
  flake.nixvimModules.neovim = { pkgs, ... }: {
    extraPackages = with pkgs; [
      # PDF rendering
      ghostscript
      tectonic
    ];

    plugins.snacks = {
      enable = true;
      settings = {
        dashboard = {
          enabled = true;
          # snacks' default "startup" section calls require("lazy.stats"); no lazy.nvim here, so drop it
          sections = [
            { section = "header"; }
            {
              section = "keys";
              gap = 1;
              padding = 1;
            }
          ];
        };
        # explorer.enabled = true;
        picker = {
          enable = true;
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
        bigfile.enabled = true; # disable expensive features on very large files
        quickfile.enabled = true; # render the file before plugins finish loading
        lazygit.enabled = true;
        image.enabled = true;
        indent.enabled = true;
        scope.enabled = true;
        # scratch.enabled = true;
        words.enabled = true;
        notifier.enabled = true;
        input.enabled = true;
        scroll.enabled = true;
        statuscolumn = {
          enabled = true;
          folds = {
            open = true;
            git_hl = true;
          };
        };
        zen.enabled = true;
        toggle.enabled = true;
        # zoxide.enabled = true;
      };
    };
    # snacks bundles neither; grep needs ripgrep, files prefers fd.
    dependencies = {
      ripgrep.enable = true;
      fd.enable = true;
    };

  };
}
