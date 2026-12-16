{ pkgs, ... }:

let
  version = "464a74be368dce212cff02f6305845dc7f209ab3";
  package = pkgs.vimUtils.buildVimPlugin {
    pname = "mdx-nvim";
    inherit version;
    src = pkgs.fetchFromGitHub {
      owner = "davidmh";
      repo = "mdx.nvim";
      rev = version;
      sha256 = "sha256-jpMcrWx/Rg9sMfkQFXnIM8VB5qRuSB/70wuSh6Y5uFk=";
    };
  };
in
{
  vim.lazy.plugins."${package.pname}" = {
    inherit package;

    setupModule = "mdx";

    event = [ "BufEnter *.mdx" ];
  };
}
