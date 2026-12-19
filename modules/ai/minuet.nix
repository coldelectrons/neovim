_: {
  flake.nixvimModules.neovim = _: {
    plugins.minuet = {
      enable = true;
      settings = {
        provider = "openai_fim_compatible";
        provider_options.openai_fim_compatible = {
          api_key = "TERM";
          end_point = "http://localhost:11434/v1/completions";
          model = "qwen2.5-coder:7b";
          name = "Ollama";
          stream = true;
          optional = {
            max_tokens = 256;
            top_p = 0.9;
          };
        };
        virtualtext = {
          # filetypes where suggestions appear automatically as you type
          auto_trigger_ft = [
            "lua"
            "python"
            "nix"
            "cpp"
            "rust"
          ];
          keymap = {
            accept = "<A-A>"; # accept the whole suggestion
            accept_line = "<A-a>"; # accept one line
            next = "<A-]>"; # cycle to next suggestion
            prev = "<A-[>"; # cycle to previous suggestion
            dismiss = "<A-e>"; # dismiss the suggestion
          };
        };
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
        cmd = key: desc: command: {
          inherit key;
          mode = "n";
          action = command;
          options = {
            silent = true;
            inherit desc;
          };
        };
      in
      [
        (lua "<leader>ay" "Minuet manual activation" "require('minuet').make_blink_map()")
        (cmd "<leader>uM" "Minuet auto toggle" "<cmd>Minuet blink toggle<cr>")
      ];
  };
}
