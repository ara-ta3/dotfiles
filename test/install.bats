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

@test "install-zsh links .zshrc" {
    make_dotfiles "$HOME/.zshrc"

    [ "$(readlink "$HOME/.zshrc")" = "$DOTFILES/.zshrc" ]
}
