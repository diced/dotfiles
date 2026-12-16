{ lib, ... }:

{
  vim.utility.snacks-nvim = {
    enable = true;

    setupOpts = {
      dashboard = {
        sections = [
          {
            title = "neovim";
            align = "center";
            padding = 3;
          }
          {
            pane = 1;
            icon = " ";
            title = "Projects";
            section = "projects";
            indent = 2;
            padding = 1;
            action = lib.generators.mkLuaInline ''
              function(session_name)
                require("auto-session").restore_session(session_name)
              end
            '';
            dirs = lib.generators.mkLuaInline ''
              function()
                local root = require("auto-session").get_root_dir()
                local sessions = require("auto-session.lib").get_session_list(root)
                return vim.tbl_map(function(session)
                  return session.display_name
                end, sessions)
              end
            '';
          }
          {
            pane = 1;
            icon = " ";
            title = "Recent Files";
            section = "recent_files";
            indent = 2;
            padding = 1;
          }

          {
            icon = " ";
            key = "q";
            desc = "Quit";
            action = ":qa";
          }
          {
            icon = " ";
            key = "s";
            desc = "Search Sessions";
            action = ":AutoSession search";
          }
          {
            icon = " ";
            key = "d";
            desc = "Open dotfiles";
            action = lib.generators.mkLuaInline ''
              function()
                require("auto-session").restore_session(vim.fn.expand("~/nix"))
              end
            '';
          }
        ];
      };
    };
  };
}
