_: {
  flake.nixvimModules.neovim = _: {
    plugins.whitespace = {
      enable = true;
      settings = {
        highlight = "DiffDelete";
        ignored_filetypes = [
          "Avante"
          "AvanteInput"
          "TelescopePrompt"
          "Trouble"
          "blink-cmp-documentation"
          "blink-cmp-menu"
          "blink-cmp-signature"
          "checkhealth"
          "copilot-chat"
          "dashboard"
          "fzf"
          "help"
          "ministarter"
          "snacks_dashboard"
        ];
        ignore_terminal = true;
        return_cursor = true;
      };
    };

    keymaps =
      let
        lua = key: desc: body: {
          inherit key;
          mode = "n";
          action.__raw = "function() ${body} end";
          options.desc = desc;
        };
      in
      [
        (lua "<leader>lw" "Whitespace trim" "require('whitespace-nvim').trim()")
      ];
  };
}
