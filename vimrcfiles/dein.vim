if &compatible
    set nocompatible
endif
let s:dein_base = expand('~/.config/dein.vim')
let s:dein_src = s:dein_base . '/repos/github.com/Shougo/dein.vim'
if !isdirectory(s:dein_src)
    execute '!git clone https://github.com/Shougo/dein.vim' shellescape(s:dein_src, 1)
endif
execute 'set runtimepath+=' . s:dein_src
call dein#begin(s:dein_base)
call dein#add(s:dein_src)
source $HOME/dotfiles/vimrcfiles/deinlist.vim
call dein#end()

filetype plugin indent on

if dein#check_install()
    call dein#install()
endif
