for s:command in ['ALELint', 'CtrlP', 'LspHover', 'Neoformat', 'NERDTreeToggle']
    call assert_equal(2, exists(':' . s:command), s:command . ' is not defined')
endfor
call assert_true(exists('*ddc#enable'), 'ddc is not loaded')
call assert_equal('molokai', get(g:, 'colors_name', ''))

source <sfile>:h/finish.vim
