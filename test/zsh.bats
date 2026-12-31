setup() {
    load helper
}

run_in_new_terminal() {
    use_isolated_home "$BATS_TEST_TMPDIR/home"
    ln -s "$DOTFILES/.zshrc" "$HOME/.zshrc"
    cd "$HOME"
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

@test "with-secrets runs the command with the 1Password env file" {
    run_in_new_terminal 'op() { print -r -- "$*" }; with-secrets npm run dev' > "$BATS_TEST_TMPDIR/op_arguments.txt"

    [ "$(cat "$BATS_TEST_TMPDIR/op_arguments.txt")" = "run --env-file=$BATS_TEST_TMPDIR/home/.env.op -- npm run dev" ]
}

@test "new terminal activates mise" {
    command -v mise || skip "mise is not installed"

    run_in_new_terminal '(( $+functions[mise] ))'
}
