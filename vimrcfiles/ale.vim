let g:ale_linters = {'scala': ['metals']}

let g:ale_fixers = {'go': ['gofmt'], 'terraform': ['terraform']}
for s:filetype in ['css', 'html', 'javascript', 'javascriptreact', 'json', 'markdown', 'typescript', 'typescriptreact', 'yaml']
    let g:ale_fixers[s:filetype] = ['prettier']
endfor

let s:format_on_save = v:true

function! s:toggle_format_on_save() abort
    let s:format_on_save = !s:format_on_save
    echo 'auto format:' (s:format_on_save ? 'on' : 'off')
endfunction
nnoremap <Space>f <Cmd>call <SID>toggle_format_on_save()<CR>

function! s:has_redo() abort
    let l:undotree = undotree()
    return l:undotree.seq_cur < l:undotree.seq_last
endfunction

augroup format_on_save
    autocmd!
    autocmd BufWritePre * let b:ale_fix_on_save = s:format_on_save && !s:has_redo()
augroup END
