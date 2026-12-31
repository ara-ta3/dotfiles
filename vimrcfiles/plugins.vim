let s:vim_plug = expand('~/.local/share/vim-plug')
if !isdirectory(s:vim_plug)
    execute 'silent !git clone --quiet --depth 1 https://github.com/junegunn/vim-plug' shellescape(s:vim_plug, 1)
endif
execute 'source' s:vim_plug . '/plug.vim'

call plug#begin(s:vim_plug . '/plugins')
Plug 'tomasr/molokai'
Plug 'preservim/nerdtree'
Plug 'preservim/vim-indent-guides'
Plug 'previm/previm'
Plug 'tyru/open-browser.vim'
Plug 'hashivim/vim-terraform'
Plug 'dense-analysis/ale'
Plug 'junegunn/fzf'
Plug 'junegunn/fzf.vim'
call plug#end()

if !empty(filter(values(g:plugs), '!isdirectory(v:val.dir)'))
    PlugInstall --sync
    quit
endif
