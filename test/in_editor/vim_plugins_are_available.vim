for s:command in ['ALEFix', 'Files', 'NERDTreeToggle']
    call assert_equal(2, exists(':' . s:command), s:command . ' is not defined')
endfor
call assert_equal('molokai', get(g:, 'colors_name', ''))

source <sfile>:h/finish.vim
