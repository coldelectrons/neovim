{ ... }:
let
  plugin_name = "gitsigns";
in
{
  flake.nixvimModules.${plugin_name} =
    { config, ... } rec:
    {
      plugins = {
        ${plugin_name} = {
					enable = true;

					settings = {
						current_line_blame = true;
						trouble = config.plugins.trouble.enable;

						signs = {
							add.text = "+";
							change.text = "~";
							delete.text = "-";
							topdelete.text = "-";
							changedelete.text = "~";
							untracked.text = "┆";
						};
					};
				};
			};
		};
}
