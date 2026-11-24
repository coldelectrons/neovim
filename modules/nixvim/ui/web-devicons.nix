{ ... }:
let
  plugin_name = "web-devicons";
in
{
  flake.nixvimModules.${plugin_name} =
    { ... }:
    {
			plugins.web-devicons = {
				enable = true;
			};
			plugins.mini-icons.enable = true;
		};
}
