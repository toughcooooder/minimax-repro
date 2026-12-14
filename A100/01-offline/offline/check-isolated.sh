#!/bin/bash
set -eu -o pipefail
cd "$(dirname "$0")"
base="$PWD"
mkdir -p ../.mpl
bwrap --unshare-net --ro-bind / / --dev /dev --proc /proc --tmpfs /sys --tmpfs /tmp --bind "$base" "$base" --bind "$base/../.mpl" "$base/../.mpl" --chdir "$base" -- /bin/bash -c '
  set -eu
  if compgen -G "/dev/nvidia*" >/dev/null; then exit 1; fi
  echo "isolated /dev, no GPU device, private network namespace"
  ./run.sh'
