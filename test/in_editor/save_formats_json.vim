edit %:h/unformatted.json
call setline(1, '{"a":1}')
write
call assert_equal(['{ "a": 1 }'], readfile(expand('%')))

source <sfile>:h/finish.vim
