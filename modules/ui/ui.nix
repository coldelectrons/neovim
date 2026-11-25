# Look and layout: colours, icons, statusline, buffer tabs and a sticky header for the current scope.
{
  flake.nixvimModules.neovim = {
    # web-devicons: file-type icons for the explorer, tabs and statusline (needs a Nerd Font in the terminal)
    plugins.web-devicons.enable = true;
    plugins.mini-icons.enable = true;

    # lualine: statusline showing mode, git branch, diagnostics and file type
    plugins.lualine.enable = true;

    # bufferline: open files shown as tabs along the top
    plugins.bufferline.enable = true;

    # treesitter-context: keeps the current function or class header pinned at the top while scrolling
    plugins.treesitter-context.enable = true;

    # fidget: small corner messages while language servers load or index
    plugins.fidget.enable = true;

  };
}
