# Look and layout: colours, icons, statusline, buffer tabs and a sticky header for the current scope.
{
  flake.nixvimModules.neovim = {
    # web-devicons: file-type icons for the explorer, tabs and statusline (needs a Nerd Font in the terminal)
    plugins.web-devicons.enable = true;
    plugins.mini-icons = {
      enable = true;
      # mockDevIcons = true;
    };

    # bufferline: open files shown as tabs along the top
    # plugins.bufferline = {
    #   enable = true;
    #   settings.options = {
    #     always_show_bufferline = false;
    #     diagnostics = "nvim_lsp";
    #     close_command.__raw = "function(n) Snacks.bufdelete(n) end";
    #     right_mouse_command.__raw = "function(n) Snacks.bufdelete(n) end";
    #     diagnostics_indicator.__raw = ''
    #       function(_, _, diag)
    #         local icons = { Error = " ", Warn = " " }
    #         local ret = (diag.error and icons.Error .. diag.error .. " " or "")
    #           .. (diag.warning and icons.Warn .. diag.warning or "")
    #         return vim.trim(ret)
    #       end'';
    #     # reserve a column for the snacks explorer/picker sidebar so tabs don't span it
    #     offsets = [
    #       { filetype = "snacks_layout_box"; }
    #     ];
    #   };
    # };

    # fidget: small corner messages while language servers load or index
    plugins.fidget.enable = true;

  };
}
