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
    run_in_vim vim_plugins_are_available.vim
}

@test "vim: second launch has no errors" {
    run_in_vim vim_plugins_are_available.vim
}

@test "vim: saving right after undo works and keeps redo" {
    run_in_vim save_after_undo.vim
}

@test "vim: saving formats the file" {
    command -v prettier > /dev/null || skip "prettier is not installed"

    run_in_vim save_formats_json.vim
}

@test "nvim: first launch installs plugins" {
    run_in_nvim nvim_plugins_are_available.vim
}

@test "nvim: second launch has no errors" {
    run_in_nvim nvim_plugins_are_available.vim
}

@test "nvim: saving right after undo works and keeps redo" {
    run_in_nvim save_after_undo.vim
}

@test "nvim: saving formats the file" {
    run_in_nvim save_formats_json.vim
}

@test "nvim: opening markdown starts its language server" {
    git init -q "$BATS_TEST_TMPDIR"
    echo "# title" > "$BATS_TEST_TMPDIR/opened.md"

    nvim -n -i NONE --headless "$BATS_TEST_TMPDIR/opened.md" -S "$BATS_TEST_DIRNAME/in_editor/language_server_starts.vim" < /dev/null 3>&-
}
