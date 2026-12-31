if executable('pyright-langserver')
    au User lsp_setup call lsp#register_server({
                \ 'name': 'pyright',
                \ 'cmd': {server_info->['pyright-langserver', '--stdio']},
                \ 'whitelist': ['python'],
                \ })
endif

if executable('gopls')
    au User lsp_setup call lsp#register_server({
                \ 'name': 'gopls',
                \ 'cmd': {server_info->['gopls']},
                \ 'whitelist': ['go'],
                \ })
endif

if executable('metals')
    au User lsp_setup call lsp#register_server({
                \ 'name': 'metals',
                \ 'cmd': ['metals'],
                \ 'whitelist': ['scala', 'sbt'],
                \ })
endif

function! s:map_lsp_keys() abort
    nnoremap <buffer> K <Cmd>LspHover<CR>
    nnoremap <buffer> gd <Cmd>LspDefinition<CR>
    nnoremap <buffer> gri <Cmd>LspImplementation<CR>
endfunction

augroup lsp_keys
    autocmd!
    autocmd User lsp_buffer_enabled call s:map_lsp_keys()
augroup END

" lint
let g:ale_linters = {
\   'scala': ['metals'],
\}
