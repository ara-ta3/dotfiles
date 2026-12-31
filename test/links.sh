#!/bin/bash
set -euo pipefail
source "$(dirname "$0")/isolated_home.sh"

assert_link() {
    local actual
    actual=$(readlink "$isolated_home/$1" || true)
    if [ "$actual" != "$repo_root/$2" ]; then
        echo "NG: ~/$1 -> '$actual' (expected $repo_root/$2)"
        exit 1
    fi
}

for _ in first second; do
    make_in_isolated_home install-nvim
    make_in_isolated_home install-vim
    assert_link .config/nvim .vim
    assert_link .vim .vim
    assert_link .vimrc .vimrc
done
echo "OK: links"
