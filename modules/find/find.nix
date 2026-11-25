# Finding things: fuzzy search over files, text, symbols and help, plus project-wide find and replace.
{
  flake.nixvimModules.neovim = {

    # ripgrep and fd power the file and text search
    dependencies = {
      ripgrep.enable = true;
      fd.enable = true;
    };

    # grug-far: find and replace across the whole project, with a preview of every change
    plugins.grug-far.enable = true;

    keymaps = [
      {
        mode = "n";
        key = "<leader>sr";
        action = "<cmd>GrugFar<CR>";
        options.desc = "Find and replace in project";
      }
    ];
  };
}
