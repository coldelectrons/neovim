{
  self,
  inputs,
  ...
}:
{
  flake.nixvimModules.theme =
    { pkgs, ... }@args:
    {
      colorscheme = "tokyonight";

			colorschemes.tokyonight = {
				enable = true;
				autoLoad = true;
				settings = {
					style = "night";
					transparent = false;
					borders = true;
					contrast = false;
					disable_background = false;
					enable_sidebar_background = true;
				};
			};
    };
}
