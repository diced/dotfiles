{
  vim.keymaps = [
    # indentations
    {
      mode = "v";
      key = "<Tab>";
      action = ">gv";
      desc = "Indent selected lines";
    }
    {
      mode = "v";
      key = "<S-Tab>";
      action = "<gv";
      desc = "Unindent selected lines";
    }

    # copy/paste
    {
      mode = [
        "n"
        "x"
      ];
      key = "y";
      action = ''"+y'';
      desc = "Yank to system clipboard";
    }

    # disables command line history window "q:"
    {
      mode = "n";
      key = "q:";
      action = "<nop>";
      desc = "disable cmd window";
    }
  ];
}
