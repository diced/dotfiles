{ lib, ... }:

{
  vim.autocomplete.blink-cmp = {
    enable = true;
    setupOpts = {
      signature = {
        enabled = true;
        window.border = "padded";
      };

      completion = {
        documentation.window.border = "padded";
        list.selection = {
          preselect = false;
          auto_insert = false;
        };
      };

      keymap = {
        "<Up>" = [
          "select_prev"
          "fallback"
        ];
        "<Down>" = [
          "select_next"
          "fallback"
        ];
      };

      enabled = lib.generators.mkLuaInline ''
        function()
          return vim.bo.filetype ~= "DressingInput"
        end
      '';
    };
  };
}
