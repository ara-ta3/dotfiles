setup() {
    load helper
    use_isolated_home "$BATS_TEST_TMPDIR/home"
}

@test "install-vim links .vimrc" {
    make_dotfiles install-vim

    [ "$(readlink "$HOME/.vimrc")" = "$DOTFILES/.vimrc" ]
}

@test "install-vim keeps the nvim link" {
    make_dotfiles install-nvim
    make_dotfiles install-vim

    [ "$(readlink "$HOME/.config/nvim")" = "$DOTFILES/nvim" ]
}

@test "install-nvim can be run repeatedly" {
    make_dotfiles install-nvim
    make_dotfiles install-nvim

    [ "$(readlink "$HOME/.config/nvim")" = "$DOTFILES/nvim" ]
}

@test "git-config applies shared aliases and ignores" {
    make_dotfiles git-config
    git init -q "$HOME/repo"
    touch "$HOME/repo/.DS_Store"

    [ "$(git config alias.br)" = "branch -vv" ]
    [ -z "$(git -C "$HOME/repo" status --porcelain)" ]
}

@test "git-config keeps personal settings out of the repository" {
    make_dotfiles git-config
    git config --global user.name someone

    [ "$(git config --file "$HOME/.gitconfig" user.name)" = "someone" ]
}

@test "clean-git-config removes only the shared settings" {
    make_dotfiles git-config
    git config --global user.name someone
    make_dotfiles clean-git-config

    [ -z "$(git config alias.br)" ]
    [ "$(git config user.name)" = "someone" ]
}

@test "install-zsh links .zshrc" {
    make_dotfiles "$HOME/.zshrc"

    [ "$(readlink "$HOME/.zshrc")" = "$DOTFILES/.zshrc" ]
}

@test "install-zsh places the 1Password env template" {
    make_dotfiles "$HOME/.env.op"

    cmp "$HOME/.env.op" "$DOTFILES/config/op/env.template"
}

@test "install-zsh keeps an edited 1Password env file" {
    echo "OPENAI_API_KEY=op://Mine/OpenAI/key" > "$HOME/.env.op"
    make_dotfiles "$HOME/.env.op"

    [ "$(cat "$HOME/.env.op")" = "OPENAI_API_KEY=op://Mine/OpenAI/key" ]
}

@test "mise-config links the shared tool versions" {
    make_dotfiles mise-config

    [ "$(readlink "$HOME/.config/mise/config.toml")" = "$DOTFILES/config/mise/config.toml" ]
}
