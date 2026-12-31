setup() {
    load helper
}

run_in_new_terminal() {
    use_isolated_home "$BATS_TEST_TMPDIR/home"
    ln -s "$DOTFILES/.zshrc" "$HOME/.zshrc"
    env -i HOME="$HOME" USER="$USER" TERM=xterm-256color zsh -l -i -c "$1" < /dev/null
}

@test "zsh config has no syntax errors" {
    cd "$DOTFILES"

    for file in .zshrc zshrcfiles/*; do
        zsh -n "$file"
    done
}

@test "new terminal starts without errors" {
    run_in_new_terminal exit 2> "$BATS_TEST_TMPDIR/errors.txt"

    cat "$BATS_TEST_TMPDIR/errors.txt"
    [ ! -s "$BATS_TEST_TMPDIR/errors.txt" ]
}

@test "new terminal finds Homebrew before loading aliases and completion" {
    [ -x /opt/homebrew/bin/brew ] || skip "Homebrew is not installed"

    run_in_new_terminal '(( $+commands[brew] && $+_comps[brew] ))'
}

@test "history search covers all saved history" {
    run_in_new_terminal '(( HISTSIZE >= SAVEHIST ))'
}

@test "git speaks English even in a Japanese locale" {
    git init -q -b main "$BATS_TEST_TMPDIR/repository"

    run run_in_new_terminal "LANG=ja_JP.UTF-8 git -C '$BATS_TEST_TMPDIR/repository' status"

    [[ "$output" == *"On branch main"* ]]
}
