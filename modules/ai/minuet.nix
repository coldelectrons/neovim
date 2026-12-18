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
            api_key = "none";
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

      };
    };

    plugins.blink-cmp = {
      enable = true;
      settings = {
        keymap = {
          # manual trigger for minuet completion
          "<A-y>".__raw = "require('minuet').make_blink_map()";
        };
      };
      sources = {
        default = [
          "lsp"
          "path"
          "buffer"
          "minuet"
        ];
        providers.minuet = {
          name = "minuet";
          module = "minuet.blink";
          async = true;
          timeout_ms = 3000; # >= provider's timeout
          score_offset = 50;
        };
      };
      # let's avoid unnecessary requests
      completion.trigger.prefetch_on_insert = false;
    };
  };
}
