_: {
  flake.nixvimModules.neovim = _: {
    # harpoon2; enable auto-runs setup. Its keymaps option was removed, so bind the List API directly.
    plugins.harpoon.enable = true;
  };
}
