{
  flake.nixvimModules.neovim = {
    # which-key groups
    extraConfigLua = ''
      require("which-key").add({
        { "<leader><leader>", group = "hop" },
      })
    '';

    keymaps =
      let
        cmd = key: desc: command: {
          inherit key;
          mode = "n";
          action = command;
          options = {
            silent = true;
            inherit desc;
          };
        };
      in
      [
        (cmd "<leader><leader>a" "Hop anywhere" "<cmd>HopAnywhere<cr>")
        (cmd "<leader><leader>c" "Hop character" "<cmd>HopChar1<cr>")
        (cmd "<leader><leader>C" "Hop characters" "<cmd>HopChar2<cr>")
        (cmd "<leader><leader>l" "Hop line start" "<cmd>HopLineStart<cr>")
        (cmd "<leader><leader>L" "Hop line" "<cmd>HopLine<cr>")
        (cmd "<leader><leader>v" "Hop vertical" "<cmd>HopVertical<cr>")
        (cmd "<leader><leader>g" "Hop pattern" "<cmd>HopPattern<cr>")
        (cmd "<leader><leader>p" "Hop previous word" "<cmd>HopWordBC<cr>")
        (cmd "<leader><leader>n" "Hop next word" "<cmd>HopWordAC<cr>")
        (cmd "<leader><leader>w" "Hop word" "<cmd>HopWord<cr>")
      ];
  };
}
