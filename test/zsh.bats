@test "zsh config has no syntax errors" {
    cd "$BATS_TEST_DIRNAME/.."

    for file in .zshrc zshrcfiles/*; do
        zsh -n "$file"
    done
}
