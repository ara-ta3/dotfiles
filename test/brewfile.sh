#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."

failed=0
assert_installable() {
    local kind=$1 name=$2 info
    if ! info=$(brew info --json=v2 "--$kind" "$name" 2>&1); then
        echo "NG: $kind $name: $info"
        failed=1
    elif jq -e '(.formulae + .casks)[] | select(.disabled)' <<< "$info" > /dev/null; then
        echo "NG: $kind $name is disabled"
        failed=1
    fi
}

for kind in formula cask; do
    for name in $(brew bundle list "--$kind" --file=Brewfile); do
        assert_installable "$kind" "$name"
    done
done
[ "$failed" -eq 0 ] && echo "OK: Brewfile"
