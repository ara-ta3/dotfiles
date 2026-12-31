DOTFILES=$(cd "$BATS_TEST_DIRNAME/.." && pwd -P)

use_isolated_home() {
    export HOME=$1
    unset XDG_CONFIG_HOME XDG_DATA_HOME XDG_STATE_HOME XDG_CACHE_HOME
    mkdir -p "$HOME"
    ln -s "$DOTFILES" "$HOME/dotfiles"
}

make_dotfiles() {
    make -s -C "$DOTFILES" "$@"
}

run_in_vim() {
    vim -N -n -i NONE -es -u "$HOME/.vimrc" "$BATS_TEST_TMPDIR/edited.txt" -S "$BATS_TEST_DIRNAME/in_editor/$1" < /dev/null 3>&-
}

run_in_nvim() {
    nvim -n -i NONE --headless "$BATS_TEST_TMPDIR/edited.txt" -S "$BATS_TEST_DIRNAME/in_editor/$1" < /dev/null 3>&-
}
