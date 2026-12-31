" Use sbdchd/neoformat
let g:neoformat_try_node_exe = 1

let g:auto_fmt_enabled = 1

function! ToggleAutoFmtEnabled()
    if exists('g:auto_fmt_enabled')
        let g:auto_fmt_enabled = (g:auto_fmt_enabled == 0 ? 1 : 0)
    else
        let g:auto_fmt_enabled = 1
    endif
    echo 'auto format:' (g:auto_fmt_enabled ? 'on' : 'off')
endfunction
nnoremap <Space>f <Cmd>call ToggleAutoFmtEnabled()<CR>

function! s:format_unless_just_undone() abort
    try
        undojoin
    catch /^Vim\%((\a\+)\)\=:E790:/
        return
    endtry
    Neoformat
endfunction

augroup fmt
  autocmd!
  autocmd BufWritePre * if g:auto_fmt_enabled | call s:format_unless_just_undone() | endif
augroup END

let g:neoformat_enabled_typescript = ['prettier']
let g:neoformat_enabled_json = ['prettier']
let g:neoformat_enabled_markdown = ['prettier']
let g:neoformat_enabled_yaml = ['prettier']

