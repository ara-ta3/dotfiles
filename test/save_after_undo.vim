source <sfile>:h/assert.vim

call feedkeys("ifirst\<Esc>", 'xt')
write
call feedkeys("osecond\<Esc>", 'xt')
call feedkeys('u', 'xt')
write
call AssertNoErrorMessages()
if readfile(expand('%')) !=# ['first']
    call Fail('undone text is not saved: ' . string(readfile(expand('%'))))
endif
call feedkeys("\<C-r>", 'xt')
if getline(1, '$') !=# ['first', 'second']
    call Fail('redo is lost after save: ' . string(getline(1, '$')))
endif
qall!
