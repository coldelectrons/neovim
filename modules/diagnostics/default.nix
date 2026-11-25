_: {
  flake.nixvimModules.neovim = { lib, ... }:
  let
    lua = lib.nixvim.mkRaw;
  in
  {
    # NOTE See ./tiny-inline-diagnostic.nix
    diagnostic.settings = {
      update_in_insert = false;
      # severity_sort = false;

      float = {
        border = "rounded";
        source = "if_many";
      };
      underline.severity.min = lua "vim.diagnostic.severity.INFO";

      ## disable nvim default virtual_text (See ./tiny-inline-diagnostic.lua)
      virtual_text = false;
      virtual_lines = false;
      # virtual_text.virt_text_pos = "eol_right_align"; # `:h nvim_buf_set_extmark()`
      # virtual_lines = {
      #   current_line = true;
      #   severity.min = lua "vim.diagnostic.severity.WARN";
      # };

      jump.on_jump.__raw = "on_jump";
    };

    keymaps = [
      {
        mode = [ "n" ];
        key = "<leader>do";
        options.desc = "diagnostic: l[o]clist";
        action = lua ''function() vim.diagnostic.setloclist() end'';
      }
      {
        mode = [ "n" ];
        key = "<leader>dc";
        options.desc = "diagnotic: [c]ursor";
        action = lua ''function() vim.diagnostic.open_float({ scope = "b" }) end'';
      }
      {
        mode = [ "n" ];
        key = "<leader>dd";
        options.desc = "diagnotic: line";
        action = lua ''function() vim.diagnostic.open_float() end'';
      }
      {
        mode = [ "n" ];
        key = "<leader>db";
        options.desc = "diagnotic: buffer";
        action = lua ''function() vim.diagnostic.open_float({ scope = "b" }) end'';
      }
      {
        mode = [ "n" ];
        key = "<leader>dl";
        options.desc = "diagnotic: [l]ogs";
        action = lua ''function() vim.cmd("tabnew " .. vim.fn.stdpath("log")) end'';
      }
      {
        mode = [ "n" ];
        key = "<leader>dT";
        options.desc = "diagnotic: [T]oggle (full global)";
        action = lua ''function() vim.diagnostic.enable(not vim.diagnostic.is_enabled()) end'';
      }
      {
        mode = [ "n" ];
        key = "<leader>u";
        options.desc = "ui toggles";
        action = "<nop>";
      }
      {
        mode = [ "n" ];
        key = "<leader>ud";
        options.desc = "ui toggle: [d]iagnostic virtual lines";
        action = lua ''
          function()
            local new_config = not vim.diagnostic.config().virtual_lines
            vim.diagnostic.config({ virtual_lines = new_config })
          end
        '';
      }
      {
        mode = [ "n" ];
        key = "<leader>uD";
        options.desc = "ui toggle: [D]iagnostic (full local)";
        action = lua ''
          function()
            vim.diagnostic.enable(not vim.diagnostic.is_enabled({bufnr=0}), {bufnr=0})
          end
        '';
      }
      {
        mode = [ "n" ];
        key = "<leader>uh";
        options.desc = "ui toggle: inlay [h]ints";
        action = lua ''
          function()
            vim.lsb.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
          end
        '';
      }
    ];
  };
}
