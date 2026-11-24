{ self, inputs, ... }@top:
let
  plugin_name = "treesitter";
in
{
  flake.nixvimModules.${plugin_name} =
    {
      pkgs,
      lib,
      config,
      ...
    }@a:
    let
      inherit (lib.nixvim) mkraw;
    in
    {
      plugins = {
        # https://nix-community.github.io/nixvim/plugins/treesitter/index.html#treesitter
        ${plugin_name} = {
          enable = true;
          highlight.enable = true;
          folding.enable = true;
					nixvimInjections = true;
					settings = {
						indent = {
							enable = true;
							## Disable is either:
							## ... a list of a lua-function.
							## See: <https://nix-community.github.io/nixvim/plugins/treesitter/indent.html#pluginstreesitterindentdisable>
							## ... or a function:
							# --- key=true => disable TS indent expr for key
							# ---Values recieved from nixvim? Via tree-sitter?
							# ---@param lang string tree-sitter language name
							# ---@param buf integer `bufnr` of target
							# ---@param ft string `filetype` of target
							# ---@return boolean Disable when returning `true`
							disable.__raw = ''
								function(lang, buf, ft)
									local disabled_ft = {
										nix = true,
									}
									if disabled_ft[lang] then
										vim.bo[buf].cindent = true
										vim.opt_local.cinwords:append("let")
									end
									return disabled_ft[lang]
								end
							'';
						};
					};

					# grammarPackages = config.plugins.treesitter.package.passthru.allGrammars ++ [
					# 	pkgs.plusultra.tree-sitter-cpp2
					# ];
          # #NOTE: by default all grammar is installed
          # grammarPackages = with config.plugins.treesitter.package.builtGrammars; [
          #   awk
          #   bash
          #   c c_sharp clojure cmake comment commonlisp cpp css
          #   diff dockerfile
          #   editorconfig
          #   fish
          #   git_config git_rebase gitattributes gitcommit gitignore go gpg
          #   html hyprlang
          #   ini
          #   java javadoc javascript jq jsdoc json json5
          #   kdl kitty
          #   latex lua luadoc
          #   make markdown markdown_inline meson
          #   nix
          #   nu
          #   powershell printf python
          #   regex rst rust
          #   scheme ssh_config sway
          #   # tmux # removed in unstable
          #   todotxt toml typescript
          #   vim vimdoc
          #   xcompose xml xresources
          #   yaml yuck
          #   # zathurarc # removed in unstable
          #   zig ziggy ziggy_schema zsh
          # ];
        };

        treesitter-context = {
          enable = true;
          settings = {
            multiwindow = true;
            max_lines = "25%";
            multiline_threshold = 1; # TEST:
            # separator = "-";
          };
        };
				ts-context-commentstring.enable = true;
				ts-comments = {
					enable = true;
					lazyLoad.settings.event = "DeferredUIEnter";
					settings = {
						lang = {
							astro = "<!-- %s -->";
							axaml = "<!-- %s -->";
							blueprint = "// %s";
							c = "// %s";
							c_sharp = "// %s";
							clojure = [
								";; %s"
								"; %s"
							];
							cpp = "// %s";
							cs_project = "<!-- %s -->";
							cue = "// %s";
							fsharp = "// %s";
							fsharp_project = "<!-- %s -->";
							gleam = "// %s";
							glimmer = "{{! %s }}";
							graphql = "# %s";
							handlebars = "{{! %s }}";
							hcl = "# %s";
							html = "<!-- %s -->";
							hyprlang = "# %s";
							ini = "; %s";
							ipynb = "# %s";
							javascript = {
								__unkeyed-1 = "// %s";
								__unkeyed-2 = "/* %s */";
								call_expression = "// %s";
								jsx_attribute = "// %s";
								jsx_element = "{/* %s */}";
								jsx_fragment = "{/* %s */}";
								spread_element = "// %s";
								statement_block = "// %s";
							};
							nix = "# %s";
							nu = "# %s";
							php = "// %s";
							rego = "# %s";
							rescript = "// %s";
							rust = [
								"// %s"
								"/* %s */"
							];
							sql = "-- %s";
							styled = "/* %s */";
							svelte = "<!-- %s -->";
							templ = {
								__unkeyed-1 = "// %s";
								component_block = "<!-- %s -->";
							};
							terraform = "# %s";
							tsx = {
								__unkeyed-1 = "// %s";
								__unkeyed-2 = "/* %s */";
								call_expression = "// %s";
								jsx_attribute = "// %s";
								jsx_element = "{/* %s */}";
								jsx_fragment = "{/* %s */}";
								spread_element = "// %s";
								statement_block = "// %s";
							};
							twig = "{# %s #}";
							typescript = [
								"// %s"
								"/* %s */"
							];
							vue = "<!-- %s -->";
							xaml = "<!-- %s -->";
						};
					};
				};
      };

			keymaps = [
				{
					mode = "n";
					key = "<leader>xt";
					action = "";
					options = {
						desc = "Treesitter";
					};
				}
				{
					mode = "n";
					key = "<leader>xth";
					action = "<cmd>Inspect<cr>";
					options = {
						desc = "Treesitter: Inspect";
						silent = true;
						noremap = true;
					};
				}
				{
					mode = [
						"n"
						"v"
					];
					action = "<cmd>InspectTree<cr>";
					key = "<leader>xtP";
					options = {
						desc = "Treesitter: inspect tree";
						silent = true;
						noremap = true;
					};
				}
			];
    };
}
