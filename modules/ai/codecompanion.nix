_: {
  flake.nixvimModules.neovim = _: {

    dependencies = {
      ripgrep.enable = true;
      fd.enable = true;
      curl.enable = true;
    };
    extraConfigLuaPre = ''
      local M = {}

      -- Nearest .codecompanion/ directory, searching upward from the cwd.
      function M.dir()
        return vim.fs.find(".codecompanion", {
          upward = true,
          type = "directory",
          path = vim.fn.getcwd(),
        })[1]
      end

      local function slurp(path)
        local f = io.open(path, "r")
        if not f then return nil end
        local s = f:read("*a")
        f:close()
        return s
      end

      function M.read(name)
        local d = M.dir()
        return d and slurp(d .. "/" .. name) or nil
      end

      function M.config()
        local raw = M.read("config.json")
        if not raw then return {} end
        local ok, cfg = pcall(vim.json.decode, raw)
        if not ok then
          vim.notify("CodeCompanion project: invalid config.json: " .. tostring(cfg), vim.log.levels.ERROR)
          return {}
        end
        return cfg
      end

      -- Adapter resolved lazily when a chat starts, so edits apply immediately.
      function M.adapter()
        local cfg = M.config()
        local provider = cfg.provider or "ollama"
        local p = cfg[provider] or {}
        local adapters = require("codecompanion.adapters")

        if provider == "llamacpp" then
          return adapters.extend("openai_compatible", {
            name = "llamacpp",
            formatted_name = "llama.cpp",
            env = {
              url = p.url or "http://127.0.0.1:8080",
              api_key = p.api_key or "none",
              chat_url = "/v1/chat/completions",
            },
            schema = {
              model = { default = p.model or "default" },
              temperature = { default = p.temperature or 0.2 },
            },
          })
        end

        return adapters.extend("ollama", {
          env = { url = p.url or "http://127.0.0.1:11434" },
          schema = {
            model = { default = p.model or "qwen3-coder:30b" },
            num_ctx = { default = p.num_ctx or 32768 },
            temperature = { default = p.temperature or 0.2 },
          },
        })
      end

      -- Project system prompt + notes.md; falls back to the plugin default.
      function M.system_prompt(ctx)
        local base = M.read("system_prompt.md")
        if not base then
          return (ctx and ctx.default_system_prompt) or "You are a helpful programming assistant."
        end
        local notes = M.read("notes.md")
        if notes and notes ~= "" then
          base = base .. "\n\n## Project notes (persistent)\n" .. notes
        end
        return base
      end

      -- :CCProjectInit scaffolds .codecompanion/ in the current directory.
      function M.init()
        local dir = vim.fn.getcwd() .. "/.codecompanion"
        vim.fn.mkdir(dir, "p")
        local function seed(name, content)
          local path = dir .. "/" .. name
          if vim.uv.fs_stat(path) then return end
          local f = assert(io.open(path, "w"))
          f:write(content)
          f:close()
        end
        seed("config.json", [[
      {
        "provider": "ollama",
        "ollama": { "url": "http://127.0.0.1:11434", "model": "qwen3-coder:30b", "num_ctx": 32768, "temperature": 0.2 },
        "llamacpp": { "url": "http://127.0.0.1:8080", "model": "default", "api_key": "none", "temperature": 0.2 }
      }
      ]])
        seed("system_prompt.md", "You are a senior engineer working on this project.\n")
        seed("kickoff.md", "Task: \n\nCurrent state: \n\nContext: #{buffer}\n")
        seed("notes.md", "# Project notes\n")
        vim.notify("Created " .. dir)
      end

      vim.api.nvim_create_user_command("CCProjectInit", M.init, {})
      vim.api.nvim_create_user_command("CCProjectInfo", function()
        local d = M.dir()
        if not d then
          vim.notify("No .codecompanion/ found above " .. vim.fn.getcwd(), vim.log.levels.WARN)
          return
        end
        local cfg = M.config()
        vim.notify(d .. "\nprovider: " .. (cfg.provider or "ollama (default)"))
      end, {})

      _G.CCProject = M
    '';

    plugins.codecompanion = {
      enable = true;

      settings = {
        # One adapter; the project's config.json decides what it really is.
        adapters.http.project.__raw = ''
          function() return _G.CCProject.adapter() end
        '';

        # Newer CodeCompanion versions rename `strategies` to `interactions`.
        strategies = {
          chat.adapter = "project";
          inline.adapter = "project";
        };

        opts.system_prompt.__raw = ''
          function(ctx) return _G.CCProject.system_prompt(ctx) end
        '';

        prompt_library."Project Kickoff" = {
          strategy = "chat";
          description = "Kickoff prompt from .codecompanion/kickoff.md";
          opts = {
            short_name = "kickoff";
            is_slash_cmd = true;
          };
          prompts = [
            {
              role = "user";
              content.__raw = ''
                function() return _G.CCProject.read("kickoff.md") or "Task: " end
              '';
            }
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
        key = "<leader>cc";
        action = "<cmd>CodeCompanionChat Toggle<cr>";
        options.desc = "CodeCompanion: toggle chat";
      }
      {
        mode = "n";
        key = "<leader>cn";
        action = "<cmd>CodeCompanionChat<cr>";
        options.desc = "CodeCompanion: new chat";
      }
      {
        mode = [
          "n"
          "v"
        ];
        key = "<leader>ca";
        action = "<cmd>CodeCompanionActions<cr>";
        options.desc = "CodeCompanion: actions";
      }
      {
        mode = "v";
        key = "<leader>cv";
        action = "<cmd>CodeCompanionChat Add<cr>";
        options.desc = "CodeCompanion: add selection to chat";
      }
      {
        mode = [
          "n"
          "v"
        ];
        key = "<leader>ci";
        action = ":CodeCompanion ";
        options.desc = "CodeCompanion: inline prompt";
      }
      {
        mode = "n";
        key = "<leader>cp";
        action = "<cmd>CCProjectInfo<cr>";
        options.desc = "CodeCompanion: project info";
      }
      {
        mode = "n";
        key = "<leader>cP";
        action = "<cmd>CCProjectInit<cr>";
        options.desc = "CodeCompanion: init project config";
      }
    ];

    # Optional: type `cc` in the command line instead of `CodeCompanion`.
    extraConfigLua = ''
      vim.cmd([[cab cc CodeCompanion]])
    '';
  };
}
