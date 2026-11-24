{ ... }:
let
  plugin_name = "nix";
in
{
  flake.nixvimModules.${plugin_name} =
    { ... }:
    {
			plugins = {
				direnv.enable = true;
				nix.enable = true;
				nix-develop.enable = true;
			};
		};
}
