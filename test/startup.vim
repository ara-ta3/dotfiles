source <sfile>:h/assert.vim

call AssertNoErrorMessages()
for s:command in ['ALELint', 'CtrlP', 'LspHover', 'Neoformat', 'NERDTreeToggle']
    if exists(':' . s:command) != 2
        call Fail('command is not defined: ' . s:command)
    endif
endfor
if !exists('*ddc#enable')
    call Fail('ddc is not loaded')
endif
if get(g:, 'colors_name', '') !=# 'molokai'
    call Fail('color scheme is not molokai')
endif
qall!
