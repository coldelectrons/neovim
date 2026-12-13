_: {
  flake.nixvimModules.neovim = _: {

    dependencies = {
      ripgrep.enable = true;
      fd.enable = true;
      curl.enable = true;
    };
    plugins.codecompanion = {
      enable = true;

      settings = {
        adapters = {
          http = {
            ollama = {
              __raw = ''
                function()
                  return require('codecompanion.adapters').extend('ollama', {
                      env = {
                          url = "http://steamdeck:11434",
                          -- url = "http://hades:11434",
                          -- url = "http://127.0.0.1:11434",
                      },
                      schema = {
                          model = {
                              -- default = 'qwen3.5-coder:latest',
                              -- default = 'sorc/qwen3.5-claude-4.6-opus:4b',
                              -- default = "llama3.1:8b-instruct-q8_0",
                              default = "flint-1.1:latest",
                          },
                          num_ctx = {
                              default = 131072,
                          },
                      },
                  })
                end
              '';
            };
            opts = {
              log_level = "TRACE";
              send_code = true;
              use_default_actions = true;
              use_default_prompts = true;
            };
          };
        };

        prompt_library = {
        };

        strategies = {
          agent = {
            adapter = "ollama";
          };
          chat = {
            adapter = "ollama";
          };
          inline = {
            adapter = "ollama";
          };
        };
      };

      lazyLoad = {
        settings = {
          cmd = [
            "CodeCompanion"
            "CodeCompanionActions"
            "CodeCompanionChat"
            "CodeCompanionCmd"
          ];
        };
      };
    };
  };
}
