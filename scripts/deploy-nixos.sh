#!/usr/bin/env bash

set -euo pipefail

usage() {
    echo "Usage: deploy-nixos [host]"
    echo "       deploy-nixos --local-build {nixos-phx|nixos-sjc}"
    echo "With --local-build, build here and activate the result on the selected server."
}

if [[ ${1:-} == --local-build ]]; then
    host=${2:-}
    if [[ $# != 2 || ( $host != nixos-phx && $host != nixos-sjc ) ]]; then
        usage >&2
        exit 2
    fi

    flake=${NH_FLAKE:-path:$HOME/nix}
    system=$(nix build --no-link --print-out-paths --no-update-lock-file \
        "$flake#nixosConfigurations.$host.config.system.build.toplevel")
    if [[ $system != /nix/store/*-nixos-system-"$host"-* ]]; then
        echo "Unexpected system path for $host: $system" >&2
        exit 1
    fi

    nix copy --substitute-on-destination --to "ssh://diced@$host" "$system"
    exec ssh -tt "diced@$host" "
        if [ \"\$(hostname -s)\" != '$host' ] || [ ! -x '$system/bin/switch-to-configuration' ]; then
            echo 'Wrong host or missing system for $host. Aborting.' >&2
            exit 1
        fi
        NH_FLAKE='$system' switch n"
fi

if [[ ${1:-} == -h || ${1:-} == --help ]]; then
    usage
    exit 0
fi
if [[ $# -gt 1 || ${1:-} == -* ]]; then
    usage >&2
    exit 2
fi

hosts=(nixos-sjc nixos-phx nixos-hp)
if [[ -n "${1:-}" ]]; then
    hosts=("$1")
fi

for host in "${hosts[@]}"; do
    echo "Deploying to $host..."
    if [[ "$(hostname)" == "$host" ]]; then
        (cd ~/nix && git pull && switch n)
    else
        ssh -t "diced@$host" 'cd ~/nix && git pull && switch n'
    fi
done
