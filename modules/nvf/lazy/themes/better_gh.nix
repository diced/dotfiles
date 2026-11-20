{ pkgs, ... }:

let
  commit = "92158703f577b9c3264cf276451a13dee36972f2";
  package = pkgs.vimUtils.buildVimPlugin {
    pname = "better_gh-nvim";
    version = commit;
    src = pkgs.fetchFromGitHub {
      owner = "diced";
      repo = "better_gh.nvim";
      rev = commit;
      sha256 = "sha256-fM1Q7qP2af/mxSVRt8kwRq0V+dUYYiF+NDckuKY0nh8=";
    };
  };
  # package = pkgs.vimUtils.buildVimPlugin {
  #   pname = "better_gh-nvim";
  #   version = "dev";
  #   src = /Users/diced/Projects/better_gh.nvim;
  # };
in
{
  vim.lazy.plugins."${package.pname}" = {
    inherit package;

    setupModule = "better_gh";
    lazy = false;
    priority = 1000;

    setupOpts = {
      # neogit_floating_backdrop = true;
    };

    after = ''
      vim.cmd.colorscheme("better_gh")
    '';

  };
}
