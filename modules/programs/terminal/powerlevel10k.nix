{
  config,
  lib,
  pkgs,
  user,
  ...
}:
let
  terminal = config.diced.programs.terminal;
in
{
  options.diced.programs.terminal.powerlevel10k.enable = lib.mkEnableOption "Powerlevel10k";

  config =
    lib.mkIf (terminal.powerlevel10k.enable && terminal.zsh.enable && !terminal.starship.enable)
      {
        home-manager.users.${user} = {
          programs.zsh.shellAliases.reload-p10k = "source ${./p10k.zsh}";

          programs.zsh.initContent = lib.mkBefore ''
            if [[ -r "$HOME/.cache/p10k-instant-prompt-''\${(%):-%n}.zsh" ]]; then
              source "$HOME/.cache/p10k-instant-prompt-''\${(%):-%n}.zsh"
            fi

            source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme
            source ${./p10k.zsh}
          '';
        };
      };
}
