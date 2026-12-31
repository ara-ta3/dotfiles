call wait(10000, {-> luaeval('#vim.lsp.get_clients({ bufnr = 0 })') > 0})
call assert_equal(['marksman'], luaeval('vim.tbl_map(function(client) return client.name end, vim.lsp.get_clients({ bufnr = 0 }))'))

source <sfile>:h/finish.vim
