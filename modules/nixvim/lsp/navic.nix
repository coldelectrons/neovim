{ self, inputs, ... }@top:
let
  plugin_name = "navic";
in
{
  flake.nixvimModules.${plugin_name} =
    { pkgs, ... }@a:
    {
      plugins = {
        ${plugin_name} = {
					enable = true;
					settings = {
						highlight = true;
						separator = "  ";

						lsp = {
							autoAttach = true;

							preference = [ "nixd" ];
						};
					};
				};
			};
		};
	};
}
