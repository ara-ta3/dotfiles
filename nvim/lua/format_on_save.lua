local is_enabled = true

local function toggle()
  is_enabled = not is_enabled
  vim.notify('auto format: ' .. (is_enabled and 'on' or 'off'))
end

local function has_redo(buffer)
  local undotree = vim.fn.undotree(buffer)
  return undotree.seq_cur < undotree.seq_last
end

local formatters_by_filetype = {
  go = { 'gofmt' },
  terraform = { 'terraform_fmt' },
}
for _, filetype in ipairs({
  'css', 'html', 'javascript', 'javascriptreact', 'json', 'markdown', 'typescript', 'typescriptreact', 'yaml',
}) do
  formatters_by_filetype[filetype] = { 'prettier' }
end

require('conform').setup({
  formatters_by_ft = formatters_by_filetype,
  format_on_save = function(buffer)
    if is_enabled and not has_redo(buffer) then
      return { timeout_ms = 3000, lsp_format = 'fallback', undojoin = true }
    end
  end,
})

vim.keymap.set('n', '<Space>f', toggle)
