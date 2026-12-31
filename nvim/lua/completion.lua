vim.o.autocomplete = true
vim.o.complete = 'o,.,w,b,u'
vim.o.completeopt = 'menuone,noselect,popup'

local function when_menu_is_visible(menu_key, otherwise)
  return function()
    return vim.fn.pumvisible() == 1 and menu_key or otherwise
  end
end

local function confirm_selected_item()
  local is_selected = vim.fn.complete_info({ 'selected' }).selected ~= -1
  return is_selected and '<C-y>' or '<CR>'
end

vim.keymap.set('i', '<Tab>', when_menu_is_visible('<C-n>', '<Tab>'), { expr = true })
vim.keymap.set('i', '<S-Tab>', when_menu_is_visible('<C-p>', '<S-Tab>'), { expr = true })
vim.keymap.set('i', '<CR>', confirm_selected_item, { expr = true })
