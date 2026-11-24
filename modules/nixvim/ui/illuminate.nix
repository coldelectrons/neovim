{ ... }:
let
  plugin_name = "illuminate";
in
{
  flake.nixvimModules.${plugin_name} =
    { ... }:
    {
      plugins = {
				illuminate = {
					enable = true;

					settings = {
						filetypes_denylist = [
							"dirvish"
							"fugitive"
							"alpha"
							"neo-tree"
							"lazy"
							"TelescopePrompt"
							"Trouble"
							"NvimTree"
							"Yazi"
							"spectre_panel"
							"aerial"
						];
						large_file_cutoff = 3000;
					};
				};
			};
		};
}
