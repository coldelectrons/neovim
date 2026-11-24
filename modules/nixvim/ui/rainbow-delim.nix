{ ... }:
let
  plugin_name = "rainbow-delimiters";
in
{
  flake.nixvimModules.${plugin_name} =
    { ... }:
    {
      plugins = {
				rainbow-delimiters = {
					enable = true;
				};
			};
		};
}
