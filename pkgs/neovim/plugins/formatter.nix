{ lib, ... }:
let
  filetypes = [
    "javascript"
    "javascriptreact"
    "typescript"
    "typescriptreact"
    "json"
    "jsonc"
    "css"
    "scss"
    "less"
    "html"
    "vue"
    "svelte"
    "markdown"
    "mdx"
    "yaml"
  ];
in
{
  vim.formatter.conform-nvim = {
    enable = true;
    setupOpts.formatters_by_ft = lib.genAttrs filetypes (_: [ "oxfmt" ]) // {
      c = [ ];
      cpp = [ ];
    };
  };
}
