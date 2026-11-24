{
  ...
}:
let
  moduleName = "default";
in
{
  flake.nixvimModules.${moduleName} =
    {
      config,
      lib,
      ...
    }:
    {

      options =
        let
          inherit (lib) mkOption;
          inherit (lib.types) listOf str;
        in
        {
          extraConfigLuaList = mkOption {
            default = [ ];
            type = listOf str;
            description = ''
              A list of strings that will be merged to `extraConfigLua`
              See its use in
            '';
          };
        };

      config = {
        # ## platforms -- HM-options
        # inherit enable;
        # defaultEditor = true;
        # vimdiffAlias = true;
        # nixpkgs.useGlobalPackages = true;

        # options -- neovim
        viAlias = true;
        vimAlias = true;

        extraConfigLuaPre = ''
          -- Leader (+ local + reset)
          vim.g.mapleader = " "
          vim.g.maplocalleader = vim.keycode("<leader>") .. " "
          vim.keymap.set("", "<localleader><leader>", "", { desc = "reset <leader>" })
					if vim.g.neovide then
						vim.keymap.set('n', '<C-s>', ':w<CR>') -- Save
						vim.keymap.set('v', '<C-c>', '"+y') -- Copy
						vim.keymap.set('n', '<C-v>', '"+P') -- Paste normal mode
						vim.keymap.set('v', '<C-v>', '"+P') -- Paste visual mode
						vim.keymap.set('c', '<C-v>', '<C-R>+') -- Paste command mode
						vim.keymap.set('i', '<C-v>', '<ESC>l"+Pli') -- Paste insert mode
						vim.keymap.set({ "n", "v" }, "<C-=>", ":lua vim.g.neovide_scale_factor = vim.g.neovide_scale_factor + 0.1<CR>")
						vim.keymap.set({ "n", "v" }, "<C-->", ":lua vim.g.neovide_scale_factor = vim.g.neovide_scale_factor - 0.1<CR>")
						vim.keymap.set({ "n", "v" }, "<C-0>", ":lua vim.g.neovide_scale_factor = 1<CR>")
					end
        '';
        extraConfigLua = (builtins.concatStringsSep "\n" config.extraConfigLuaList);
        # extraConfigLuaPost = ""; # See ./lua/lua.nix

        clipboard = {
          register = "unnamedplus";
          providers.wl-copy = {
            enable = true;
            # package = pkgs.wl-clipboard-rs; # overlayed
          };
        };

        # ## enable lazy loading
        plugins.lz-n = {
          enable = true;
        };
				plugins.lzn-auto-require.enable = true;

        luaLoader.enable = true;
        performance = {
          byteCompileLua = {
            enable = true; # Roughly (on vs off): (ms) 90+-2 vs 97+-4

            #XXX: These screw up lua_ls
            ## (Solution would be to figure out how to source pre-compiled src ...)
            luaLib = false;
            nvimRuntime = false;
            plugins = false;
          };
          # combinePlugins = {enable = true;};
        };

				keymaps = [
					{
						mode = "n";
						key = "<leader>x";
						action = "";
						options = {
							desc = "e[x]tras";
						};
					}
					{
						mode = "n";
						key = "<leader>ch";
						action = "<cmd>noh<cr>";
						options = {
							silent = true;
							desc = "Clear highlight";
						};
					}
					{
						mode = "n";
						key = "<leader>cs";
						action = ''<cmd>let @/=""<cr>'';
						options = {
							silent = true;
							desc = "Clear search";
						};
					}
					{
						mode = "n";
						key = "<leader>bd";
						action = "<cmd>:BD<cr>";
						options = {
							silent = true;
							desc = "Delete buffer";
						};
					}
					{
						mode = "n";
						key = "<leader>bn";
						action = "<cmd>:bnext<cr>";
						options = {
							silent = true;
							desc = "Next buffer";
						};
					}
					{
						mode = "n";
						key = "<leader>bp";
						action = "<cmd>:bprevious<cr>";
						options = {
							silent = true;
							desc = "Previous buffer";
						};
					}
					{
						mode = "t";
						key = "<C-o>";
						action = ''<C-\><C-n>'';
						options = {
							silent = true;
							desc = "Exit terminal mode";
						};
					}
					{
						mode = "n";
						key = "<A-Up>";
						action = ''<C-\\><C-N><C-w>k'';
						options = {
							silent = true;
							desc = "window move, upward";
						};
					}
					{
						mode = "n";
						key = "<A-Down>";
						action = ''<C-\\><C-N><C-w>j'';
						options = {
							silent = true;
							desc = "window move, down";
						};
					}
					{
						mode = "n";
						key = "<A-Left>";
						action = ''<C-\\><C-N><C-w>h'';
						options = {
							silent = true;
							desc = "window move, left";
						};
					}
					{
						mode = "n";
						key = "<A-Right>";
						action = ''<C-\\><C-N><C-w>l'';
						options = {
							silent = true;
							desc = "window move, right";
						};
					}
					{
						mode = "i";
						key = "<A-j>";
						action = ''<Esc>:m .+1<CR>==gi'';
						options = {
							silent = true;
							desc = "move current line/block upward";
						};
					}
					{
						mode = "i";
						key = "<A-k>";
						action = ''<Esc>:m .-2<CR>==gi'';
						options = {
							silent = true;
							desc = "move current line/block downward";
						};
					}
					{
						mode = "n";
						key = "<A-j>";
						action = ''<Esc>:m .+1<CR>==gi'';
						options = {
							silent = true;
							desc = "move current line/block upward";
						};
					}
					{
						mode = "n";
						key = "<A-k>";
						action = ''<Esc>:m .-2<CR>==gi'';
						options = {
							silent = true;
							desc = "move current line/block downward";
						};
					}
					{
						mode = "n";
						key = "<C-h>";
						action = ''<C-w>h'';
						options = {
							silent = true;
							desc = "better window movement";
						};
					}
					{
						mode = "n";
						key = "<C-j>";
						action = ''<C-w>j'';
						options = {
							silent = true;
							desc = "better window movement";
						};
					}
					{
						mode = "n";
						key = "<C-k>";
						action = ''<C-w>k'';
						options = {
							silent = true;
							desc = "better window movement";
						};
					}
					{
						mode = "n";
						key = "<C-l>";
						action = ''<C-w>l'';
						options = {
							silent = true;
							desc = "better window movement";
						};
					}
					{
						mode = "n";
						key = "<C-Up>";
						action = '':resize -2<CR>'';
						options = {
							silent = true;
							desc = "resize with arrows";
						};
					}
					{
						mode = "n";
						key = "<C-Down>";
						action = '':resize +2<CR>'';
						options = {
							silent = true;
							desc = "resize with arrows";
						};
					}
					{
						mode = "n";
						key = "<C-Left>";
						action = '':vertical resize -2<CR>'';
						options = {
							silent = true;
							desc = "resize with arrows";
						};
					}
					{
						mode = "n";
						key = "<C-Right>";
						action = '':vertical resize +2<CR>'';
						options = {
							silent = true;
							desc = "resize with arrows";
						};
					}
					{
						mode = "n";
						key = "<leader>w";
						action = '''';
						options = {
							silent = true;
							desc = "Window";
						};
					}
					{
						mode = "n";
						key = "<leader>ws";
						action = ''<C-W>s'';
						options = {
							silent = true;
							desc = "Window split horizontally";
						};
					}
					{
						mode = "n";
						key = "<leader>wv";
						action = ''<C-W>v'';
						options = {
							silent = true;
							desc = "Window split vertically";
						};
					}
					{
						mode = "n";
						key = "<leader>wc";
						action = ''<C-W>c'';
						options = {
							silent = true;
							desc = "Window split close";
						};
					}
				];
      };

      # ## NOTE let nixvim handle colorscheme
      # stylix.targets.nixvim.enable = false;
    };
}
