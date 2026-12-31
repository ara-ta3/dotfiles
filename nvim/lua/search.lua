local fzf = require('fzf-lua')

vim.keymap.set('n', '<C-p>', fzf.files)
vim.keymap.set('n', '<Space>g', fzf.live_grep)
