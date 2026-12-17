{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:

{
  options.diced.programs.codex.enable = lib.mkEnableOption "Codex";

  config = lib.mkIf config.diced.programs.codex.enable {
    environment.systemPackages = [
      inputs.codex-cli-nix.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
  };
}
