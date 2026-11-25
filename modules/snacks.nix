_: {
  flake.nixvimModules.neovim = { pkgs, ... }: {
    extraPackages = with pkgs; [
      # PDF rendering
      ghostscript
      tectonic
    ];

    plugins = {
      snacks = {
        enable = true;

        settings = {
          image.enabled = true;
          indent.enabled = true;
          scroll.enabled = true;
          statuscolumn = {
            enabled = true;

            folds = {
              open = true;
              git_hl = true;
            };
          };
        };
      };
    };
  };
}
