if &compatible
    set nocompatible
endif
let s:dein_base = expand(has('nvim') ? '~/.config/dein.nvim' : '~/.config/dein.vim')
let s:dein_src = s:dein_base . '/repos/github.com/Shougo/dein.vim'
let s:plugin_list = expand('~/dotfiles/vimrcfiles/deinlist.vim')
if !isdirectory(s:dein_src)
    execute '!git clone https://github.com/Shougo/dein.vim' shellescape(s:dein_src, 1)
endif
execute 'set runtimepath^=' . s:dein_src

let g:dein#auto_recache = v:true
if dein#load_state(s:dein_base)
    call dein#begin(s:dein_base, [$MYVIMRC, expand('<sfile>:p'), s:plugin_list])
    call dein#add(s:dein_src)
    execute 'source' s:plugin_list
    call dein#end()
    call dein#save_state()
endif

filetype plugin indent on

if dein#check_install()
    call dein#install()
endif
