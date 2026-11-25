{ ... }: {
  flake.nixvimModules.neovim = { ... }: {
      plugins = {
				rainbow-delimiters = {
					enable = true;
				};
			};
		};
}
