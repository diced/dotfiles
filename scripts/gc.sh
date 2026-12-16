#!/usr/bin/env bash

set -euo pipefail

case "$*" in
  "") mode=--ask ;;
  -n|--dry) mode=--dry ;;
  -h|--help) echo "Usage: $0 [--dry]"; exit 0 ;;
  *) echo "Usage: $0 [--dry]" >&2; exit 1 ;;
esac

exec nh clean all --keep 3 --keep-since 30d --no-direnv "$mode"
