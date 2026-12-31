vim.lsp.enable({ 'gopls', 'marksman', 'metals', 'pyright', 'terraformls', 'yamlls' })

vim.diagnostic.config({ virtual_text = true })

vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('language_servers', {}),
  callback = function(event)
    vim.lsp.completion.enable(true, event.data.client_id, event.buf, { autotrigger = true })
    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { buffer = event.buf })
  end,
})
