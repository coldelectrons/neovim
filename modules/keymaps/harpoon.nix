{
  flake.nixvimModules.neovim =
    # Project-level: finding, sessions, and marks.
    {
      # # which-key groups
      # extraConfigLua = ''
      #   require("which-key").add({
      #     -- { "<leader>h", group = "harpoon" },
      #   })
      # '';
      #
      # keymaps =
      #   let
      #     hlist = key: desc: src: {
      #       inherit key;
      #       mode = "n";
      #       action.__raw = ''function() require("harpoon"):list().${src} end'';
      #       options.desc = desc;
      #     };
      #   in
      #   [
      #     (hlist "<leader>ha" "Harpoon add file" "add()")
      #     (hlist "<C-1>" "Harpoon file 1" "select(1)")
      #     (hlist "<C-2>" "Harpoon file 2" "select(2)")
      #     (hlist "<C-3>" "Harpoon file 3" "select(3)")
      #     (hlist "<C-4>" "Harpoon file 4" "select(4)")
      #     {
      #       key = "<leader>h";
      #       mode = "n";
      #       action.__raw = "function() require'harpoon'.ui:toggle_quick_menu(require'harpoon':list()) end";
      #       options.desc = "Harpoon Menu";
      #     }
      #   ];
    };
}
