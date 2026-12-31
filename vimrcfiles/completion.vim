if exists('+autocomplete')
    set autocomplete
endif
set complete=.,w,b,u
set completeopt=menuone,noselect

function! s:confirm_selected_item() abort
    return complete_info(['selected']).selected == -1 ? "\<CR>" : "\<C-y>"
endfunction

inoremap <expr> <Tab> pumvisible() ? "\<C-n>" : "\<Tab>"
inoremap <expr> <S-Tab> pumvisible() ? "\<C-p>" : "\<S-Tab>"
inoremap <expr> <CR> <SID>confirm_selected_item()
