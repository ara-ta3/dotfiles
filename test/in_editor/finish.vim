let s:error_messages = filter(split(execute('messages'), "\n"), 'v:val =~# ''\<E\d\+:''')
call assert_equal([], s:error_messages)

if empty(v:errors)
    qall!
endif
verbose echo "\n" . join(v:errors, "\n") . "\n"
cquit
