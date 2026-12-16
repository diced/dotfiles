{ lib, ... }:
let
  listModules = import ../../lib/listModules.nix lib;
in
{
  imports = lib.concatMap (dir: lib.attrValues (listModules dir)) [
    ./plugins
    ./lazy
  ];

  vim = {
    viAlias = true;
    vimAlias = true;

    autopairs.nvim-autopairs.enable = true;
    binds.whichKey.enable = true;
    clipboard.enable = true;
    mini.surround.enable = true;

    options = {
      title = true;
      titlestring = "nvim (%{fnamemodify(getcwd(), ':t')})";

      tabstop = 2;
      shiftwidth = 2;
      expandtab = true;

      cursorline = true;

      guicursor = "n-v-c:block-Cursor,i-ci-ve:ver25,r-cr:hor20,o:hor50";

      wrap = false;

      foldcolumn = "0";
      foldlevel = 99;
      foldlevelstart = 99;
    };
  };
}
