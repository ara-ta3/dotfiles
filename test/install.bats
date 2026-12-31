setup() {
    load helper
    use_isolated_home "$BATS_TEST_TMPDIR/home"
}

@test "install-vim links .vim and .vimrc" {
    make_dotfiles install-vim

    [ "$(readlink "$HOME/.vim")" = "$DOTFILES/.vim" ]
    [ "$(readlink "$HOME/.vimrc")" = "$DOTFILES/.vimrc" ]
}

@test "install-vim keeps the nvim link" {
    make_dotfiles install-nvim
    make_dotfiles install-vim

    [ "$(readlink "$HOME/.config/nvim")" = "$DOTFILES/.vim" ]
}

@test "install-nvim can be run repeatedly" {
    make_dotfiles install-nvim
    make_dotfiles install-nvim

    [ "$(readlink "$HOME/.config/nvim")" = "$DOTFILES/.vim" ]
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
