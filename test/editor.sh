#!/bin/bash
set -euo pipefail
source "$(dirname "$0")/isolated_home.sh"

editor=$1
make_in_isolated_home install-nvim
make_in_isolated_home install-vim

run_editor() {
    case $editor in
        vim) HOME=$isolated_home vim -n -i NONE -es -u "$isolated_home/.vimrc" "$@" ;;
        nvim) HOME=$isolated_home nvim -n -i NONE --headless "$@" ;;
    esac < /dev/null
}

cd "$isolated_home"
for scenario in startup startup save_after_undo; do
    if ! run_editor edited.txt -S "$repo_root/test/$scenario.vim" > output.log 2>&1; then
        echo "NG: $editor $scenario"
        cat output.log
        exit 1
    fi
done
echo "OK: $editor"
