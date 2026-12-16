{ lib, ... }:
let
  clientNames = lib.generators.mkLuaInline ''
    function()
      local hidden = { toggleterm = true, NvimTree = true, ["neo-tree"] = true, TelescopePrompt = true }
      if hidden[vim.bo.filetype] then
        return ""
      end

      local labels = {
        copilot = " ",
        ["vscode-json-language-server"] = "json",
        ["yaml-language-server"] = "yaml",
      }
      local clients = vim.lsp.get_clients({ bufnr = 0 })
      return table.concat(vim.tbl_map(function(client)
        return labels[client.name] or client.name
      end, clients), ", ")
    end
  '';
in
{
  vim.statusline.lualine = {
    enable = true;
    setupOpts = {
      options.globalstatus = false;
      sections = {
        lualine_a = [
          {
            "@1" = "mode";
            icons_enabled = true;
          }
        ];
        lualine_b = [
          {
            "@1" = "filetype";
            colored = true;
            icon_only = true;
            icon.align = "left";
            separator = "";
          }
          {
            "@1" = "filename";
            symbols = {
              modified = " ";
              readonly = " ";
            };
            path = 1;
          }
        ];
        lualine_c = [
          {
            "@1" = "diff";
            colored = false;
            diff_color = {
              added = "DiffAdd";
              modified = "DiffChange";
              removed = "DiffDelete";
            };
          }
        ];
        lualine_x = [
          {
            "@1" = clientNames;
            icon = " ";
          }
          {
            "@1" = "diagnostics";
            sources = [ "nvim_diagnostic" ];
            symbols = {
              error = "󰅙  ";
              warn = "  ";
              info = "  ";
              hint = "󰌵 ";
            };
            colored = true;
            update_in_insert = false;
            always_visible = false;
            diagnostics_color = {
              color_error.fg = "red";
              color_warn.fg = "yellow";
              color_info.fg = "cyan";
            };
          }
        ];
        lualine_y = [
          {
            "@1" = "searchcount";
            maxcount = 999;
            timeout = 120;
          }
          {
            "@1" = "branch";
            icon = " ";
          }
        ];
        lualine_z = [
          { "@1" = "progress"; }
          { "@1" = "location"; }
          {
            "@1" = "fileformat";
            color.fg = "black";
            symbols = {
              unix = "LF";
              dos = "CRLF";
              mac = "LF";
            };
          }
        ];
      };
      inactive_sections.lualine_c = [
        {
          "@1" = "filename";
          path = 1;
        }
      ];
    };
  };
}
