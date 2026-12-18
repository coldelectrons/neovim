_: {
  flake.nixvimModules.neovim = _: {
    plugins.minuet = {
      enable = true;
      settings = {
        provider = "openai_fim_compatible";
        n_completions = 1;
        context_window = 1024;
        throttle = 1000;
        debounce = 400;

        provider_options = {
          openai_fim_compatible = {
            api_key = "TERM";
            end_point = "https://localhost:11434/v1/completions";
            model = "qwen2.5-coder:7b";
            name = "Ollama";
            optional = {
              max_tokens = 256;
              top_p = 0.9;
            };
            stream = true;
          };
        };
        blink.enable_auto_complete = false; # keep it manual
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
        (lua "<leader>ay" "Manual Minuet" "require('minuet').make_blink_map()")
        (cmd "<leader>uM" "Toggle Minuet Auto" "<cmd>Minuet blink toggle<cr>")
      ];
    # plugins.blink-cmp = {
    #   enable = true;
    #   settings = {
    #     keymap = {
    #       # manual trigger for minuet completion
    #       "<A-y>".__raw = "require('minuet').make_blink_map()";
    #     };
    #   };
    #   sources = {
    #     default = [
    #       "lsp"
    #       "path"
    #       "buffer"
    #       "minuet"
    #     ];
    #     providers.minuet = {
    #       name = "minuet";
    #       module = "minuet.blink";
    #       async = true;
    #       timeout_ms = 3000; # >= provider's timeout
    #       score_offset = 50;
    #     };
    #   };
    # };
    # let's avoid unnecessary requests
    # completion.trigger.prefetch_on_insert = false;
  };
}
