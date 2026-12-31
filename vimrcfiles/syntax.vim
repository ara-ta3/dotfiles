augroup go
    autocmd!
    autocmd FileType go setlocal noexpandtab tabstop=4 shiftwidth=4
augroup END

augroup scala
    autocmd!
    autocmd FileType scala set wildignore+=*/target/*
augroup END

syntax on
