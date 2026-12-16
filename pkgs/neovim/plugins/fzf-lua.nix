{ lib, ... }:
let
  picker = key: command: desc: {
    inherit key desc;
    mode = "n";
    lua = true;
    action = ''
      function()
        if vim.bo.filetype == "NvimTree" then
          vim.cmd("wincmd l")
        end
        require("fzf-lua").${command}()
      end
    '';
  };
in
{
  vim.fzf-lua = {
    enable = true;

    setupOpts = {
      previewers.builtin.snacks_image.enabled = false;

      fzf_opts = {
        "--history" = lib.generators.mkLuaInline ''
          vim.fn.stdpath("data") .. '/fzf-lua-history'
        '';
      };
    };
  };

  vim.keymaps = [
    (picker "<leader>ff" "files" "fzf-lua: Find Files")
    (picker "<leader>fg" "live_grep" "fzf-lua: Live Grep")
    (picker "<leader>fb" "buffers" "fzf-lua: Buffers")
    (picker "<leader>fc" "git_commits" "fzf-lua: Git Commits")
    (picker "<leader>flr" "lsp_references" "fzf-lua: LSP References")
    (picker "<leader>fld" "lsp_declarations" "fzf-lua: LSP Declarations")
    (picker "<leader>flf" "lsp_finder" "FzfLua: LSP Finder")
  ];
}
