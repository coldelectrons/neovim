_: {
  flake.nixvimModules.neovim = _: {
    keymaps = [
      {
        mode = "n";
        key = "<leader>fd";
        action = ''<cmd>lua require("Snacks.picker").diagnostics_buffer()<cr>'';
        options = {
          desc = "Find buffer diagnostics";
        };
      }
      {
        mode = "n";
        key = "<leader>fD";
        action = ''<cmd>lua require("Snacks.picker").diagnostics()<cr>'';
        options = {
          desc = "Find workspace diagnostics";
        };
      }
      {
        mode = "n";
        key = "<leader>fs";
        action = ''<cmd>lua require("Snacks.picker").lsp_symbols()<cr>'';
        options = {
          desc = "Find lsp document symbols";
        };
      }
      {
        mode = "n";
        key = "<leader>cd";
        action = ''<cmd>lua require("Snacks.picker").lsp_definitions()<cr>'';
        options = {
          desc = "code definition";
        };
      }
      {
        mode = "n";
        key = "<leader>ci";
        action = ''<cmd>lua require("Snacks.picker").lsp_implementations()<cr>'';
        options = {
          desc = "code implementation";
        };
      }
      {
        mode = "n";
        key = "<leader>cr";
        action = ''<cmd>lua require("Snacks.picker").lsp_references()<cr>'';
        options = {
          desc = "code references";
        };
      }
      {
        mode = "n";
        key = "<leader>ct";
        action = ''<cmd>lua require("Snacks.picker").lsp_type_definitions()<cr>'';
        options = {
          desc = "code type definition";
        };
      }
      {
        mode = "n";
        key = "<leader>cD";
        action = ''<cmd>lua require("Snacks.picker").lsp_declarations()<cr>'';
        options = {
          desc = "code declaration";
        };
      }
    ];
  };
}
