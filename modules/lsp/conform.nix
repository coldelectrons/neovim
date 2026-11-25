_: {
  flake.nixvimModules.neovim = { pkgs, lib, ... }: {
    plugins = {
      conform-nvim = {
        enable = true;

        autoInstall = {
          enable = false; # XXX caused stupid errors (tried to install "prefer" in lsp_format = "prefer")
        };

        settings = {
          log_level = "warn";
          notify_on_error = false;
          notify_no_formatters = false;

          default_format_opts = {
            timeout_ms = 500;
            lsp_format = "fallback";
            stop_after_first = true;
          };
          # Some where very big.
          formatters_by_ft = {
            nix = {
              __unkeyed-1 = "nixfmt"; # "alejandra" "nixfmt"
              lsp_format = "prefer";
            };

            lua = [ "stylua" ];

            fish = [ "fish_indent" ];
            python = [ "ruff_format" ];
            rust = [ "rustfmt" ];

            css = [ "prettierd" ];
            markdown = [ "prettierd" ];
            yaml = [ "prettierd" ];
            json = [ "prettierd" ];
            jsonc = [ "prettierd" ];

            xml = [ "xmlformatter" ];

            #NOTE: Enable more per project with devenv->treefmt
          };

          formatters = {
            prettierd = {
              command = lib.getExe pkgs.prettierd;
              "inherit" = true;
              prepend_args.__raw = ''{ "--trailing-comma=es5", "--no-semi", "--single-quote" }'';
            };
            nixfmt.command = lib.getExe' pkgs.nixfmt-rs "nixfmt";
            stylua.command = lib.getExe pkgs.stylua;
            fish_indent.command = lib.getExe' pkgs.fishMinimal "fish_indent";
            ruff_format = {
              command = lib.getExe pkgs.ruff;
              prepend_args = [ "format" ];
            };
            rustfmt.command = lib.getExe pkgs.rustfmt;
            xmlformatter.command = lib.getExe pkgs.xmlformat;
          };
        };
      };
    };
    keymaps = [
      {
        mode = [ "n" "v" ];
        key = "<C-f>";
        options.desc = "conform format";
        action = "<cmd>lua require('conform').format({async=true})";
      }
    ];
  };
}
