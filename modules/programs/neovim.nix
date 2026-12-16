{
  config,
  lib,
  pkgs,
  user,
  inputs,
  ...
}:
let
  neovim = inputs.self.packages.${pkgs.stdenv.hostPlatform.system}.neovim;
in
{
  options.diced.programs.neovim.enable = lib.mkEnableOption "Neovim";

  config = lib.mkIf config.diced.programs.neovim.enable {
    home-manager.users.${user}.home = {
      packages = [ neovim ];
      sessionVariables.EDITOR = "${neovim}/bin/nvim";
    };
  };
}
