function! Fail(reason) abort
    verbose echo "\n" . a:reason
    cquit
endfunction

function! AssertNoErrorMessages() abort
    let l:errors = filter(split(execute('messages'), "\n"), 'v:val =~# ''\<E\d\+:''')
    if !empty(l:errors)
        call Fail(join(l:errors, "\n"))
    endif
endfunction
