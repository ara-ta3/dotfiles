edit %:h/unformatted.json
call setline(1, '{"a":1}')
write

let s:remaining_checks = 50
while s:remaining_checks > 0 && readfile(expand('%')) != ['{ "a": 1 }']
    let s:remaining_checks -= 1
    sleep 100m
endwhile
call assert_equal(['{ "a": 1 }'], readfile(expand('%')))

source <sfile>:h/finish.vim
