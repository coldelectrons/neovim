# Language servers: go to definition, hover docs, rename, code actions, inline errors and inlay type hints.
_: {
  flake.nixvimModules.neovim = { pkgs, ... }: {
    # nvim-lspconfig: supplies each server's default command, file types and project-root detection
    plugins.lspconfig.enable = true;

    plugins.lsp-format = {
      enable = true;
      settings = {
        yaml = {
          tabwidth = 2;
        };
        python = {
          tabwidth = 4;
        };
      };
    };

    plugins.lsp-lines.enable = true;
    plugins.lsp-signature.enable = true;

    # Diagnostics: errors and warnings printed at the end of the offending line
    diagnostic.settings = {
      virtual_text = true;
      severity_sort = true;
      float.border = "rounded";
    };

    lsp = {
      inlayHints.enable = true; # Inline type and parameter-name hints

      # Added in any buffer with a language server; the rest (grn, gra, grr, gri, grt, gO) are Neovim defaults
      keymaps = [
        {
          key = "gd";
          lspBufAction = "definition";
          options.desc = "Go to definition";
        }
        {
          key = "gD";
          lspBufAction = "declaration";
          options.desc = "Go to declaration";
        }
        {
          # Overrides Neovim's plain-text default hover with lspsaga's bordered, markdown-rendered popup
          key = "K";
          action = "<CMD>Lspsaga hover_doc<CR>";
          options.desc = "Hover docs";
        }
      ];

      servers = {
        "*" = {
          config = {
            capabilities.textDocument.semanticTokens.multilineTokenSupport = true;
            root_markers = [
              ".git"
            ];
          };
        };

        # ast_grep = { enable = true; }; # c-like *
        # c / c++
        ccls = {
          enable = true;
        };
        clangd = {
          enable = true;
          config = {
            cmd = [
              "clangd"
              "--background-index"
              # "--clang-tidy"
            ];
            filetypes = [
              "c"
              "cpp"
              "doxygen" # "c.doxygen" "cpp.doxygen"
              "objc"
              "objcpp"
              "cuda"
            ];
            root_markers = [
              "compile_commands.json"
              "compile_flags.txt"
            ];
          };
        };

        cmake.enable = true;

        # Python: types, completion and inlay hints; picks up ./.venv on its own
        basedpyright = {
          enable = true;
          config.settings.basedpyright.analysis = {
            typeCheckingMode = "standard";
            inlayHints = {
              variableTypes = true;
              callArgumentNames = true;
              functionReturnTypes = true;
            };
          };
        };

        # Python: ruff lint warnings and quick fixes
        ruff.enable = true;

        # Rust; placed last on PATH so a project's own rust-analyzer, matching its toolchain, wins
        rust_analyzer = {
          enable = true;
          packageFallback = true;
          config.settings."rust-analyzer".check.command = "clippy";
        };

        # Nix, with completion for this flake's NixOS and home-manager options
        nil_ls = {
          enable = true;
          config = {
            settings = {
              # formatting = [ "${lib.getExe' pkgs.nixfmt-rs "nixfmt"}" ]; # "alejandra"
              nix.flake = {
                autoArchive = true;
                autoEvalInputs = true;
              };
              #TODO: disable lsp-function: goto definition
              #: nixd also has it
            };
          };
        };
        #: NOTE: See below, I will use luaConfig.post = '' ... '';
        # TODO: See how well this simpler nixd works, vs the extraluaConfig for per-project work
        nixd = {
          enable = true;
          config.settings.nixd =
            let
              flake = "(builtins.getFlake (toString ./.))";
              hostname = ''(builtins.replaceStrings [ "\n" ] [ "" ] (builtins.readFile "/etc/hostname"))'';
            in
            {
              nixpkgs.expr = "import ${flake}.inputs.nixpkgs { }";
              options = {
                nixos.expr = "${flake}.nixosConfigurations.${hostname}.options";
                home-manager.expr = "${flake}.homeConfigurations.${hostname}.options";
              };
            };
          #: WARN Prefer having config at: <repo>/.nvim/lsp/nixd.lua
          #:      (That way, it is local only. I don't want this to be global)
          # options = {
          #   nixvim.expr = ''(builtins.getFlake "${self}").packages.${pkgs.stdenv.hostPlatform.system}.default.options'';
          # };
          #: TODO Test is this makes any useful difference
          # options = {
          # 	nixos = {
          # 		expr = ''
          # 			let configs = (builtins.getFlake ("git+file://" + builtins.toString ./.)).nixosConfigurations; in (builtins.head (builtins.attrValues configs)).options
          # 		'';
          # 	};
          # 	home_manager = {
          # 		expr = ''
          # 			let configs = (builtins.getFlake ("git+file://" + builtins.toString ./.)).homeConfigurations; in (builtins.head (builtins.attrValues configs)).options
          # 		'';
          # 	};
          # 	darwin = {
          # 		expr = ''
          # 			let configs = (builtins.getFlake ("git+file://" + builtins.toString ./.)).darwinConfigurations; in (builtins.head (builtins.attrValues configs)).options
          # 		'';
          # 	};
          # };
        };

        # TypeScript and JavaScript, with parameter and type hints
        vtsls = {
          enable = true;
          config.settings =
            let
              inlayHints = {
                parameterNames.enabled = "literals";
                variableTypes.enabled = true;
                functionLikeReturnTypes.enabled = true;
                propertyDeclarationTypes.enabled = true;
              };
            in
            {
              typescript = { inherit inlayHints; };
              javascript = { inherit inlayHints; };
            };
        };

        # Typst; typstyle doubles as its formatter
        tinymist = {
          enable = true;
          config.settings.formatterMode = "typstyle";
        };

        terraformls.enable = true; # Terraform / OpenTofu (.tf, .tfvars)
        taplo.enable = true; # TOML
        # tombi.enable = true; # TOML
        jsonls.enable = true; # JSON, with schemas from SchemaStore
        yamlls.enable = true; # YAML, with schemas from SchemaStore
        bashls.enable = true; # Bash and sh
        marksman.enable = true; # Markdown links and headings
        rumdl.enable = true; # markdown
        dockerls.enable = true; # Dockerfile
        docker_compose_language_service.enable = true; # compose.yaml
        texlab.enable = true; # LaTeX
        zk.enable = true;
      };

      #
      # luaConfig.post = ''
      #   do
      #     local augroup = vim.api.nvim_create_augroup
      #     local autocmd = vim.api.nvim_create_autocmd
      #
      #     -- INFO: From Kickstart-nvim
      #     autocmd('LspAttach', {
      #       group = augroup('LspAttach_Nested_autocmd', { clear = true }),
      #
      #       callback = function(event)
      #         -- Nice highlight on lsp sysmbols
      #         local client = vim.lsp.get_client_by_id(event.data.client_id)
      #         if client and client:supports_method('textDocument/documentHighlight', event.buf) then
      #
      #           local highlight_augroup = augroup('Lsp_Nested_CursorHold', { clear = false })
      #           autocmd({ 'CursorHold', 'CursorHoldI' }, {
      #             buffer = event.buf,
      #             group = highlight_augroup,
      #             callback = vim.lsp.buf.document_highlight,
      #           })
      #
      #           autocmd({ 'CursorMoved', 'CursorMovedI' }, {
      #             buffer = event.buf,
      #             group = highlight_augroup,
      #             callback = vim.lsp.buf.clear_references,
      #           })
      #
      #           autocmd('LspDetach', {
      #             group = augroup('Lsp_Nested_LspDetach', { clear = true }),
      #             callback = function(event2)
      #               vim.lsp.buf.clear_references()
      #               vim.api.nvim_clear_autocmds { group = 'LspAttach_Nested_autocmd', buffer = event2.buf }
      #             end,
      #           })
      #         end
      #
      #         -- make the log stfu -- see: `:h lsp-log`
      #         vim.lsp.log.set_level('off')
      #       end,
      #     })
      #   end
      #
      #   -- Setting nixd lsp-config with basically Lua+Nix voodoo magic...
      #   -- See <https://github.com/nix-community/nixd/blob/main/nixd/docs/configuration.md#where-to-place-the-configuration>
      #   do
      #     local root_markers = { "flake.nix", ".git" }
      #     local is_devenv = vim.env.DEVENV_ROOT and true
      #     local root_path = vim.env.DEVENV_ROOT or vim.fs.root(0, root_markers) or vim.env.PWD
      #     local get_flake_base = '(builtins.getFlake ' .. root_path .. ').'
      #
      #     -- local f = assert(io.popen("hostname"))
      #     -- local host = f:read("*l") or "ThinkIce"
      #     -- f:close()
      #     -- local user = vim.env.USER or "LibereCode"
      #     --
      #     -- ---TEST path to $HOME/nixos
      #     -- local nixos_opts = get_flake_base .. 'nixosConfigurations.' .. host .. '.options'
      #     -- local hm_opts
      #     -- hm_opts = nixos_opts .. '.home-manager.users.type.getSubOptions []'
      #     -- if not vim.uv.fs_stat("/etc/NIXOS") then
      #     --   hm_opts = get_flake_base .. 'homeConfigurations.' .. user .. '@' .. host .. '.options'
      #     -- end
      #
      #     -- local flake_parts_opts = get_flake_base .. 'debug.options'
      #     -- local flake_parts_perSys_opts = get_flake_base .. 'currentSystem.options'
      #
      #     vim.lsp.config("nixd", vim.tbl_deep_extend( "force", vim.lsp.config.nixd, {
      #       cmd = is_devenv and { "devenv", "lsp" } or { "nixd" },
      #       -- filetypes = { "nix" },
      #       -- root_markers = root_markers,
      #       settings =  {
      #         nixd = {
      #         -- diagnostic = {}, -- <- ???
      #           -- TODO: SET THESE PER PROJECT (in {root}/.nvim/lsp/nixd.lua)
      #           -- options = {
      #           --   nixos = { expr = nixos_opts },
      #           --   home_manager = { expr = hm_opts },
      #           --   -- ["flake-parts"] = { expr = flake_parts_opts },
      #           --   -- ["flake-parts2"] = { expr = flake_parts_perSys_opts },
      #           -- },
      #         },
      #       },
      #     }))
      #
      #   end
      #
      # '';
    };

    extraPackages = with pkgs; [
      shellcheck # Bash linter that bashls runs behind the scenes
      nixfmt
      alejandra
      clang-tools
      deadnix
    ];

    extraPlugins = with pkgs.vimPlugins; [
      actions-preview-nvim
    ];

    # schemastore: a catalogue of JSON/YAML schemas (package.json, GitHub workflows, docker-compose, ...) for validation and completion
    plugins.schemastore = {
      enable = true;
      json.enable = true;
      yaml.enable = true;
    };

    # crates: in Cargo.toml, shows the latest version of each dependency and offers upgrades
    plugins.crates.enable = true;

    # trouble: a Problems panel listing every error and warning
    plugins.trouble.enable = true;

    # lspsaga: prettier LSP popups (rounded border, icons, markdown rendering) than Neovim's default
    plugins.lspsaga = {
      enable = true;
      settings.ui.border = "rounded";
    };

    plugins.lspkind.enable = true;

    keymaps = [
      {
        mode = "n";
        key = "<leader>xx";
        action = "<cmd>Trouble diagnostics toggle<CR>";
        options.desc = "Problems (project)";
      }
      {
        mode = "n";
        key = "<leader>xb";
        action = "<cmd>Trouble diagnostics toggle filter.buf=0<CR>";
        options.desc = "Problems (this file)";
      }
      {
        mode = "n";
        key = "<leader>xq";
        action = "<cmd>Trouble qflist toggle<CR>";
        options.desc = "Quickfix list";
      }
      # Lua one-liners: Neovim has no Ex command for these toggles
      {
        mode = "n";
        key = "<leader>uh";
        action.__raw = "function() vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled()) end";
        options.desc = "Toggle inlay hints";
      }
      {
        mode = "n";
        key = "<leader>ud";
        action.__raw = "function() vim.diagnostic.enable(not vim.diagnostic.is_enabled()) end";
        options.desc = "Toggle diagnostics";
      }
    ];
  };
}
