# Autocompletion: suggestions from language servers, file paths, snippets and words already in open files.
_: {
  flake.nixvimModules.neovim =
    { lib, ... }:
    let
      inherit (lib.nixvim) mkRaw;
    in
    {
      # blink.cmp: completion menu. Ctrl+n/Ctrl+p move, Ctrl+y accepts, Ctrl+e closes, Ctrl+Space opens it manually
      plugins.blink-cmp = {
        enable = true;
        setupLspCapabilities = true;
        # <https://nix-community.github.io/nixvim/plugins/blink-cmp/settings/index.html>
        settings = {
          keymap.preset = "default";
          completion.documentation.auto_show = true; # Show docs next to the highlighted item
          completion.trigger.prefetch_on_insert = false; # avoid unneeded comps
          signature.enabled = true; # Show the function signature while typing arguments
          sources.default = [
            "lsp"
            "path"
            "snippets"
            "buffer"
            # "minuet"
          ];
          # sources.providers.minuet = {
          #   name = "minuet";
          #   module = "minuet.blink";
          #   async = true;
          #   timeout_ms = 3000; # >= provider's timeout
          #   score_offset = 50;
          # };
          appearance = {
            nerd_font_variant = "normal";
            # use_nvim_cmp_as_default = true;
            kind_icons = {
              Class = "󰋀"; # "";
              Color = "󰏘";
              Constant = "󰏿";
              Constructor = "󰒓";
              Enum = "";
              EnumMember = "";
              Event = "";
              Field = ""; # "󰜢";
              File = ""; # "󰈔";
              Folder = "󰝰";
              Function = "󰊕";
              Interface = ""; # "";
              Keyword = "";
              Method = "";
              Module = "󰅩";
              Operator = "";
              Property = "󰖷";
              Reference = ""; # "󰬲";
              Snippet = "󱄽"; # "";
              Struct = "󱡠";
              Text = "󰉿";
              TypeParameter = "";
              Unit = "󰪚";
              Value = "󰦨";
              Variable = "󰫧"; # "󰆦";
            };
          };
        };
      };
      plugins.blink-indent = {
        enable = true;
        # See: <https://github.com/Saghen/blink.indent/#options>
        settings = {
          # mappings = {};
          static = {
            enabled = false;
          };
          scope = {
            char = "¦";
            highlights = mkRaw ''{ "BlinkIndentOrange" }''; # "BlinkIndentScope"
          };
          underline = {
            enabled = true;
            hightlights = mkRaw ''{ "BlinkIndentOrange" }'';
          };
        };
        luaConfig.post = /* lua */ ''
          local indent = require('blink.indent')
          vim.keymap.set('n', '<leader>ui', function()
            indent.enable(not indent.is_enabled())
          end, { desc = 'Toggle indent guides' })
        '';
      };
      plugins.blink-ripgrep = {
        enable = true;
        # configure trough `plugins.blink-cmp.settings.sources.providers = {};`
      };

      # friendly-snippets: ready-made snippets for most languages, offered by blink.cmp
      plugins.friendly-snippets.enable = true;
    };
}
