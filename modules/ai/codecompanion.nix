_: {
  flake.nixvimModules.neovim =
    _:
    let
      # Contents of section 1, saved as a plain text file.
      tdmSystemPrompt = builtins.readFile ./tdm-vr-system-prompt.md;
    in
    {

      dependencies = {
        ripgrep.enable = true;
        fd.enable = true;
        curl.enable = true;
      };
      plugins.codecompanion = {
        enable = true;

        settings = {
          adapters.http.ollama.__raw = ''
            function()
              return require("codecompanion.adapters").extend("ollama", {
                env = {
                  url = "http://steamdeck:11434",
                  -- url = "http://127.0.0.1:11434",
                },
                schema = {
                  model = { default = "flint-1.1" },
                  num_ctx = { default = 131072 },
                  temperature = { default = 0.2 },
                },
              })
            end
          '';

          strategies = {
            chat.adapter = "ollama";
            inline.adapter = "ollama";
            # agent.adapter = "ollama";
          };

          opts.system_prompt.__raw = ''
            function(_)
              return [==[${tdmSystemPrompt}]==]
            end
          '';
          # opts = {
          #   log_level = "TRACE";
          #   send_code = true;
          #   use_default_actions = true;
          #   use_default_prompts = true;
          # };

          prompt_library."TDM VR Engineer" = {
            strategy = "chat";
            description = "Chat with TDM/OpenXR context";
            opts = {
              short_name = "tdmvr";
              is_slash_cmd = true;
            };
            prompts = [
              {
                role = "system";
                content = tdmSystemPrompt;
              }
              {
                role = "user";
                content = "Task: ";
              }
            ];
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
      keymaps = [
        {
          mode = [
            "n"
            "v"
          ];
          key = "<leader>acc";
          action = "<cmd>CodeCompanionChat Toggle<cr>";
          options.desc = "CodeCompanion chat";
        }
        {
          mode = [
            "n"
            "v"
          ];
          key = "<leader>aca";
          action = "<cmd>CodeCompanionActions<cr>";
          options.desc = "CodeCompanion actions";
        }
      ];
    };
}
