set t_Co=256
let g:molokai_original = 1
set background=dark
try
    colorscheme molokai
catch /^Vim\%((\a\+)\)\=:E185:/
    echo "color scheme is not installed"
endtry
