setup_file() {
    load helper
    use_isolated_home "$BATS_FILE_TMPDIR/home"
    make_dotfiles install-vim
    make_dotfiles install-nvim
}

setup() {
    load helper
}

@test "vim: first launch installs plugins" {
    run_in_vim plugins_are_available.vim
}

@test "vim: second launch has no errors" {
    run_in_vim plugins_are_available.vim
}

@test "vim: saving right after undo works and keeps redo" {
    run_in_vim save_after_undo.vim
}

@test "nvim: first launch installs plugins" {
    run_in_nvim plugins_are_available.vim
}

@test "nvim: second launch has no errors" {
    run_in_nvim plugins_are_available.vim
}

@test "nvim: saving right after undo works and keeps redo" {
    run_in_nvim save_after_undo.vim
}
