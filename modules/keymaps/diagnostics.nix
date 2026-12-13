_: {
  flake.nixvimModules.neovim = {

    # which-key groups
    extraConfigLua = ''
      require("which-key").add({
        { "<leader>d", group = "diagnostics" },
      })
    '';

    keymaps =
      let
        lua = key: desc: body: {
          inherit key;
          mode = "n";
          action.__raw = "function() ${body} end";
          options.desc = desc;
        };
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
        (lua "<leader>do" "diagnostic: l[o]clist" "vim.diagnostic.setloclist()")
        (lua "<leader>dc" "diagnotic: [c]ursor" ''vim.diagnostic.open_float({ scope = "b" })'')
        (lua "<leader>dd" "diagnotic: line" "vim.diagnostic.open_float()")
        (lua "<leader>db" "diagnotic: buffer" ''vim.diagnostic.open_float({ scope = "b" })'')
        (lua "<leader>dl" "diagnotic: [l]ogs" ''vim.cmd("tabnew " .. vim.fn.stdpath("log"))'')
        (lua "<leader>dT" "diagnotic: [T]oggle (full global)"
          "vim.diagnostic.enable(not vim.diagnostic.is_enabled())"
        )
        (lua "<leader>ud" "ui toggle: [d]iagnostic virtual lines" ''
          local new_config = not vim.diagnostic.config().virtual_lines
          vim.diagnostic.config({ virtual_lines = new_config })
        '')
        (lua "<leader>uD" "ui toggle: [D]iagnostic (full local)"
          "vim.diagnostic.enable(not vim.diagnostic.is_enabled({bufnr=0}), {bufnr=0})"
        )
        (lua "<leader>uh" "ui toggle: inlay [h]ints"
          "vim.lsb.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())"
        )
      ];
  };
}
