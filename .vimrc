source $HOME/dotfiles/vimrcfiles/common.vim
source $HOME/dotfiles/vimrcfiles/plugins.vim
source $HOME/dotfiles/vimrcfiles/colors.vim
source $HOME/dotfiles/vimrcfiles/syntax.vim
syntax on
source $HOME/dotfiles/vimrcfiles/completion.vim
source $HOME/dotfiles/vimrcfiles/search.vim
source $HOME/dotfiles/vimrcfiles/ale.vim

if filereadable(expand('$HOME/.vimrc.local'))
    source $HOME/.vimrc.local
endif
