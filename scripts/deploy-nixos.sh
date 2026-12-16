#!/usr/bin/env bash

set -euo pipefail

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
