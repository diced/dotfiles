#!/usr/bin/env bash

set -euo pipefail

usage() {
  echo "Usage: $0 [darwin|d|nixos|n] [nh options...]"
}

case "${1:-}" in
  --help|-h)
    usage
    exit 0
    ;;
  darwin|d)
    target=darwin
    shift
    ;;
  nixos|n)
    target=os
    shift
    ;;
  ""|-*)
    case "$(uname -s)" in
      Darwin) target=darwin ;;
      Linux) target=os ;;
      *) echo "Unsupported OS: $(uname -s)" >&2; exit 1 ;;
    esac
    ;;
  *)
    usage >&2
    exit 1
    ;;
esac

config_name="${CONFIG_NAME:-$(hostname -s)}"
flake="${NH_FLAKE:-path:$HOME/nix}"

cmd=(nh "$target" switch "$flake" -H "$config_name" "$@")

if [[ $target == os && -n ${SSH_CONNECTION:-} && -z ${TMUX:-} && -t 0 && -t 1 && $(uname -s) == Linux ]]; then
  # shellcheck disable=SC2016
  exec tmux new-session -s switch -e "PATH=$PATH" "$BASH" -c '
    status=0
    "$@" || status=$?
    if [[ $(tmux display-message -p "#{session_attached}") == 0 ]]; then
      read -r -p "Switch exited with status $status. Press Enter to close."
    fi
    tmux detach-client -s switch -E "echo Switch exited with status $status; exit $status"
  ' switch "${cmd[@]/%;/\\;}"
fi

exec "${cmd[@]}"
