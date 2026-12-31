call feedkeys("ifirst\<Esc>", 'xt')
write
call feedkeys("osecond\<Esc>", 'xt')
call feedkeys('u', 'xt')
write
call assert_equal(['first'], readfile(expand('%')))

call feedkeys("\<C-r>", 'xt')
call assert_equal(['first', 'second'], getline(1, '$'))

source <sfile>:h/finish.vim
