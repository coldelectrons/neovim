_: {
  flake.nixvimModules.neovim = { lib, ... }:
  let
    lua = lib.nixvim.mkRaw;
  in
  {
    autoGroups = {
      highlight-yank.clear = true;
    };

    autoCmd = [
      {
        event = "TextYankPost";
        group = "highlight-yank";
        callback =
          lua
            # lua
            ''
              function()
                vim.hl.on_yank()
              end
            '';
        desc = "Highlight on TextYankPost";
      }
    ];
  };
}
