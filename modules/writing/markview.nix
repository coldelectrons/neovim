_: {
  flake.nixvimModules.neovim =
    { config, lib, ... }:
    let
      # #: [Presets](https://github.com/OXY2DEV/markview.nvim/wiki/Presets)
      # presets = module: { __raw = ''require("markview.presets").${module}''; };
      # cfg = config.plugins.markview;
    in
    {
      # plugins.markview =
      # #: [See `markview` docs](https://github.com/OXY2DEV/markview.nvim#-table-of-contents)
      # let
      #   filetypes = [
      #     "Avante"
      #     "codecompanion"
      #     "latex"
      #     "markdown"
      #     "md"
      #     "norg"
      #     "org"
      #     "quarto"
      #     "rmd"
      #     "typst"
      #     "vimwiki"
      #   ];
      # in
      # {
      #   #: WARN No color for headings D:
      #   enable = false;
      #   lazyLoad.settings.ft = filetypes;
      #   settings = {
      #     preview = {
      #       inherit filetypes;
      #       enable = true;
      #       enable_hybrid_mode = true;
      #       icon_provider = "devicons"; # "mini";
      #       # modes = ["n" "no" "c"];
      #       hybrid_modes = [
      #         "n"
      #         "no"
      #       ];
      #       # linewise_hybrid_mode = true; # default (false) is scope-based instead (better).
      #       condition.__raw = ''
      #         function (buffer)
      #            local ft, bt = vim.bo[buffer].ft, vim.bo[buffer].bt;
      #
      #            if bt == "nofile" and (ft == "Avante" or ft == "codecompanion") then
      #                 return true;
      #            elseif bt == "nofile" then
      #                 return false;
      #            else
      #                 return true;
      #            end
      #         end
      #       '';
      #     };
      #
      #     #: [Markdown](https://github.com/OXY2DEV/markview.nvim/wiki/Markdown)
      #     #: See also `presets`
      #     markdown = {
      #       headings = presets "headings.glow";
      #       # horizontal_rules = presets "horizontal_rules.dashed";
      #       tables = presets "tables.none"; # TEST
      #       # block_quotes = presets "obsidian";
      #     };
      #
      #     #: [Markdown Inline](https://github.com/OXY2DEV/markview.nvim/wiki/Markdown-inline#checkboxes)
      #     markdown_inline = {
      #       checkboxes = {
      #         "+" = {
      #           text = "";
      #           hl = "MarkviewCheckboxPending";
      #         };
      #         "-" = {
      #           text = "󰥔";
      #           hl = "MarkviewCheckboxProgress";
      #           scope_hl = "";
      #         };
      #         "_" = {
      #           text = ""; # "󰍶";
      #           hl = "@comment";
      #           scope_hl = "MarkviewCheckboxStriked";
      #         };
      #         "!" = {
      #           text = "󰀦";
      #           hl = "ErrorMsg";
      #         };
      #         "=" = {
      #           text = "󰏤";
      #           hl = "WarningMsg";
      #         };
      #       };
      #     };
      #
      #   };
      # };
      # keymaps = [
      #   {
      #     mode = "n";
      #     key = "<leader>Tm";
      #     action = "<cmd>Markview toggle<CR>";
      #     options = {
      #       desc = "Toggle Markdown Preview";
      #     };
      #   }
      # ];
    };
}
