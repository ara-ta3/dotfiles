brewfile_info() {
    brew bundle list "--$1" --file="$BATS_TEST_DIRNAME/../Brewfile" | xargs brew info "--$1" --json=v2
}

@test "all formulae in Brewfile are installable" {
    brewfile_info formula > "$BATS_TEST_TMPDIR/info.json"

    [ -z "$(jq -r '.formulae[] | select(.disabled) | .name' "$BATS_TEST_TMPDIR/info.json")" ]
}

@test "all casks in Brewfile are installable" {
    brewfile_info cask > "$BATS_TEST_TMPDIR/info.json"

    [ -z "$(jq -r '.casks[] | select(.disabled) | .token' "$BATS_TEST_TMPDIR/info.json")" ]
}
