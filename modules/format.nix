# Formatting: every file is formatted on save by the formatter listed for its language.
_: {
  flake.nixvimModules.neovim = { lib, pkgs, ... }: {
    # conform: runs the listed formatter on save; languages without one fall back to their language server
    plugins.conform-nvim = {
      enable = true;
      # Install each listed formatter from nixpkgs
      autoInstall = {
        enable = true;
        overrides.terragrunt_hcl_format = null; # Custom formatter below, which already points at its binary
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
        format_on_save = {
          timeout_ms = 1000;
          lsp_format = "fallback";
        };
        formatters_by_ft = {
          python = [
            "ruff_organize_imports"
            "ruff_format"
          ];
          nix = [ "nixfmt" ];
          sh = [ "shfmt" ];
          bash = [ "shfmt" ];
          toml = [ "taplo" ];
          c = [ "clang_format" ];
          json = [ "prettierd" ];
          jsonc = [ "prettierd" ];
          yaml = [ "prettierd" ];
          markdown = [ "prettierd" ];
          html = [ "prettierd" ];
          css = [ "prettierd" ];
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

    keymaps = [
      # Lua one-liner: conform has no Ex command for formatting
      {
        mode = [ "n" "v" ];
        key = "<leader>cf";
        action.__raw = "function() require('conform').format({ lsp_format = 'fallback' }) end";
        options.desc = "Format";
      }
    ];
  };
}
